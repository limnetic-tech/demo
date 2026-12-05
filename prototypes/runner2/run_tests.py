#!/usr/bin/env python3
"""Limnetic prototypes, second runner: runs test contracts in a read-only simulation (eth_simulateV1) on the public node of chain 4663.
Nothing is sent to the chain. No file of the package is executed: Solidity is compiled, the manifest is read as data.
Usage: python3 -I run_tests.py <package_dir> <report.md> [test_id ...]"""
import sys, os, json, subprocess, time, datetime, re, urllib.request, hashlib
from Crypto.Hash import keccak

RPC = 'https://rpc.mainnet.chain.robinhood.com/'
RUNNER = '0x00000000000000000000000000000000000c0de0'
ADDR = {  # read at the source on 27 Nov 2026
 'USDG':'0x5fc5360d0400a0fd4f2af552add042d716f1d168','MAIN_VAULT':'0xbeeff033f34c046626b8d0a041844c5d1a5409dd','MAIN_VAULT_ADAPTER':'0x44abc1d6ccff2696d98890b92e2157af242179c2',
 'MORPHO':'0x9d53d5e3bd5e8d4cbfa6db1ca238aea02e651010','VAULT_V2_FACTORY':'0x0fbad98595b0186da120e41f77c102beb49f803c','MARKET_ADAPTER_FACTORY':'0x79370ed003ce325c088e530d5e8655c99c2993e1',
 'VAULT_V1_ADAPTER_FACTORY':'0x7a91222f3f7b927bb8fb624593ca86e111c2f85e','ADAPTER_REGISTRY':'0xe785a2efd384ba7b95baed3851bc76aed67c676f','IRM':'0x2bd3d5965b26b51814ac95127b2b80dd6ccc0fa1',
 'USDE':'0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34','ORACLE_USDE':'0xe64849bd4ad03dfabbe02bb521de19997a19055f','SYRUP_USDG':'0x40858070814a57fdf33a613ae84fe0a8b4a874f7',
 'ORACLE_SYRUP_USDG':'0x152c638fad68913739ee19ba8ef47faeb09dca91','MGLO':'0xfed493f38c1aacb4ea4e6a11f8b9287849ee0096','ORACLE_MGLO_A':'0xd32146a0c1e4b79fd8d9ebcd4adc66b2b7397d4d',
 'ORACLE_MGLO_B':'0xcb6edd02fdb9b0f2893e590ebed889214f4df650','SP_USDG':'0xde770c84fe66e063336b31737cfe9790f18c4087','ORACLE_SP_USDG':'0xe694c531f65c4babc88a52d7178476e095e51574',
 'ARB_SYS':'0x0000000000000000000000000000000000000064'}
BALANCE_SLOT = {'USDG': 1}   # found on 27 Nov 2026; others are looked for on demand

def k(b):
    h = keccak.new(digest_bits=256); h.update(b); return h.digest()
def pad(x):
    if isinstance(x, int): return x.to_bytes(32, 'big')
    return bytes.fromhex(x[2:] if x.startswith('0x') else x).rjust(32, b'\0')
_id = [0]
def rpc(method, params, timeout=60):
    _id[0] += 1
    body = json.dumps({'jsonrpc':'2.0','id':_id[0],'method':method,'params':params}).encode()
    req = urllib.request.Request(RPC, data=body, headers={'content-type':'application/json','user-agent':'limnetic-prototypes-runner2/1'})
    with urllib.request.urlopen(req, timeout=timeout) as r: j = json.loads(r.read())
    if 'error' in j: raise RuntimeError('%s: %s' % (method, json.dumps(j['error'])[:400]))
    return j['result']
def create_addr(sender, nonce):
    s = bytes.fromhex(sender[2:]); n = b'\x80' if nonce == 0 else bytes([nonce]); assert nonce < 0x80
    body = b'\x94' + s + n
    return '0x' + k(bytes([0xc0 + len(body)]) + body)[12:].hex()
