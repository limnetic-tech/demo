# Test run: pack

*Harness version 1, 05 Dec 2026, 21:00 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 1 of 1 tests pass; 0 fail; 0 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T6dA | T6dA_Recovery | PASS | 9 | 0 | 41,833,388 |  |

## T6dA: T6dA_Recovery

Claim: 23 hourly readings do not reopen; a missing hour and a low reset the count.

Run on block 130,912,712 (05 Dec 2026 20:00:39 UTC), one request, 183 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | MainOnlyBuilder | 8,163 bytes | 8,135 bytes | ok | 1,802,002 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6dA_Recovery | 14,121 bytes | 13,936 bytes | ok | 3,060,006 |

**step1** (05 Dec 20:00:41 UTC, block 130,912,714): ok, gas 15,729,841

- PASS `T6d_initial`: got 1, want 1

**step2** (05 Dec 20:05:41 UTC, block 130,912,715): ok, gas 1,294,897

- PASS `T6d_out`: got 1, want 1
- PASS `T6d_bar`: got 100,000,000,000, want 100,000,000,000

**step3** (05 Dec 21:05:41 UTC, block 130,912,716): ok, gas 718,708


**step4** (05 Dec 22:05:41 UTC, block 130,912,717): ok, gas 731,231


**step5** (05 Dec 23:05:41 UTC, block 130,912,718): ok, gas 731,051


**step6** (06 Dec 00:05:41 UTC, block 130,912,719): ok, gas 729,933


**step7** (06 Dec 01:05:41 UTC, block 130,912,720): ok, gas 729,863


**step8** (06 Dec 02:05:41 UTC, block 130,912,721): ok, gas 729,749


**step9** (06 Dec 03:05:41 UTC, block 130,912,722): ok, gas 729,677


**step10** (06 Dec 04:05:41 UTC, block 130,912,723): ok, gas 730,540


**step11** (06 Dec 05:05:41 UTC, block 130,912,724): ok, gas 727,862


**step12** (06 Dec 06:05:41 UTC, block 130,912,725): ok, gas 730,398


**step13** (06 Dec 07:05:41 UTC, block 130,912,726): ok, gas 730,305


**step14** (06 Dec 08:05:41 UTC, block 130,912,727): ok, gas 726,956


**step15** (06 Dec 09:05:41 UTC, block 130,912,728): ok, gas 726,818


**step16** (06 Dec 10:05:41 UTC, block 130,912,729): ok, gas 730,005


**step17** (06 Dec 11:05:41 UTC, block 130,912,730): ok, gas 750,972


**step18** (06 Dec 12:05:41 UTC, block 130,912,731): ok, gas 750,372


**step19** (06 Dec 13:05:41 UTC, block 130,912,732): ok, gas 749,820


**step20** (06 Dec 14:05:41 UTC, block 130,912,733): ok, gas 749,177


**step21** (06 Dec 15:05:41 UTC, block 130,912,734): ok, gas 748,624


**step22** (06 Dec 16:05:41 UTC, block 130,912,735): ok, gas 748,048


**step23** (06 Dec 17:05:41 UTC, block 130,912,736): ok, gas 747,407


**step24** (06 Dec 18:05:41 UTC, block 130,912,737): ok, gas 746,784


**step25** (06 Dec 19:05:41 UTC, block 130,912,738): ok, gas 753,131

- PASS `T6d_23`: got 23, want 23
- PASS `T6d_not_back`: got 1, want 1

**step26** (06 Dec 21:05:41 UTC, block 130,912,739): ok, gas 656,181

- PASS `T6d_gap_restart`: got 1, want 1
- PASS `T6d_gap_out`: got 1, want 1

**step27** (06 Dec 22:05:41 UTC, block 130,912,740): ok, gas 653,453

- PASS `T6d_reset`: got 0, want 0
- PASS `T6d_bar_fixed`: got 100,000,000,000, want 100,000,000,000

**T6dA: PASS.** Checks: 9 pass, 0 fail. Gas in all: 41,833,388.

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
