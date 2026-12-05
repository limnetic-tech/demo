# Test report: prototypes of the vault's main route

*Prototypes for tests. Not for deployment. Nothing is deployed and no contract is audited.*

**In three lines.**
1. 32 of 32 tests pass with 430 checks (427 names), none failed and no step reverted, on two runners written apart from each other, as a read-only simulation of Robinhood Chain (chain 4663) on its public node. Last run, 5 Dec 2026: the first runner at 19:51 UTC on blocks 130,906,834 to 130,907,805; the second from 19:48 to 20:00 UTC on blocks 130,905,801 to 130,912,712. Nothing was sent to the chain.
2. What the tests do not catch: on 29 Nov 2026 a blind check broke 69 rules on purpose and the tests caught 58. Of the other 11, five changes make no difference that a test could see, and six sit on paths no test covers yet.
3. Not repaired: the blind check's seven findings and one fault our own probes found. They stand below, before the results. An engineer started an initial scope check of this code on 4 Dec 2026; there is no contract yet, no human review is finished, and none of this is an audit.

## What is open

**Who checked.** The code is written by one AI system and checked by another. The blind check was a separate AI review, run blind: it gave its verdict, accept with changes, before it saw our own results. It asked for changes on its findings 1, 2 and 4. None of the eight points below is repaired.

| # | The blind check's findings of 29 Nov 2026 | Severity | Confidence |
|---|---|---|---|
| 1 | A forced exit asks that the live value equal the earlier record exactly. A holding whose value moves every second could never be forced. | medium | medium |
| 2 | When the main lending vault's value cannot be read, the exit under the signal pays at most the stored value per call, and after 72 hours 80% of it. | medium | medium |
| 3 | With a low amount of gas chosen by the caller, the exit under the signal succeeds and pays nothing (case K44 in the demo). Our probe confirmed it: with 6.9, 7.0 or 7.1 million gas each call succeeds and pays USD 0 of a payable USD 123.456789; the signal stays set, and anyone can call again with enough gas. | low | high |
| 4 | Six paths have no test: the search, the extra idle cash in the router, a failed read while not out, the handling of a call that runs out of gas, the flag on the readable path, and the earlier record after a sale. | low | high |
| 5 | Any call to the vault earlier in the same transaction makes a forced exit fail. A forced exit has to be a transaction of its own. | low | high |
| 6 | In a mixed exit the exact approval is hard to quote; a change between the approval and the forced exit makes it fall short. | low | medium |
| 7 | The heaviest test has little gas to spare under what the public node takes per simulation (see the results). | low | medium |

**Found by our own probes** (case K42 in the demo; we rate it medium): the exit call fails whole when free cash reads too high. The prototype asks the main lending vault for the amount unchecked; the main lending vault refuses and the whole call fails: nothing leaves, nothing is marked unresolved, and a signal confirmed in that call is undone. In our probe all USD 870.54 stayed in, though USD 400 could have left. How often this happens on the real route is not known. Planned repair: fall back to what the main lending vault pays.

**Checks that cannot fail.** 11 of the 430 checks only echo a fixture, stand at the start of a transaction or echo the manifest's timing; the blind check names them.

**What these tests are not.** They are not tests of product code: no product code exists yet. They cover the main route only; the adapters for a posted reward, for holding and for a loan have no prototype. Balances, replaced code and synthetic holdings exist only inside the simulation; the code marks them "PROTOTYPE" and the runners list them per test as fixtures. Nothing about what the vault would earn follows from these tests.

## The blind check in numbers

| | Changes |
|---|---|
| Rules broken on purpose | 69 |
| Caught by the tests | 58 |
| Not caught: the change makes no difference a test could see | 5 |
| Not caught: the path has no test yet | 6 |

## Results of 5 Dec 2026

Compiler 0.8.28, EVM cancun, optimizer 200 runs: 41 files, 64 contracts, no errors, one warning (a notice on transient storage). Each test is one `eth_simulateV1` request on top of the chain's newest state: contracts are created inside the request and are gone after it.

