# Test run: pack

*Harness version 1, 05 Dec 2026, 20:54 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 2 of 4 tests pass; 0 fail; 2 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T6f | T6f_Sparse | PASS | 10 | 0 | 16,782,771 |  |
| T6g | T6g_FrozenBar | PASS | 8 | 0 | 42,209,379 |  |
| T6h | T6h_Boundary | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T1d | T1d_CashClaim | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |

## T6f: T6f_Sparse

Claim: 160 present readings update the median, 159 preserve it and prevent adding.

Run on block 130,909,433 (05 Dec 2026 19:54:42 UTC), one request, 113 ms. Test contract at `0xed591dc4375a9e8c959da1aaa3712ac1063fcc18`.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6f_Sparse | 4,581 bytes | 4,385 bytes | ok | 1,002,801 |

**step1** (05 Dec 19:54:44 UTC, block 130,909,435): ok, gas 12,771,295

- PASS `T6f_initial_160`: got 100,000,000,000, want 100,000,000,000
- PASS `T6f_initial_159`: got 100,000,000,000, want 100,000,000,000

**step2** (06 Dec 04:54:44 UTC, block 130,909,436): ok, gas 792,295

- PASS `T6f_160_count`: got 160, want 160
- PASS `T6f_160_median`: got 60,000,000,000, want 60,000,000,000
- PASS `T6f_160_time`: got 1,796,532,884, want 1,796,532,884
- PASS `T6f_160_add`: got 1, want 1

**step3** (06 Dec 05:54:44 UTC, block 130,909,437): ok, gas 526,803

- PASS `T6f_159_count`: got 159, want 159
- PASS `T6f_159_median`: got 100,000,000,000, want 100,000,000,000
- PASS `T6f_159_time`: got 1,796,500,484, want 1,796,500,484
- PASS `T6f_159_no_add`: got 1, want 1

**T6f: PASS.** Checks: 10 pass, 0 fail. Gas in all: 16,782,771.

## T6g: T6g_FrozenBar

Claim: A lower rolling median does not reduce the frozen bar or allow funds back in.

Run on block 130,909,438 (05 Dec 2026 19:54:43 UTC), one request, 192 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | MainOnlyBuilder | 8,163 bytes | 8,135 bytes | ok | 1,802,002 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6g_FrozenBar | 14,481 bytes | 14,296 bytes | ok | 3,137,777 |

**step1** (05 Dec 19:54:45 UTC, block 130,909,440): ok, gas 15,722,267


**step2** (05 Dec 19:59:45 UTC, block 130,909,441): ok, gas 1,294,911

- PASS `T6g_exit`: got 1, want 1
- PASS `T6g_initial_bar`: got 100,000,000,000, want 100,000,000,000

**step3** (05 Dec 20:59:45 UTC, block 130,909,442): ok, gas 1,286,269

- PASS `T6g_fallen_median`: got 60,000,000,000, want 60,000,000,000
- PASS `T6g_frozen_bar`: got 100,000,000,000, want 100,000,000,000

**step4** (05 Dec 21:59:45 UTC, block 130,909,443): ok, gas 728,125


**step5** (05 Dec 22:59:45 UTC, block 130,909,444): ok, gas 728,034


**step6** (05 Dec 23:59:45 UTC, block 130,909,445): ok, gas 726,827


**step7** (06 Dec 00:59:45 UTC, block 130,909,446): ok, gas 726,757


**step8** (06 Dec 01:59:45 UTC, block 130,909,447): ok, gas 726,643


**step9** (06 Dec 02:59:45 UTC, block 130,909,448): ok, gas 726,571


**step10** (06 Dec 03:59:45 UTC, block 130,909,449): ok, gas 727,523


**step11** (06 Dec 04:59:45 UTC, block 130,909,450): ok, gas 724,756


**step12** (06 Dec 05:59:45 UTC, block 130,909,451): ok, gas 727,292


**step13** (06 Dec 06:59:45 UTC, block 130,909,452): ok, gas 727,199


**step14** (06 Dec 07:59:45 UTC, block 130,909,453): ok, gas 723,850


**step15** (06 Dec 08:59:45 UTC, block 130,909,454): ok, gas 723,712


**step16** (06 Dec 09:59:45 UTC, block 130,909,455): ok, gas 726,899


**step17** (06 Dec 10:59:45 UTC, block 130,909,456): ok, gas 726,806


**step18** (06 Dec 11:59:45 UTC, block 130,909,457): ok, gas 747,266


**step19** (06 Dec 12:59:45 UTC, block 130,909,458): ok, gas 746,736


**step20** (06 Dec 13:59:45 UTC, block 130,909,459): ok, gas 746,159


**step21** (06 Dec 14:59:45 UTC, block 130,909,460): ok, gas 745,518


**step22** (06 Dec 15:59:45 UTC, block 130,909,461): ok, gas 744,942


**step23** (06 Dec 16:59:45 UTC, block 130,909,462): ok, gas 744,389


**step24** (06 Dec 17:59:45 UTC, block 130,909,463): ok, gas 743,767


**step25** (06 Dec 18:59:45 UTC, block 130,909,464): ok, gas 743,105


**step26** (06 Dec 19:59:45 UTC, block 130,909,465): ok, gas 1,143,700

- PASS `T6g_final_bar`: got 100,000,000,000, want 100,000,000,000
- PASS `T6g_recovery_zero`: got 0, want 0
- PASS `T6g_stays_out`: got 1, want 1
- PASS `T6g_no_money_back`: got 3,694,906,102, want 3,694,906,102 (expected error selector)

**T6g: PASS.** Checks: 8 pass, 0 fail. Gas in all: 42,209,379.

## T6h: T6h_Boundary

Claim: Freshness and two-thirds recovery are strict at the exact boundary.

**T6h: NOT RUN.** HTTP Error 429: Too Many Requests

## T1d: T1d_CashClaim

Claim: The actual MainCash.read path caps market cash by the main vault claim and includes idle once.

**T1d: NOT RUN.** HTTP Error 429: Too Many Requests

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