def bal_key(holder, slot): return '0x' + k(pad(holder) + pad(slot)).hex()
def find_balance_slot(token_addr, name):
    if name in BALANCE_SLOT: return BALANCE_SLOT[name]
    probe = '0x00000000000000000000000000000000000a11ce'; want = 123456789
    cands = list(range(0, 61)) + [0x52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00]
    for s in cands:
        try:
            r = rpc('eth_call', [{'to':token_addr,'data':'0x70a08231'+pad(probe).hex()}, 'latest', {token_addr:{'stateDiff':{bal_key(probe,s):'0x'+pad(want).hex()}}}])
            if int(r,16) == want: BALANCE_SLOT[name] = s; return s
        except Exception: pass
    raise RuntimeError('no balance slot found for '+name)
def enc_arg(a, names):
    a = str(a)
    if a.startswith('$'):
        if a[1:] not in names: raise RuntimeError('unknown name '+a)
        return pad(names[a[1:]])
    if a in ADDR: return pad(ADDR[a])
    if a in ('true','false'): return pad(1 if a=='true' else 0)
    if a.startswith('0x'): return pad(a)
    return pad(int(a))
def fmt(n): return format(n, ',')
def idstr(t):
    b = bytes.fromhex(t[2:]).rstrip(b'\0')
    try: return b.decode('ascii')
    except Exception: return '0x'+b.hex()
T_CHECK = '0x'+k(b'Check(bytes32,bool,uint256,uint256,string)').hex(); T_INFO = '0x'+k(b'Info(bytes32,uint256)').hex()