| Test | What it shows, in the test's own words | Checks | Gas, first runner | Second runner |
|---|---|---|---|---|
| T1 | Blocked allocations leave new deposits idle; ordinary exits draw and trim the holding. | 21 | 28,967,780 | same checks, same gas |
| T1b | The main route delivers F but refuses F plus one atom, subject to the explicit share funding fixture. | 6 | 7,714,314 | same checks, same gas |
| T2 | Failed or stale marks use the dated fallback and deposits close while idle exits continue. | 22 | 21,525,967 | same checks, same gas |
| T2b | A failed mark does not renew the cache age on a payout drawn from that holding. | 11 | 27,020,562 | same checks, same gas |
| T2c | A failed zero-valued read alone shuts deposits with zero book lag. | 5 | 17,722,639 | same checks, same gas |
| T3 | Accrued forced exit charges 1% on the forced proceeds and enforces the whole-sale floor. The mark is refreshed in an earlier step. | 27 | 20,805,286 | same checks, same gas |
| T3b | Ordinary cash is used first; with both cash routes dry a force may sell one holding while another remains. | 14 | 29,362,296 | same checks, same gas |
| T4 | Independent USD 100,000 books measure the zero wait and the 0.1% gift boundary under the 200% annual cap. | 13 | 17,678,131 | same checks, same gas |
| T4b | A 4% annual yield is recognised under the 200% cap; a 3% cap creates lag; losses enter in full. | 7 | 26,946,652 | same checks, same gas |
| T4c | An independent book measures the 1% gift boundary and the one-sum reward; exits remain open. | 15 | 11,609,136 | same checks, same gas |
| T5 | Setup, first shares and seed custody are locked; later deposits retain bounded rounding. | 19 | 24,909,487 | same checks, same gas |
| T5b | Without the seed the smallest first deposit is vulnerable to a long donation recognition lag. | 2 | 10,348,964 | same checks, same gas |
| T6 | A second low after 5 minutes with no intervening high confirms; a high resets; 299 seconds does not confirm. | 12 | 28,269,163 | same checks, same gas |
| T6b | A low left uncleared for 60 minutes confirms the exit. | 5 | 26,346,689 | same checks, same gas |
| T6c | A three-hour gap after a reading below the median confirms and stale data blocks adding. | 9 | 27,245,853 | same checks, same gas |
| T6dA | 23 hourly readings do not reopen; a missing hour and a low reset the count. | 9 | 41,812,306 | same checks, gas 41,833,388 |
| T6dB | 24 consecutive hourly readings reopen and admit the return. | 8 | 42,627,624 | same checks, same gas |
| T6e | Seven days and 48 hours are exact boundaries; reference median is fixed when two founders give notice. | 18 | 13,163,809 | same checks, same gas |
| T6f | 160 present readings update the median, 159 preserve it and prevent adding. | 10 | 16,782,771 | same checks, same gas |
| T6g | A lower rolling median does not reduce the frozen bar or allow funds back in. | 8 | 42,209,379 | same checks, same gas |
| T1c | The main vault cash cap uses the claim and balance, including atom boundaries. | 4 | 1,166,991 | same checks, same gas |
| T3c | A lender can force only his approved shares and only with an earlier mark; refused paths leave funds untouched. | 33 | 22,061,297 | same checks, same gas |
| T3d | Failed F is not missing cash; actual ordinary payout succeeds and force is refused. | 15 | 28,258,162 | same checks, same gas |
| T6h | Freshness and two-thirds recovery are strict at the exact boundary. | 10 | 13,352,718 | same checks, gas 14,013,143 |
| T1d | The actual MainCash.read path caps market cash by the main vault claim and includes idle once. | 4 | 4,412,822 | same checks, same gas |
| T3e | A same-second refresh cannot void an unchanged earlier mark; a changed mark still refuses the force. | 22 | 20,170,087 | same checks, same gas |
| T3f | The router pays one idle atom first and charges only the remaining forced amount. | 12 | 19,595,731 | same checks, same gas |
| T3g | With F unreadable the router pays an ordinary-only exit and then main dust before a charged force. | 22 | 32,479,073 | same checks, same gas |
| T3h | A refreshed source cannot renew an old adapter mark; exact shares approved are enough at 3599 seconds, not at 3600 seconds. | 22 | 20,613,451 | same checks, same gas |
| T3i | The router pays one idle atom and USD 50 of actual main cash before forcing USD 99. | 18 | 31,266,851 | same checks, same gas |
| T6i | A confirmed fall pays the whole main holding through the ordinary route even with an unreadable F. | 7 | 23,648,945 | same checks, same gas |
| T6j | After a confirmed fall actual partial cash is withdrawn, a dry retry leaves the exit unresolved, and returned cash completes it. | 20 | 28,474,245 | same checks, same gas |
| All | | 430 | | |

"F" in these lines is the reading of the cash that could leave the main lending vault at once; an "atom" is the smallest unit of a dollar, USD 0.000001.

**The heaviest tests.** T6dB: 42.63 million gas; T6g: 42.21 million; T6dA: 41.81 million. The public node takes about 45 million gas per simulation, so the heaviest has about 2.37 million to spare. A test's total is the sum of several transactions; the largest single one is a setup of 18.45 million gas (T3g, step1). The chain's limit per transaction was 32 million when we read it on 29 Nov 2026.

**The second runner.** It has no retry. In its first pass the public node stopped 10 of the 32 tests, nine by its rate limit and one by a block error; they were run again by their ids until each had run, and every attempt is kept in `reports/second_runner/`. Every test gives the same checks as on the first runner. Gas is the same in 30 of 32 tests; T6dA differs by 21,082 and T6h differs by 660,425 on a later block.

**Gas moves with the block.** An earlier full run of the first runner that evening, at 19:35 UTC (`reports/first_runner/REPORT_earlier_run.md`; the same runner before its comments were tidied), passed the same 430 checks and differed in gas in T6 (27,659,564 against 28,269,163). Not traced yet: which read makes the gas of these tests depend on the block.

**The files under test.** The 42 files in `pack/` (code, tests and manifest) are byte for byte the ones the blind check and the runs of 29 Nov 2026 used; the builder's three files of notes are not published. Their sums are in `SHA256SUMS.txt`; check them with `cd prototypes/pack && sha256sum -c ../SHA256SUMS.txt`.

**The runners' own reports.** `reports/first_runner/REPORT.md` and `report.json` hold every step and every check with the value got and the value wanted; `reports/second_runner/` holds the second runner's.

How to repeat the run: `README.md`.

---

An independent project on Robinhood Chain. Nothing is live. Not for persons in the UK or the US.
