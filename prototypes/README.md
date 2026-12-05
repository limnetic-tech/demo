# Prototypes of the vault's main route

*Prototypes for tests. Not for deployment. Nothing here is deployed, audited or a product.*

**In three lines.**
1. Four prototype files and one file of test doubles (309 lines, 14 contracts), their interfaces and 32 tests of the vault's main route: lending USDG in the chain's main lending vault, with the limits around it.
2. The tests run as a read-only simulation of Robinhood Chain (chain 4663) on its public node; nothing is sent to the chain. They pass 32 of 32 with 430 checks on two runners written apart from each other. The last run is in `TEST_REPORT.md`.
3. The report says first what is open: 11 of 69 rules broken on purpose were not caught, and the blind check's seven findings and one fault our own probes found are not repaired. The blind check was a separate AI review. An engineer started an initial scope check of this code on 4 Dec 2026; there is no contract yet, no human review is finished, and none of this is an audit.

## What is here

| Path | What it is |
|---|---|
| `pack/contracts/` | Four prototype files, `Adapters.sol`, `Control.sol`, `ForceRouter.sol` and `Recorder.sol`, and the test doubles in `Doubles.sol` |
| `pack/interfaces/` | `Core.sol`: short excerpts of public interfaces. `Addresses.sol`: public contracts of the chain; no address of ours |
| `pack/scenarios/` | The 32 tests and two helper files |
| `pack/manifest.json` | The list of tests, their steps, their funding inside the simulation and the compiler settings |
| `runner/` | The first runner |
| `runner2/` | The second runner, written apart from the first |
| `reports/` | Both runners' own reports of the last run, and an earlier run of the same evening |
| `TEST_REPORT.md` | The last run in short, with what is open said first |
| `SHA256SUMS.txt` | The sums of the 42 files in `pack/`; check with `cd prototypes/pack && sha256sum -c ../SHA256SUMS.txt` |

## What the tests cover

- T1: deposits, ordinary exits and the main lending vault's cash limits.
- T2: a value reading that fails or grows old: a dated fallback, deposits shut, exits from idle cash go on.
- T3: the forced exit, with its charge of 1% and its floor, and the router that pays ordinary cash first.
- T4: the cap on how fast a gain is counted, and gifts to the vault.
- T5: setup, the first shares and the locked seed.
- T6: the exit signal: when a fall is confirmed, when the vault may go back in, and the exact boundaries of both.

Each test's own claim is in `pack/manifest.json` and, with every check, in the reports.

They cover the main route only. There is no prototype of the adapters for a posted reward, for holding or for a loan, and no product code exists yet.

## How to run the tests

You need Python 3 with the package `pycryptodome`, Node.js, `curl` and a connection to the chain's public node. Nothing needs a wallet or a key: each test is one `eth_simulateV1` request, with senders that have no keys, on top of the chain's newest state. Contracts are created inside the request and are gone after it.

```
cd prototypes/runner
npm install
python3 runner.py ../pack ../out
```

`npm install` fetches the Solidity compiler 0.8.28. The runner writes `../out/REPORT.md` and `../out/report.json`, and retries by itself when the node limits requests.

The second runner:

```
cd prototypes/runner2
npm install
mkdir -p ../out2
python3 run_tests.py ../pack ../out2/REPORT.md
```

It has no retry. When the node limits requests, run the tests that did not run again by their ids, for example `python3 run_tests.py ../pack ../out2/REPORT_rest.md T6 T6h`.

A run reads the chain's state at that moment, so gas can differ a little from ours; the checks should not.

## How to read the files

- The code is as our builder wrote it and as it was checked: we did not tidy it for publication. The builder's three files of notes are not published.
- Comments and the manifest carry working labels. V: run or read at the source by the writer. L: taken from a file the writer did not verify. U: not verified. R7 to R11: rulings of our own review. Numbers such as D300 and "MR-4.1" point to our own notes of decisions and to the version of the rule the tests were written against; the working rule in our docs is MR-4.2. "Order 5c" and "Order 6 R1" to "R4" are earlier build rounds and their rulings; "05_TEMPLATE" and "CHAIN_READS" are notes of ours that are not published; "p05" in a storage key is our internal number for the project.
- One comment names "the Leitstand": our name for the project's control desk.
- `Core.sol` holds short excerpts, function signatures only, of the interfaces of Morpho's open-source vault contract (its repository `vault-v2` at commit `2df6ca5626af55bc281c3823a46353b97f38b0f4`), which the chain's main lending vault runs on. Those interface files are under the MIT License, Copyright (c) 2025 Morpho Association; one signature comes from that repository's factory contract, which is under GPL-2.0-or-later. No endorsement by any project named here is claimed.

## No licence

These files are published so that anyone can read them and run their tests. No other right is granted: not to copy them into other work, not to deploy them and not to use them in a product. The five contracts and the two helper files say so in their first line, "PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.", and 40 of the 41 Solidity files are marked "UNLICENSED". The exception is `pack/interfaces/Core.sol`, which is marked MIT, as the interfaces it excerpts are.

## How the code is made

Built with two AI systems that work together and check each other, under the founders' direction. Still to come, in this order: review and editing by our own engineer (to be named), then an outside audit. Product code is published with its audit report, before anyone can deposit.

---

An independent project on Robinhood Chain. Nothing is live. Nothing here is an offer or advice. Not for persons in the UK or the US.