def main():
    pkg, report = sys.argv[1], sys.argv[2]; only = set(sys.argv[3:])
    man = json.load(open(os.path.join(pkg,'manifest.json'), encoding='utf-8'))
    comp = man.get('compiler', {}); runs = int(comp.get('optimizer_runs', 200)); ir = 'ir' if comp.get('via_ir') else 'noir'
    here = os.path.dirname(os.path.abspath(__file__)); cj = os.path.join(os.path.dirname(os.path.abspath(report)), 'compiled.json')
    p = subprocess.run(['node', os.path.join(here,'compile.js'), pkg, cj, str(runs), ir], capture_output=True, text=True, cwd=here)
    C = json.load(open(cj)) if os.path.exists(cj) else {'contracts':{}, 'messages':[{'severity':'error','text':p.stderr[-2000:]}], 'solc':'?'}
    by_name = {}
    for key, c in C['contracts'].items(): by_name.setdefault(c['name'], []).append(key)
    def pick(name, file=None):
        if file and (file+':'+name) in C['contracts']: return C['contracts'][file+':'+name]
        ks = by_name.get(name, [])
        if len(ks) != 1: raise RuntimeError('contract %s: %d matches' % (name, len(ks)))
        return C['contracts'][ks[0]]
    out = []; W = out.append
    errs = [m for m in C['messages'] if m['severity']=='error']; warns = [m for m in C['messages'] if m['severity']!='error']
    tests = man.get('tests') or man.get('proofs') or []
    now_local = (datetime.datetime.now(datetime.timezone.utc)+datetime.timedelta(hours=1)).strftime('%d %b %Y, %H:%M')
    W('# Test run: %s' % os.path.basename(os.path.abspath(pkg)))
    W(''); W('*Harness version 1, %s (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler %s, EVM cancun, optimizer %d runs%s; %d files, %d contracts, %d errors, %d warnings.*' % (now_local, C.get('solc','?'), runs, ', via IR' if ir=='ir' else '', len(C.get('files',[])), len(C['contracts']), len(errs), len(warns)))
    summary = []; body = []
    if errs:
        body.append('## Compiler errors\n\n```\n' + '\n'.join(m['text'][:1500] for m in errs[:12]) + '\n```\n')
    for t in tests:
        tid = t.get('id','?')
        if only and tid not in only: continue
        B = []; P = B.append
        P('## %s: %s' % (tid, t.get('contract')))
        if t.get('claim'): P(''); P('Claim: ' + t['claim'])
        try:
            if errs: raise RuntimeError('not run: the package does not compile')
            order = list(t.get('deploy') or []) + [{'name':'test','contract':t['contract'],'args':t.get('constructor_args') or [], 'file':t.get('file')}]
            names = {}
            for i, d in enumerate(order): names[d['name']] = create_addr(RUNNER, i)
            names['proof'] = names['test']
            calls1 = []; sizes = []
            for d in order:
                c = pick(d['contract'], d.get('file'))
                data = '0x' + c['initcode'] + b''.join(enc_arg(a, names) for a in d.get('args') or []).hex()
                calls1.append({'from':RUNNER, 'data':data}); sizes.append((d['name'], d['contract'], len(c['initcode'])//2, len(c['runtime'])//2))
            ov1 = {RUNNER: {'nonce':'0x0'}}; synth = []
            def set_bal(ov, token, holder, amount):
                ta = ADDR[token]; s = find_balance_slot(ta, token); ov.setdefault(ta, {}).setdefault('stateDiff', {})[bal_key(holder, s)] = '0x'+pad(int(amount)).hex()
            def resolve(x):
                x = str(x)
                if x.startswith('$'): return names[x[1:]]
                if x in ADDR: return ADDR[x]
                return x.lower()
            for f in t.get('fund') or []:
                set_bal(ov1, f['token'], resolve(f.get('to','$test')), f['amount']); synth.append('funding: %s %s on %s' % (fmt(int(f['amount'])), f['token'], f.get('to','$test')))
            blk = rpc('eth_getBlockByNumber', ['latest', False]); base = int(blk['timestamp'],16); bn = int(blk['number'],16)
            tcur = base + 1
            blocks = [{'blockOverrides':{'time':hex(tcur)}, 'stateOverrides':ov1, 'calls':calls1}]
            fixtures = t.get('fixtures') or t.get('overrides') or []
            for stp in t['steps']:
                tcur += max(1, int(stp.get('after_seconds', 1)))
                c = pick(t['contract'], t.get('file')); sel = c['methods'].get(stp['fn']+'()')
                if not sel: raise RuntimeError('no function %s() in %s' % (stp['fn'], t['contract']))
                b = {'blockOverrides':{'time':hex(tcur)}, 'calls':[{'from':RUNNER, 'to':names['test'], 'data':'0x'+sel}]}
                ov = {}
                for fx in fixtures:
                    if fx.get('before_step') != stp['fn']: continue
                    if 'replace' in fx or 'code_of' in fx:
                        target = resolve(fx.get('replace') or fx.get('address')); src = pick(fx.get('with_code_of') or fx.get('code_of'))
                        if src['immutables']: raise RuntimeError('fixture code %s has immutables' % src['name'])
                        ov.setdefault(target, {})['code'] = '0x'+src['runtime']
                    if 'set_balance' in fx:
                        sb = fx['set_balance']; set_bal(ov, sb['token'], resolve(sb['of']), sb['amount'])
                    if 'slot' in fx:
                        ov.setdefault(resolve(fx['address']), {}).setdefault('stateDiff', {})[fx['slot']] = fx['value']
                    synth.append('before %s: %s' % (stp['fn'], fx.get('label','(no label)')))
                if ov: b['stateOverrides'] = ov
                blocks.append(b)
            t0 = time.time()
            res = rpc('eth_simulateV1', [{'blockStateCalls':blocks, 'validation':False}, hex(bn)])
            ms = int((time.time()-t0)*1000)
            P(''); P('Run on block %s (%s UTC), one request, %d ms. Test contract at `%s`.' % (fmt(bn), datetime.datetime.fromtimestamp(base, datetime.timezone.utc).strftime('%d %b %Y %H:%M:%S'), ms, names['test']))
            if synth: P(''); P('Test fixtures: ' + '; '.join(synth) + '.')
            P(''); P('| Created | Contract | Creation code | Runtime | Status | Gas |'); P('|---|---|---|---|---|---|')
            gas_all = 0; ok_all = True; npass = nfail = 0
            for (nm, cn, isz, rsz), cr in zip(sizes, res[0]['calls']):
                g = int(cr['gasUsed'],16); gas_all += g; st = cr['status']=='0x1'; ok_all &= st
                P('| %s | %s | %s bytes | %s bytes | %s | %s |' % (nm, cn, fmt(isz), fmt(rsz), 'ok' if st else 'FAILED '+json.dumps(cr.get('error',{}))[:120], fmt(g)))
            P('')
            for stp, br in zip(t['steps'], res[1:]):
                cr = br['calls'][0]; g = int(cr['gasUsed'],16); gas_all += g; st = cr['status']=='0x1'; ok_all &= st
                P('**%s** (%s UTC, block %s): %s, gas %s' % (stp['fn'], datetime.datetime.fromtimestamp(int(br['timestamp'],16), datetime.timezone.utc).strftime('%d %b %H:%M:%S'), fmt(int(br['number'],16)), 'ok' if st else 'REVERTED ' + json.dumps(cr.get('error',{}))[:300], fmt(g)))
                P('')
                for l in cr.get('logs') or []:
                    if l['address'].lower() != names['test']: continue
                    d = bytes.fromhex(l['data'][2:])
                    if l['topics'][0] == T_CHECK:
                        okb = int.from_bytes(d[0:32],'big')==1; got = int.from_bytes(d[32:64],'big'); want = int.from_bytes(d[64:96],'big')
                        off = int.from_bytes(d[96:128],'big'); ln = int.from_bytes(d[off:off+32],'big'); note = d[off+32:off+32+ln].decode('utf-8','replace')
                        npass += okb; nfail += (not okb)
                        P('- %s `%s`: got %s, want %s%s' % ('PASS' if okb else '**FAIL**', idstr(l['topics'][1]), fmt(got), fmt(want), (' (' + note + ')') if note else ''))
                    elif l['topics'][0] == T_INFO:
                        P('- info `%s`: %s' % (idstr(l['topics'][1]), fmt(int.from_bytes(d[0:32],'big'))))
                P('')
            verdict = 'PASS' if (ok_all and nfail == 0 and npass > 0) else 'FAIL'
            P('**%s: %s.** Checks: %d pass, %d fail. Gas in all: %s.' % (tid, verdict, npass, nfail, fmt(gas_all)))
            summary.append((tid, t.get('contract'), verdict, npass, nfail, fmt(gas_all), ''))
        except Exception as e:
            P(''); P('**%s: NOT RUN.** %s' % (tid, str(e)[:600])); summary.append((tid, t.get('contract'), 'NOT RUN', 0, 0, '', str(e)[:80]))
        body.append('\n'.join(B) + '\n')
    W(''); W('**In three lines.**')
    np_ = sum(1 for s in summary if s[2]=='PASS'); W('1. %d of %d tests pass; %d fail; %d not run.' % (np_, len(summary), sum(1 for s in summary if s[2]=='FAIL'), sum(1 for s in summary if s[2]=='NOT RUN')))
    W('2. A test passes when no step reverts and every check says ok. The state is the chain\'s newest at the block named per test.')
    W('3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.')
    W(''); W('| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |'); W('|---|---|---|---|---|---|---|')
    for s in summary: W('| %s | %s | %s | %d | %d | %s | %s |' % s)
    W(''); out.extend(body)
    if warns: W('## Compiler warnings (%d)\n\n```\n%s\n```' % (len(warns), '\n'.join(m['text'][:300] for m in warns[:15])))
    open(report, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print(json.dumps({'tests':len(summary), 'pass':np_, 'report':report, 'sha':hashlib.sha256(open(report,'rb').read()).hexdigest()[:16]}))
main()
