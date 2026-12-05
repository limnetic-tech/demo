#!/usr/bin/env python3
"""Limnetic prototypes: run a pack of test contracts in a read-only simulation of Robinhood Chain (chain 4663).

Usage: python3 -I runner.py <pack_dir> <out_dir> [--only T1,T2]

Nothing is sent to the chain: every test is ONE eth_simulateV1 request on the public node
(validation off, senders without keys). Contracts are created inside the request and are gone after it.
A transient node error (rate limit, a backend that lags a block) is retried.
"""
import json, os, re, subprocess, sys, tempfile, time, datetime
from Crypto.Hash import keccak as _k

RPC = "https://rpc.mainnet.chain.robinhood.com/"
RUNNER = "0x00000000000000000000000000000000000c0de0"
HERE = os.path.dirname(os.path.abspath(__file__))
MAX_RUNTIME, MAX_INIT, MAX_STEPS = 24576, 49152, 60   # limits of one request
NS_ERC20 = "52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00"


def keccak(b: bytes) -> bytes:
    h = _k.new(digest_bits=256); h.update(b); return h.digest()


def pad(x) -> str:
    if isinstance(x, int): return format(x, "064x")
    return x.lower().replace("0x", "").rjust(64, "0")


RETRIES = 0
TRANSIENT = ("unsupported block number", "429", "Too Many Requests", "node unreachable", "no JSON", "header not found")


def rpc(method, params, timeout=90):
    """One call to the node; a transient node error (rate limit, a backend that lags a block) is retried up to 6 times."""
    global RETRIES
    last = None
    for attempt in range(7):
        try:
            return rpc_once(method, params, timeout)
        except RuntimeError as e:
            if not any(k in str(e) for k in TRANSIENT): raise
            last = e; RETRIES += 1; time.sleep(4 * (attempt + 1))
    raise last


def rpc_once(method, params, timeout=90):
    body = json.dumps({"jsonrpc": "2.0", "id": 1, "method": method, "params": params})
    with tempfile.NamedTemporaryFile("w", suffix=".json", delete=False) as f:
        f.write(body); path = f.name
    try:
        r = subprocess.run(["curl", "-sS", "-m", str(timeout), "-X", "POST", "-H", "content-type: application/json",
                            "--data-binary", "@" + path, RPC], capture_output=True, text=True)
    finally:
        os.unlink(path)
    if r.returncode != 0: raise RuntimeError("node unreachable: " + r.stderr.strip()[:200])
    try: j = json.loads(r.stdout)
    except Exception: raise RuntimeError("node answered no JSON: " + r.stdout[:200])
    if "error" in j: raise RuntimeError("node error %s: %s" % (j["error"].get("code"), str(j["error"].get("message"))[:300]))
    return j["result"]


def create_address(sender: str, nonce: int) -> str:
    s = bytes.fromhex(sender[2:])
    n = b"\x80" if nonce == 0 else (bytes([nonce]) if nonce < 0x80 else b"\x81" + bytes([nonce]))
    payload = b"\x94" + s + n
    return "0x" + keccak(bytes([0xc0 + len(payload)]) + payload)[12:].hex()


def load_addresses():
    # the chain's public addresses are read from the pack under test
    pack = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.join(HERE, "..", "pack")
    t = open(os.path.join(pack, "interfaces", "Addresses.sol"), encoding="utf-8").read()
    return {m.group(1): m.group(2).lower() for m in re.finditer(r"address internal constant (\w+) = (0x[0-9a-fA-F]{40});", t)}


ADDR = load_addresses()
T_CHECK = "0x" + keccak(b"Check(bytes32,bool,uint256,uint256,string)").hex()
T_INFO = "0x" + keccak(b"Info(bytes32,uint256)").hex()
_slot_cache = {}


def balance_key(token: str, holder: str) -> str:
    """Storage key of holder's balance in token; the slot is found by trial on the node and cached."""
    if token not in _slot_cache:
        want = 0x1234567890abcdef
        found = None
        for cand in list(range(0, 61)) + [NS_ERC20]:
            slot = pad(cand)
            key = "0x" + keccak(bytes.fromhex(pad(holder) + slot)).hex()
            try:
                r = rpc("eth_call", [{"to": token, "data": "0x70a08231" + pad(holder)}, "latest",
                                      {token: {"stateDiff": {key: "0x" + pad(want)}}}])
            except RuntimeError:
                continue
            if r and len(r) >= 66 and int(r, 16) == want:
                found = slot; break
        if found is None: raise RuntimeError("no balance slot found for token " + token)
        _slot_cache[token] = found
    return "0x" + keccak(bytes.fromhex(pad(holder) + _slot_cache[token])).hex()


