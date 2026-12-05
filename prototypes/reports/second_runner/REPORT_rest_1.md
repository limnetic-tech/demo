# Test run: pack

*Harness version 1, 05 Dec 2026, 20:52 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 3 of 3 tests pass; 0 fail; 0 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T2c | T2c_NoLag | PASS | 5 | 0 | 17,722,639 |  |
| T3 | T3_Force | PASS | 27 | 0 | 20,805,286 |  |
| T5 | T5_Seed | PASS | 19 | 0 | 24,909,487 |  |

## T2c: T2c_NoLag

Claim: A failed zero-valued read alone shuts deposits with zero book lag.

Run on block 130,908,306 (05 Dec 2026 19:52:38 UTC), one request, 150 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T2c_NoLag | 13,792 bytes | 13,624 bytes | ok | 2,992,660 |

**step1** (05 Dec 19:52:40 UTC, block 130,908,308): ok, gas 9,420,795

- PASS `T2c_open_control`: got 1, want 1
- PASS `T2c_zero_holding`: got 0, want 0

**step2** (05 Dec 19:52:41 UTC, block 130,908,309): ok, gas 153,156

- PASS `T2c_only_read_fails`: got 1, want 1
- PASS `T2c_no_lag`: got 1,000,000,000, want 1,000,000,000
- PASS `T2c_fail_only_refusal`: got 1,364,950,233, want 1,364,950,233 (expected error selector)

**T2c: PASS.** Checks: 5 pass, 0 fail. Gas in all: 17,722,639.

## T3: T3_Force

Claim: Accrued forced exit charges 1% on the forced proceeds and enforces the whole-sale floor. The mark is refreshed in an earlier step.

Run on block 130,908,310 (05 Dec 2026 19:52:39 UTC), one request, 172 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 11,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3_Force | 21,374 bytes | 21,206 bytes | ok | 4,632,268 |

**step1** (05 Dec 19:52:41 UTC, block 130,908,312): ok, gas 9,654,895

- PASS `T3_deposit_a`: got 1, want 1
- PASS `T3_deposit_b`: got 1, want 1
- PASS `T3_idle`: got 100,000,000, want 100,000,000

**step2** (05 Dec 19:52:42 UTC, block 130,908,313): ok, gas 209,636

- PASS `T3_accrual_required`: got 1,964,658,850, want 1,964,658,850 (expected error selector)
- PASS `T3_ordinary_first`: got 2,525,787,988, want 2,525,787,988 (expected error selector)
- PASS `T3_ordinary_exit`: got 1, want 1
- PASS `T3_ordinary_paid`: got 100,000,000, want 100,000,000
- PASS `T3_no_penalty`: got 100,000,000,000,000,000,000, want 100,000,000,000,000,000,000

**step3** (05 Dec 19:52:43 UTC, block 130,908,314): ok, gas 579,833

- PASS `T3_no_allowance`: got 36, want 36 (expected arithmetic error 0x11)
- PASS `T3_changed_mark`: got 3,886,771,181, want 3,886,771,181 (expected error selector)
- PASS `T3_over_floor`: got 3,002,011,602, want 3,002,011,602 (expected error selector)
- PASS `T3_cost_020`: got 1, want 1
- PASS `T3_paid_020`: got 998,000,001, want 998,000,001
- PASS `T3_charge_020`: got 1, want 1
- PASS `T3_remain_020`: got 1,000,000,002, want 1,000,000,002
- PASS `T3_econ_020`: got 8,899,999,998, want 8,899,999,998
- PASS `T3_other_shares_020`: got 4,000,000,000,000,000,000,000, want 4,000,000,000,000,000,000,000
- PASS `T3_credit_020`: got 4,003,589,735, want 3,999,101,325 (claim with charge exceeds counterfactual without charge)
- info `T3_penalty_020`: 9,980,001
- info `T3_loss_020`: 2,000,001

**step4** (06 Dec 19:52:43 UTC, block 130,908,315): ok, gas 104,777


**step5** (06 Dec 19:52:44 UTC, block 130,908,316): ok, gas 345,465

- PASS `T3_retained_020`: got 4,003,589,735, want 4,003,589,735 (remaining claim after recognition; greater than same sale without charge)
- info `T3_without_charge_020`: 3,999,101,325
- PASS `T3_cost_100`: got 1, want 1
- PASS `T3_paid_100`: got 99,000,000, want 99,000,000
- PASS `T3_charge_100`: got 1, want 1
- PASS `T3_remain_100`: got 100,000,000, want 100,000,000
- PASS `T3_econ_100`: got 8,799,999,998, want 8,799,999,998
- PASS `T3_other_shares_100`: got 4,000,000,000,000,000,000,000, want 4,000,000,000,000,000,000,000
- PASS `T3_credit_100`: got 4,003,585,185, want 4,003,134,833 (claim with charge exceeds counterfactual without charge)
- info `T3_penalty_100`: 990,000
- info `T3_loss_100`: 1,000,000

**step6** (07 Dec 19:52:44 UTC, block 130,908,317): ok, gas 122,384

- PASS `T3_retained_100`: got 4,003,585,185, want 4,003,585,185 (remaining claim after recognition; greater than same sale without charge)
- info `T3_without_charge_100`: 4,003,134,833

**T3: PASS.** Checks: 27 pass, 0 fail. Gas in all: 20,805,286.

## T5: T5_Seed

Claim: Setup, first shares and seed custody are locked; later deposits retain bounded rounding.

Run on block 130,908,310 (05 Dec 2026 19:52:39 UTC), one request, 141 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 3,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T5_Seed | 17,885 bytes | 17,700 bytes | ok | 3,873,996 |

**step1** (05 Dec 19:52:41 UTC, block 130,908,312): ok, gas 15,173,291

- PASS `T5_before_ready`: got 1,364,950,233, want 1,364,950,233 (expected error selector)
- PASS `T5_force_charge`: got 10,000,000,000,000,000, want 10,000,000,000,000,000
- PASS `T5_recorder_ready`: got 1, want 1
- PASS `T5_seed`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000
- PASS `T5_roles`: got 1, want 1
- PASS `T5_zero_perf`: got 0, want 0
- PASS `T5_zero_management`: got 0, want 0
- PASS `T5_gates`: got 1, want 1
- PASS `T5_role_locked`: got 1, want 1

**step2** (05 Dec 19:52:42 UTC, block 130,908,313): ok, gas 389,819

- PASS `T5_atom`: got 1, want 1 (rounding at most one USDG atom)
- PASS `T5_small`: got 10,000,000, want 10,000,000 (rounding at most one USDG atom)
- PASS `T5_seed_redeem`: got 2,271,688,401, want 2,271,688,401 (expected error selector)
- PASS `T5_seed_transfer`: got 2,271,688,401, want 2,271,688,401 (expected error selector)
- PASS `T5_lock_no_exec`: got 254,696,300, want 254,696,300 (expected error selector)
- PASS `T5_no_role_change`: got 2,192,845,056, want 2,192,845,056 (expected error selector)
- PASS `T5_no_role_submit`: got 2,192,845,056, want 2,192,845,056 (expected error selector)

**step3** (06 Jun 19:52:42 UTC, block 130,908,314): ok, gas 316,353

- PASS `T5_donation_atom`: got 0, want 1 (rounding at most one USDG atom)
- PASS `T5_donation_small`: got 9,999,999, want 10,000,000 (rounding at most one USDG atom)
- PASS `T5_seed_unchanged`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000

**T5: PASS.** Checks: 19 pass, 0 fail. Gas in all: 24,909,487.

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
