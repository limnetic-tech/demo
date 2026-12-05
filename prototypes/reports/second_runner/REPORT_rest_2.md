# Test run: pack

*Harness version 1, 05 Dec 2026, 20:53 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 2 of 3 tests pass; 0 fail; 1 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T6 | T6_Signal | PASS | 12 | 0 | 28,269,163 |  |
| T6dA | T6dA_Recovery | NOT RUN | 0 | 0 |  | eth_simulateV1: {"code": -32000, "message": "unsupported block number 130908869" |
| T6dB | T6dB_Recovery | PASS | 8 | 0 | 42,627,624 |  |

## T6: T6_Signal

Claim: A second low after 5 minutes with no intervening high confirms; a high resets; 299 seconds does not confirm.

Run on block 130,908,865 (05 Dec 2026 19:53:40 UTC), one request, 161 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6_Signal | 14,730 bytes | 14,545 bytes | ok | 3,191,687 |

**step1** (05 Dec 19:53:42 UTC, block 130,908,867): ok, gas 15,730,842

- PASS `T6_holding`: got 1, want 1
- PASS `T6_median`: got 100,000,000,000, want 100,000,000,000

**step2** (05 Dec 19:53:43 UTC, block 130,908,868): ok, gas 737,550

- PASS `T6_one_low`: got 1, want 1

**step3** (05 Dec 19:58:42 UTC, block 130,908,869): ok, gas 721,907

- PASS `T6_below_no_reset`: got 1,796,500,423, want 1,796,500,423
- PASS `T6_299s_no_exit`: got 1, want 1

**step4** (05 Dec 19:58:43 UTC, block 130,908,870): ok, gas 66,297

- PASS `T6_honest_reset`: got 0, want 0

**step5** (05 Dec 19:58:44 UTC, block 130,908,871): ok, gas 737,506

- PASS `T6_after_reset_no_exit`: got 1, want 1

**step6** (05 Dec 20:03:44 UTC, block 130,908,872): ok, gas 1,927,346

- PASS `T6_confirmed`: got 1, want 1
- PASS `T6_no_role`: got 1, want 1
- PASS `T6_anyone_protect`: got 1, want 1
- PASS `T6_all_out`: got 1, want 1
- PASS `T6_idle`: got 1, want 1

**T6: PASS.** Checks: 12 pass, 0 fail. Gas in all: 28,269,163.

## T6dA: T6dA_Recovery

Claim: 23 hourly readings do not reopen; a missing hour and a low reset the count.

**T6dA: NOT RUN.** eth_simulateV1: {"code": -32000, "message": "unsupported block number 130908869"}

## T6dB: T6dB_Recovery

Claim: 24 consecutive hourly readings reopen and admit the return.

Run on block 130,908,868 (05 Dec 2026 19:53:41 UTC), one request, 200 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | MainOnlyBuilder | 8,163 bytes | 8,135 bytes | ok | 1,802,002 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6dB_Recovery | 14,304 bytes | 14,119 bytes | ok | 3,099,638 |

**step1** (05 Dec 19:53:43 UTC, block 130,908,870): ok, gas 15,729,942

- PASS `T6d_initial`: got 1, want 1

**step2** (05 Dec 19:58:43 UTC, block 130,908,871): ok, gas 1,294,910

- PASS `T6d_out`: got 1, want 1
- PASS `T6d_bar`: got 100,000,000,000, want 100,000,000,000

**step3** (05 Dec 20:58:43 UTC, block 130,908,872): ok, gas 718,686


**step4** (05 Dec 21:58:43 UTC, block 130,908,873): ok, gas 731,209


**step5** (05 Dec 22:58:43 UTC, block 130,908,874): ok, gas 731,118


**step6** (05 Dec 23:58:43 UTC, block 130,908,875): ok, gas 729,911


**step7** (06 Dec 00:58:43 UTC, block 130,908,876): ok, gas 729,841


**step8** (06 Dec 01:58:43 UTC, block 130,908,877): ok, gas 729,727


**step9** (06 Dec 02:58:43 UTC, block 130,908,878): ok, gas 729,655


**step10** (06 Dec 03:58:43 UTC, block 130,908,879): ok, gas 730,607


**step11** (06 Dec 04:58:43 UTC, block 130,908,880): ok, gas 727,840


**step12** (06 Dec 05:58:43 UTC, block 130,908,881): ok, gas 730,376


**step13** (06 Dec 06:58:43 UTC, block 130,908,882): ok, gas 730,283


**step14** (06 Dec 07:58:43 UTC, block 130,908,883): ok, gas 726,934


**step15** (06 Dec 08:58:43 UTC, block 130,908,884): ok, gas 726,796


**step16** (06 Dec 09:58:43 UTC, block 130,908,885): ok, gas 729,983


**step17** (06 Dec 10:58:43 UTC, block 130,908,886): ok, gas 729,890


**step18** (06 Dec 11:58:43 UTC, block 130,908,887): ok, gas 750,350


**step19** (06 Dec 12:58:43 UTC, block 130,908,888): ok, gas 749,820


**step20** (06 Dec 13:58:43 UTC, block 130,908,889): ok, gas 749,243


**step21** (06 Dec 14:58:43 UTC, block 130,908,890): ok, gas 748,602


**step22** (06 Dec 15:58:43 UTC, block 130,908,891): ok, gas 748,026


**step23** (06 Dec 16:58:43 UTC, block 130,908,892): ok, gas 747,473


**step24** (06 Dec 17:58:43 UTC, block 130,908,893): ok, gas 746,851


**step25** (06 Dec 18:58:43 UTC, block 130,908,894): ok, gas 753,166

- PASS `T6d_again_23`: got 23, want 23
- PASS `T6d_still_out`: got 1, want 1

**step26** (06 Dec 19:58:43 UTC, block 130,908,895): ok, gas 2,085,168

- PASS `T6d_back_24`: got 1, want 1
- PASS `T6d_admit`: got 1, want 1
- PASS `T6d_money_back`: got 1, want 1

**T6dB: PASS.** Checks: 8 pass, 0 fail. Gas in all: 42,627,624.

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