def decode_revert(data):
    if not data or data == "0x": return "no reason"
    d = data[2:]
    if d.startswith("08c379a0"):
        try:
            ln = int(d[8 + 64:8 + 128], 16); return "Error: " + bytes.fromhex(d[8 + 128:8 + 128 + 2 * ln]).decode("utf-8", "replace")
        except Exception: return "Error(string), unreadable"
    if d.startswith("4e487b71"): return "Panic 0x%x" % int(d[8:72], 16)
    return "custom error 0x" + d[:8] + (" (+%d bytes)" % (len(d) // 2 - 4) if len(d) > 8 else "")


def ascii_id(topic):
    b = bytes.fromhex(topic[2:]).rstrip(b"\x00")
    return b.decode("ascii", "replace")


def run_test(t, arts, compiler_note):
    rep = {"id": t["id"], "contract": t["contract"], "claim": t.get("claim", ""), "touches": t.get("touches", []), "problems": [], "steps": [], "checks": [], "infos": [], "fixtures": []}
    by_name = {}
    for k, a in arts.items(): by_name.setdefault(a["name"], []).append(a)

    def art(name, file=None):
        c = [a for a in by_name.get(name, []) if (file is None or a["file"] == file)]
        if len(c) != 1: raise RuntimeError("contract %s: %d matches in the pack" % (name, len(c)))
        return c[0]

    deploy = t.get("deploy", []) or []
    names = {}
    for i, d in enumerate(deploy): names["$" + d["name"]] = create_address(RUNNER, i)
    test_addr = create_address(RUNNER, len(deploy))
    names["$test"] = names["$proof"] = test_addr
    rep["address"] = test_addr

    def resolve(v):
        v = str(v)
        if v in names: return names[v]
        if v in ADDR: return ADDR[v]
        if re.fullmatch(r"0x[0-9a-fA-F]{40}", v): return v.lower()
        raise RuntimeError("cannot resolve the name " + v)

    def enc_args(a, args):
        ctor = [x for x in a["abi"] if x["type"] == "constructor"]
        inputs = ctor[0]["inputs"] if ctor else []
        if len(inputs) != len(args): raise RuntimeError("%s: constructor takes %d arguments, the manifest gives %d" % (a["name"], len(inputs), len(args)))
        out = ""
        for inp, v in zip(inputs, args):
            ty = inp["type"]; v = str(v)
            if ty == "address": out += pad(resolve(v))
            elif ty.startswith("uint"): out += pad(int(v, 0))
            elif ty == "bytes32": out += pad(v)
            elif ty == "bool": out += pad(1 if v.lower() == "true" else 0)
            else: raise RuntimeError("%s: constructor argument of type %s is not supported" % (a["name"], ty))
        return out

    creations = []
    for d in deploy:
        a = art(d["contract"]); creations.append((d["name"], a, "0x" + a["init"] + enc_args(a, d.get("args", []))))
    ta = art(t["contract"], t.get("file"))
    creations.append(("the test", ta, "0x" + ta["init"] + enc_args(ta, t.get("constructor_args", []) or [])))
    for nm, a, _ in creations:
        if len(a["runtime"]) // 2 > MAX_RUNTIME or len(a["init"]) // 2 > MAX_INIT: rep["problems"].append("%s is over the size limit" % a["name"])
        if a["links"]: rep["problems"].append("%s needs a library link" % a["name"])
    steps = t["steps"]
    if len(steps) > MAX_STEPS: rep["problems"].append("more than %d steps" % MAX_STEPS)

    # funding, before the first step (synthetic)
    ov0 = {RUNNER: {"nonce": "0x0"}}
    for f in t.get("fund", []) or []:
        tok = resolve(f["token"]); to = resolve(f["to"]); amt = int(str(f["amount"]), 0)
        ov0.setdefault(tok, {}).setdefault("stateDiff", {})[balance_key(tok, to)] = "0x" + pad(amt)
        rep["fixtures"].append("before step1: %s units of %s put on %s (funding)" % (format(amt, ","), f["token"], f["to"]))

    fixtures = t.get("fixtures") or t.get("overrides") or []
    per_step = {}
    for fx in fixtures:
        o = per_step.setdefault(fx["before_step"], {})
        if "set_balance" in fx:
            sb = fx["set_balance"]; tok = resolve(sb["token"]); who = resolve(sb["of"])
            o.setdefault(tok, {}).setdefault("stateDiff", {})[balance_key(tok, who)] = "0x" + pad(int(str(sb["amount"]), 0))
        elif "replace" in fx or "address" in fx:
            target = resolve(fx.get("replace") or fx.get("address")); a = art(fx.get("with_code_of") or fx.get("code_of"))
            if a["immutables"]: rep["problems"].append("fixture %s: the stand-in has immutables, they read as zero" % a["name"])
            o.setdefault(target, {})["code"] = "0x" + a["runtime"]
        else:
            rep["problems"].append("fixture not understood: " + json.dumps(fx)[:120])
        rep["fixtures"].append("before %s: %s" % (fx["before_step"], fx.get("label", "(no label)")))

    latest = rpc("eth_getBlockByNumber", ["latest", False])
    now = int(latest["timestamp"], 16); rep["block"] = int(latest["number"], 16); rep["block_time"] = now
    tcur = now + 1
    blocks = [{"blockOverrides": {"time": hex(tcur)}, "stateOverrides": ov0, "calls": [{"from": RUNNER, "data": c[2]} for c in creations]}]
    for s in steps:
        tcur += max(1, int(s["after_seconds"]))
        b = {"blockOverrides": {"time": hex(tcur)}, "calls": [{"from": RUNNER, "to": test_addr, "data": "0x" + keccak((s["fn"] + "()").encode())[:4].hex()}]}
        if s["fn"] in per_step: b["stateOverrides"] = per_step[s["fn"]]
        blocks.append(b)
    t0 = time.time()
    res = rpc("eth_simulateV1", [{"blockStateCalls": blocks, "validation": False}, hex(rep["block"])])
    rep["ms"] = int((time.time() - t0) * 1000)

    gas_total = 0; ok_all = True
    for (nm, a, _), c in zip(creations, res[0]["calls"]):
        g = int(c["gasUsed"], 16); gas_total += g
        good = c["status"] == "0x1" and len(c.get("returnData", "0x")) > 2
        if not good:
            ok_all = False; rep["problems"].append("creation of %s failed: %s" % (a["name"], decode_revert((c.get("error") or {}).get("data")) + " " + str((c.get("error") or {}).get("message", ""))[:80]))
        rep["steps"].append({"step": "create " + a["name"], "ok": good, "gas": g})
    for s, b in zip(steps, res[1:]):
        c = b["calls"][0]; g = int(c["gasUsed"], 16); gas_total += g
        good = c["status"] == "0x1"
        entry = {"step": s["fn"], "ok": good, "gas": g, "time": int(b["timestamp"], 16), "after_seconds": s["after_seconds"]}
        if not good:
            ok_all = False; entry["revert"] = decode_revert((c.get("error") or {}).get("data")) + " | " + str((c.get("error") or {}).get("message", ""))[:100]
        rep["steps"].append(entry)
        for l in c.get("logs", []) or []:
            if not l["topics"]: continue
            d = l["data"][2:]; emitter = l["address"].lower()
            if l["topics"][0] == T_CHECK and len(d) >= 256:
                okv = int(d[0:64], 16) == 1; got = int(d[64:128], 16); want = int(d[128:192], 16)
                off = int(d[192:256], 16) * 2; ln = int(d[off:off + 64], 16); note = bytes.fromhex(d[off + 64:off + 64 + 2 * ln]).decode("utf-8", "replace")
                rep["checks"].append({"step": s["fn"], "id": ascii_id(l["topics"][1]), "ok": okv, "got": got, "want": want, "note": note, "by_test": emitter == test_addr})
            elif l["topics"][0] == T_INFO and len(d) >= 64:
                rep["infos"].append({"step": s["fn"], "id": ascii_id(l["topics"][1]), "value": int(d[0:64], 16), "by_test": emitter == test_addr})
    rep["gas"] = gas_total
    code_after = rpc("eth_getCode", [test_addr, "latest"])
    rep["left_on_chain_bytes"] = (len(code_after) - 2) // 2
    n_fail = sum(1 for c in rep["checks"] if not c["ok"])
    rep["verdict"] = "PASS" if (ok_all and rep["checks"] and n_fail == 0) else "FAIL"
    if not rep["checks"]: rep["problems"].append("no Check came back")
    return rep


def fmt(n):
    return format(n, ",")


def main():
    pack, out = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    only = None
    if "--only" in sys.argv: only = set(sys.argv[sys.argv.index("--only") + 1].split(","))
    os.makedirs(out, exist_ok=True)
    man = json.load(open(os.path.join(pack, "manifest.json"), encoding="utf-8"))
    comp = man.get("compiler", {})
    cmd = ["node", os.path.join(HERE, "compile2.js"), pack, out, str(comp.get("optimizer_runs", 200))] + (["ir"] if comp.get("via_ir") else [])
    cr = subprocess.run(cmd, capture_output=True, text=True, cwd=HERE)
    art_file = os.path.join(out, "artifacts.json")
    arts_all = json.load(open(art_file, encoding="utf-8"))
    errs = [m for m in arts_all["messages"] if m["severity"] == "error"]
    if errs:
        print("COMPILE ERRORS:", len(errs)); print(errs[0]["msg"][:800]); sys.exit(2)
    arts = {k: v for k, v in arts_all["artifacts"].items() if v["init"]}
    tests = man.get("tests") or man.get("proofs") or []
    reports = []
    for t in tests:
        if only and t["id"] not in only: continue
        try:
            r = run_test(t, arts, arts_all["solc"])
        except Exception as e:
            r = {"id": t["id"], "contract": t.get("contract"), "verdict": "NOT RUN", "problems": [str(e)[:400]], "steps": [], "checks": [], "infos": [], "fixtures": [], "claim": t.get("claim", "")}
        reports.append(r)
        nf = sum(1 for c in r["checks"] if not c["ok"])
        print("%-5s %-8s checks %d (failed %d), steps reverted %d, gas %s%s" % (r["id"], r["verdict"], len(r["checks"]), nf, sum(1 for s in r["steps"] if not s["ok"]), fmt(r.get("gas", 0)), (" | " + "; ".join(r["problems"])[:160]) if r["problems"] else ""))
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    json.dump({"run": stamp, "solc": arts_all["solc"], "node": RPC, "runner": RUNNER, "reports": reports}, open(os.path.join(out, "report.json"), "w", encoding="utf-8"), indent=1)
    L = ["# Test run in a read-only simulation of chain 4663", "", "Run %s on the public node. Compiler %s, EVM cancun, optimizer %s runs. Nothing was sent to the chain." % (stamp, arts_all["solc"], comp.get("optimizer_runs", 200)), ""]
    L += ["| Test | Verdict | Checks | Failed | Steps reverted | Gas | On block |", "|---|---|---|---|---|---|---|"]
    for r in reports:
        L.append("| %s | %s | %d | %d | %d | %s | %s |" % (r["id"], r["verdict"], len(r["checks"]), sum(1 for c in r["checks"] if not c["ok"]), sum(1 for s in r["steps"] if not s["ok"]), fmt(r.get("gas", 0)), fmt(r.get("block", 0))))
    for r in reports:
        L += ["", "## %s (%s): %s" % (r["id"], r.get("contract"), r["verdict"]), "", r.get("claim", "")]
        if r["problems"]: L += [""] + ["- PROBLEM: " + p for p in r["problems"]]
        if r["fixtures"]: L += ["", "Fixtures (synthetic):"] + ["- " + f for f in r["fixtures"]]
        if r["steps"]: L += ["", "| Step | Result | Gas | Seconds after the step before |", "|---|---|---|---|"]
        for s in r["steps"]:
            L.append("| %s | %s | %s | %s |" % (s["step"], "ok" if s["ok"] else "REVERTED: " + s.get("revert", ""), fmt(s["gas"]), s.get("after_seconds", "")))
        if r["checks"]: L += ["", "| Step | Check | Result | Got | Want | Note |", "|---|---|---|---|---|---|"]
        for c in r["checks"]:
            L.append("| %s | %s | %s | %s | %s | %s |" % (c["step"], c["id"], "PASS" if c["ok"] else "FAIL", fmt(c["got"]), fmt(c["want"]), c["note"].replace("|", "/") + ("" if c["by_test"] else " (emitted by another contract)")))
        if r["infos"]: L += ["", "Values for the record: " + "; ".join("%s (%s) = %s" % (i["id"], i["step"], fmt(i["value"])) for i in r["infos"])]
        if "left_on_chain_bytes" in r: L += ["", "After the request the test's address held %d bytes of code on the chain." % r["left_on_chain_bytes"]]
    open(os.path.join(out, "REPORT.md"), "w", encoding="utf-8").write("\n".join(L) + "\n")
    print("tests", len(reports), "| PASS", sum(1 for r in reports if r["verdict"] == "PASS"), "| FAIL", sum(1 for r in reports if r["verdict"] == "FAIL"), "| NOT RUN", sum(1 for r in reports if r["verdict"] == "NOT RUN"))


if __name__ == "__main__":
    main()
