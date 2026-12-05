# Test run: pack

*Harness version 1, 05 Dec 2026, 20:48 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 22 of 32 tests pass; 0 fail; 10 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T1 | T1_Main | PASS | 21 | 0 | 28,967,780 |  |
| T1b | T1b_Cash | PASS | 6 | 0 | 7,714,314 |  |
| T2 | T2_Fallback | PASS | 22 | 0 | 21,525,967 |  |
| T2b | T2b_FailedPayout | PASS | 11 | 0 | 27,020,562 |  |
| T2c | T2c_NoLag | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T3 | T3_Force | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T3b | T3b_Liquid | PASS | 14 | 0 | 29,362,296 |  |
| T4 | T4_Rate | PASS | 13 | 0 | 17,678,131 |  |
| T4b | T4b_Yield | PASS | 7 | 0 | 26,946,652 |  |
| T4c | T4c_OnePercent | PASS | 15 | 0 | 11,609,136 |  |
| T5 | T5_Seed | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T5b | T5b_Unseeded | PASS | 2 | 0 | 10,348,964 |  |
| T6 | T6_Signal | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T6b | T6b_Timer | PASS | 5 | 0 | 26,346,689 |  |
| T6c | T6c_Gap | PASS | 9 | 0 | 27,245,853 |  |
| T6dA | T6dA_Recovery | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T6dB | T6dB_Recovery | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T6e | T6e_Bar | PASS | 18 | 0 | 13,163,809 |  |
| T6f | T6f_Sparse | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T6g | T6g_FrozenBar | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T1c | T1c_Claim | PASS | 4 | 0 | 1,166,991 |  |
| T3c | T3c_Router | PASS | 33 | 0 | 22,061,297 |  |
| T3d | T3d_FailedF | PASS | 15 | 0 | 28,258,162 |  |
| T6h | T6h_Boundary | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |
| T1d | T1d_CashClaim | NOT RUN | 0 | 0 |  | eth_simulateV1: {"code": -32000, "message": "unsupported block number 130905866" |
| T3e | T3e_Refresh | PASS | 22 | 0 | 20,170,087 |  |
| T3f | T3f_IdleAtom | PASS | 12 | 0 | 19,595,731 |  |
| T3g | T3g_MainDust | PASS | 22 | 0 | 32,479,073 |  |
| T3h | T3h_AgeAllowance | PASS | 22 | 0 | 20,613,451 |  |
| T3i | T3i_MixedCash | PASS | 18 | 0 | 31,266,851 |  |
| T6i | T6i_FailedSignal | PASS | 7 | 0 | 23,648,945 |  |
| T6j | T6j_PartialSignal | PASS | 20 | 0 | 28,474,245 |  |

## T1: T1_Main

Claim: Blocked allocations leave new deposits idle; ordinary exits draw and trim the holding.

Run on block 130,905,801 (05 Dec 2026 19:48:10 UTC), one request, 175 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 3,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T1_Main | 18,811 bytes | 18,626 bytes | ok | 4,074,068 |

**step1** (05 Dec 19:48:12 UTC, block 130,905,803): ok, gas 15,981,983

- PASS `T1_enter`: got 1, want 1
- PASS `T1_at_cap`: got 1, want 1
- info `T1_mark`: 1,999,999,999

**step2** (05 Dec 19:48:13 UTC, block 130,905,804): ok, gas 1,317,146

- PASS `T1_cap_deposit`: got 1, want 1
- PASS `T1_no_new_shares`: got 1,969,289,401,321,838,880,726, want 1,969,289,401,321,838,880,726
- PASS `T1_no_new_exposure`: got 1,999,999,999, want 1,999,999,999
- PASS `T1_idle_credit`: got 200,000,000, want 200,000,000
- PASS `T1_over_cap`: got 3,176,797,424, want 3,176,797,424 (expected error selector)
- PASS `T1_idle_exit`: got 1, want 1
- PASS `T1_no_charge`: got 100,000,000, want 100,000,000
- PASS `T1_main_unchanged`: got 1,969,289,401,321,838,880,726, want 1,969,289,401,321,838,880,726

**step3** (05 Dec 19:48:14 UTC, block 130,905,805): ok, gas 1,509,123

- PASS `T1_draw_exit`: got 1, want 1
- PASS `T1_draw_paid`: got 200,000,000, want 200,000,000
- PASS `T1_trim_required`: got 1, want 1
- PASS `T1_cash_consumed`: got 3,500,000,000, want 3,500,000,000 (fixture precondition; not a real-market proof)
- PASS `T1_re_read_trim`: got 1, want 1
- PASS `T1_half_after_draw`: got 1, want 1
- info `T1_drawn`: 600,000,008

**step4** (05 Dec 19:53:14 UTC, block 130,905,806): ok, gas 929,432

- PASS `T1_signal`: got 1, want 1
- PASS `T1_blocked_deposit`: got 1, want 1
- PASS `T1_blocked_idle`: got 600,000,008, want 600,000,008
- PASS `T1_blocked_exposure`: got 1,378,502,574,402,209,982,446, want 1,378,502,574,402,209,982,446
- PASS `T1_signal_refusal`: got 3,694,906,102, want 3,694,906,102 (expected error selector)

**T1: PASS.** Checks: 21 pass, 0 fail. Gas in all: 28,967,780.

## T1b: T1b_Cash

Claim: The main route delivers F but refuses F plus one atom, subject to the explicit share funding fixture.

Run on block 130,905,815 (05 Dec 2026 19:48:12 UTC), one request, 109 ms. Test contract at `0xed591dc4375a9e8c959da1aaa3712ac1063fcc18`.

Test fixtures: funding: 2,000,000,000 USDG on $test; funding: 200,000,000,000,000,000,000,000,000 MAIN_VAULT on $test; before step2: L: simulated main idle USD 1; synthetic main share funding supported in order 5c run, not a real owner balance..

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| test | T1b_Cash | 5,337 bytes | 5,172 bytes | ok | 1,173,728 |

**step1** (05 Dec 19:48:14 UTC, block 130,905,817): ok, gas 2,180,192

- info `T1b_F`: 78,046,453,619,036
- PASS `T1b_covers_idle`: got 1, want 1
- PASS `T1b_real_deposit`: got 1, want 1

**step2** (05 Dec 19:48:15 UTC, block 130,905,818): ok, gas 893,943

- info `T1b_F_now`: 33,056,351,335,849
- info `T1b_claim`: 186,147,885,847,054
- PASS `T1b_claim_precondition`: got 1, want 1
- PASS `T1b_F_plus_atom`: got 100, want 100 (expected market liquidity error, not insufficient shares)
- PASS `T1b_F_withdraw`: got 1, want 1
- PASS `T1b_cash_received`: got 33,056,351,335,849, want 33,056,351,335,849

**T1b: PASS.** Checks: 6 pass, 0 fail. Gas in all: 7,714,314.

## T2: T2_Fallback

Claim: Failed or stale marks use the dated fallback and deposits close while idle exits continue.

Run on block 130,905,814 (05 Dec 2026 19:48:12 UTC), one request, 168 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 125,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T2_Fallback | 16,623 bytes | 16,455 bytes | ok | 3,604,708 |

**step1** (05 Dec 19:48:14 UTC, block 130,905,816): ok, gas 11,549,490

- PASS `T2_deposit`: got 1, want 1
- PASS `T2_last_good`: got 50,000,000,000, want 50,000,000,000
- PASS `T2_two_good`: got 50,000,000,000, want 50,000,000,000

**step2** (05 Dec 19:48:15 UTC, block 130,905,817): ok, gas 456,343

- PASS `T2_failed_mark`: got 50,000,000,000, want 50,000,000,000
- PASS `T2_gas_hog_mark`: got 50,000,000,000, want 50,000,000,000
- PASS `T2_exit`: got 1, want 1
- PASS `T2_paid`: got 10,000,000,000, want 10,000,000,000
- PASS `T2_age_not_renewed`: got 1,796,500,094, want 1,796,500,094
- PASS `T2_gas_age`: got 1,796,500,094, want 1,796,500,094
- PASS `T2_deposit_refused`: got 1,364,950,233, want 1,364,950,233 (expected error selector)

**step3** (08 Dec 19:48:13 UTC, block 130,905,818): ok, gas 291,217

- PASS `T2_before_72h`: got 259,199, want 259,199
- PASS `T2_before_cut`: got 50,000,000,000, want 50,000,000,000
- PASS `T2_stale_answers`: got 50,000,000,000, want 50,000,000,000
- PASS `T2_stale_refused`: got 1,364,950,233, want 1,364,950,233 (expected error selector)

**step4** (08 Dec 19:48:14 UTC, block 130,905,819): ok, gas 236,679

- PASS `T2_at_72h`: got 259,200, want 259,200
- PASS `T2_cut`: got 40,000,000,000, want 40,000,000,000
- PASS `T2_second_cut`: got 40,000,000,000, want 40,000,000,000
- PASS `T2_book_cut`: got 90,000,000,000, want 90,000,000,000

**step5** (08 Dec 19:48:15 UTC, block 130,905,820): ok, gas 231,502

- PASS `T2_refresh`: got 1, want 1
- PASS `T2_recovered_one`: got 49,000,000,000, want 49,000,000,000
- PASS `T2_recovered_two`: got 48,000,000,000, want 48,000,000,000
- PASS `T2_new_time`: got 1,796,759,295, want 1,796,759,295

**T2: PASS.** Checks: 22 pass, 0 fail. Gas in all: 21,525,967.

## T2b: T2b_FailedPayout

Claim: A failed mark does not renew the cache age on a payout drawn from that holding.

Run on block 130,905,821 (05 Dec 2026 19:48:12 UTC), one request, 193 ms. Test contract at `0x5a730ecde1fedf5c387a4497153d5ec56ba1517c`.

Test fixtures: funding: 3,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| markBuilder | MainMarkBuilder | 8,536 bytes | 8,508 bytes | ok | 1,882,165 |
| test | T2b_FailedPayout | 15,388 bytes | 15,176 bytes | ok | 3,328,986 |

**step1** (05 Dec 19:48:14 UTC, block 130,905,823): ok, gas 16,019,938

- PASS `T2b_enter`: got 1, want 1
- PASS `T2b_cache`: got 1, want 1
- PASS `T2b_idle_empty`: got 0, want 0

**step2** (05 Dec 19:48:15 UTC, block 130,905,824): ok, gas 633,445

- PASS `T2b_read_fails`: got 1, want 1
- PASS `T2b_fallback`: got 1,999,999,999, want 1,999,999,999
- PASS `T2b_failed_mark_payout`: got 1, want 1
- PASS `T2b_paid`: got 100,000,000, want 100,000,000
- PASS `T2b_holding_sold`: got 1, want 1
- PASS `T2b_cache_debited`: got 1,899,999,999, want 1,899,999,999
- PASS `T2b_paid_age_unchanged`: got 1,796,500,094, want 1,796,500,094
- PASS `T2b_elapsed_age`: got 1, want 1

**T2b: PASS.** Checks: 11 pass, 0 fail. Gas in all: 27,020,562.

## T2c: T2c_NoLag

Claim: A failed zero-valued read alone shuts deposits with zero book lag.

**T2c: NOT RUN.** HTTP Error 429: Too Many Requests

## T3: T3_Force

Claim: Accrued forced exit charges 1% on the forced proceeds and enforces the whole-sale floor. The mark is refreshed in an earlier step.

**T3: NOT RUN.** HTTP Error 429: Too Many Requests

## T3b: T3b_Liquid

Claim: Ordinary cash is used first; with both cash routes dry a force may sell one holding while another remains.

Run on block 130,905,824 (05 Dec 2026 19:48:13 UTC), one request, 200 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 5,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3b_Liquid | 17,506 bytes | 17,307 bytes | ok | 3,788,262 |

**step1** (05 Dec 19:48:15 UTC, block 130,905,826): ok, gas 17,974,626

- PASS `T3b_a`: got 1, want 1
- PASS `T3b_b`: got 1, want 1
- PASS `T3b_idle_before`: got 2,000,000,000, want 2,000,000,000
- PASS `T3b_idle_empty`: got 0, want 0
- PASS `T3b_main_cash`: got 1, want 1

**step2** (05 Dec 19:48:16 UTC, block 130,905,827): ok, gas 1,513,772

- PASS `T3b_force_refused`: got 2,525,787,988, want 2,525,787,988 (expected error selector)
- PASS `T3b_ordinary_main_exit`: got 1, want 1
- PASS `T3b_no_charge`: got 100,000,000, want 100,000,000

**step3** (05 Dec 19:48:17 UTC, block 130,905,828): ok, gas 929,608

- PASS `T3b_dry_main`: got 0, want 0
- PASS `T3b_dry_idle`: got 0, want 0
- PASS `T3b_other_holding`: got 1, want 1
- PASS `T3b_dry_force`: got 0, want 0 (force with other holding and no ordinary cash)
- PASS `T3b_dry_paid`: got 99,000,000, want 99,000,000
- PASS `T3b_dry_sold`: got 99,000,000, want 99,000,000

**T3b: PASS.** Checks: 14 pass, 0 fail. Gas in all: 29,362,296.

## T4: T4_Rate

Claim: Independent USD 100,000 books measure the zero wait and the 0.1% gift boundary under the 200% annual cap.

Run on block 130,905,826 (05 Dec 2026 19:48:13 UTC), one request, 123 ms. Test contract at `0xfa7a02a6a51322414970519fd7868fec9259777e`.

Test fixtures: funding: 202,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| test | T4_Rate | 14,119 bytes | 13,957 bytes | ok | 3,064,636 |

**step1** (05 Dec 19:48:15 UTC, block 130,905,828): ok, gas 7,648,426

- PASS `T4_seeded`: got 100,000,000,000, want 100,000,000,000
- PASS `T4_rate`: got 63,419,583,967, want 63,419,583,967

**step2** (05 Dec 19:48:16 UTC, block 130,905,829): ok, gas 196,350

- info `T4_001_wait_s`: 0
- PASS `T4_001_no_wait`: got 0, want 0
- PASS `T4_001_cap`: got 100,000,000,000, want 100,000,000,000
- PASS `T4_001_open`: got 1, want 1

**step3** (05 Dec 19:48:17 UTC, block 130,905,830): ok, gas 6,509,726

- info `T4_01_wait_s`: 14,192
- PASS `T4_01_exact_wait`: got 14,192, want 14,192
- PASS `T4_01_shut`: got 1,364,950,233, want 1,364,950,233 (expected error selector)

**step4** (05 Dec 23:44:48 UTC, block 130,905,831): ok, gas 98,775

- PASS `T4_01_before`: got 14,191, want 14,191
- PASS `T4_01_cap_before`: got 100,089,998,731, want 100,089,998,731
- PASS `T4_01_still_shut`: got 1,364,950,233, want 1,364,950,233 (expected error selector)
- info `T4_01_last_shut_s`: 14,191

**step5** (05 Dec 23:44:50 UTC, block 130,905,832): ok, gas 160,218

- PASS `T4_01_after`: got 14,193, want 14,193
- PASS `T4_01_cap_after`: got 100,090,011,415, want 100,090,011,415
- PASS `T4_01_open`: got 1, want 1
- info `T4_01_first_open_s`: 14,193

**T4: PASS.** Checks: 13 pass, 0 fail. Gas in all: 17,678,131.

## T4b: T4b_Yield

Claim: A 4% annual yield is recognised under the 200% cap; a 3% cap creates lag; losses enter in full.

Run on block 130,905,830 (05 Dec 2026 19:48:13 UTC), one request, 168 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 201,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T4b_Yield | 14,971 bytes | 14,803 bytes | ok | 3,247,468 |

**step1** (05 Dec 19:48:15 UTC, block 130,905,832): ok, gas 17,994,870

- PASS `T4b_high_cap`: got 63,419,583,967, want 63,419,583,967
- PASS `T4b_low_cap`: got 951,293,759, want 951,293,759

**step2** (19 Dec 19:48:15 UTC, block 130,905,833): ok, gas 431,094

- PASS `T4b_high_recognised`: got 100,153,424,657, want 100,153,424,657
- PASS `T4b_low_lag`: got 1, want 1
- PASS `T4b_high_open`: got 1, want 1
- PASS `T4b_low_closed`: got 1,364,950,233, want 1,364,950,233 (expected error selector)

**step3** (19 Dec 19:48:16 UTC, block 130,905,834): ok, gas 117,192

- PASS `T4b_loss_in_full`: got 50,001,000,000, want 50,001,000,000

**T4b: PASS.** Checks: 7 pass, 0 fail. Gas in all: 26,946,652.

## T4c: T4c_OnePercent

Claim: An independent book measures the 1% gift boundary and the one-sum reward; exits remain open.

Run on block 130,905,835 (05 Dec 2026 19:48:14 UTC), one request, 129 ms. Test contract at `0xfa7a02a6a51322414970519fd7868fec9259777e`.

Test fixtures: funding: 105,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| test | T4c_OnePercent | 15,395 bytes | 15,233 bytes | ok | 3,340,428 |

**step1** (05 Dec 19:48:16 UTC, block 130,905,837): ok, gas 7,645,760

- PASS `T4c_seeded`: got 1, want 1
- PASS `T4c_book`: got 100,000,000,000, want 100,000,000,000

**step2** (05 Dec 19:48:17 UTC, block 130,905,838): ok, gas 172,156

- info `T4_1_wait_s`: 156,104
- PASS `T4_1_exact_wait`: got 156,104, want 156,104
- PASS `T4_1_shut`: got 1,364,950,233, want 1,364,950,233 (expected error selector)
- PASS `T4_rate_role`: got 2,192,845,056, want 2,192,845,056 (expected error selector)

**step3** (07 Dec 15:10:00 UTC, block 130,905,839): ok, gas 98,770

- PASS `T4_1_before`: got 156,103, want 156,103
- PASS `T4_1_cap_before`: got 100,989,998,731, want 100,989,998,731
- PASS `T4_1_still_shut`: got 1,364,950,233, want 1,364,950,233 (expected error selector)
- info `T4_1_last_shut_s`: 156,103

**step4** (07 Dec 15:10:02 UTC, block 130,905,840): ok, gas 160,290

- PASS `T4_1_after`: got 156,105, want 156,105
- PASS `T4_1_cap_after`: got 100,990,011,415, want 100,990,011,415
- PASS `T4_1_open`: got 1, want 1
- info `T4_1_first_open_s`: 156,105

**step5** (07 Dec 15:10:03 UTC, block 130,905,841): ok, gas 191,732

- info `T4_reward_wait_s`: 157,678
- PASS `T4_reward_cap`: got 100,991,017,819, want 100,991,017,819
- PASS `T4_reward_shut`: got 1,364,950,233, want 1,364,950,233 (expected error selector)
- PASS `T4_exit_during_lag`: got 1, want 1
- PASS `T4_paid_during_lag`: got 100,000,000, want 100,000,000

**T4c: PASS.** Checks: 15 pass, 0 fail. Gas in all: 11,609,136.

## T5: T5_Seed

Claim: Setup, first shares and seed custody are locked; later deposits retain bounded rounding.

**T5: NOT RUN.** HTTP Error 429: Too Many Requests

## T5b: T5b_Unseeded

Claim: Without the seed the smallest first deposit is vulnerable to a long donation recognition lag.

Run on block 130,905,836 (05 Dec 2026 19:48:14 UTC), one request, 96 ms. Test contract at `0xfa7a02a6a51322414970519fd7868fec9259777e`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| test | T5b_Unseeded | 12,070 bytes | 11,908 bytes | ok | 2,621,727 |

**step1** (05 Dec 19:48:16 UTC, block 130,905,838): ok, gas 7,616,834

- PASS `T5b_atom`: got 1, want 1

**step2** (06 Jun 19:48:16 UTC, block 130,905,839): ok, gas 110,403

- PASS `T5b_unseeded_lag`: got 1,364,950,233, want 1,364,950,233 (expected error selector)
- info `T5b_unseeded_book`: 2
- info `T5b_unseeded_cash`: 1,000,000,001

**T5b: PASS.** Checks: 2 pass, 0 fail. Gas in all: 10,348,964.

## T6: T6_Signal

Claim: A second low after 5 minutes with no intervening high confirms; a high resets; 299 seconds does not confirm.

**T6: NOT RUN.** HTTP Error 429: Too Many Requests

## T6b: T6b_Timer

Claim: A low left uncleared for 60 minutes confirms the exit.

Run on block 130,905,839 (05 Dec 2026 19:48:14 UTC), one request, 152 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6b_Timer | 13,277 bytes | 13,092 bytes | ok | 2,877,449 |

**step1** (05 Dec 19:48:16 UTC, block 130,905,841): ok, gas 15,727,322

- PASS `T6b_initial`: got 1, want 1

**step2** (05 Dec 19:48:17 UTC, block 130,905,842): ok, gas 604,323

- PASS `T6b_not_yet`: got 1, want 1

**step3** (05 Dec 20:48:16 UTC, block 130,905,843): ok, gas 699,604

- PASS `T6b_3599`: got 1, want 1

**step4** (05 Dec 20:48:17 UTC, block 130,905,844): ok, gas 1,281,963

- PASS `T6b_3600`: got 1, want 1
- PASS `T6b_all_out`: got 1, want 1

**T6b: PASS.** Checks: 5 pass, 0 fail. Gas in all: 26,346,689.

## T6c: T6c_Gap

Claim: A three-hour gap after a reading below the median confirms and stale data blocks adding.

Run on block 130,905,844 (05 Dec 2026 19:48:15 UTC), one request, 167 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6c_Gap | 14,159 bytes | 13,974 bytes | ok | 3,068,103 |

**step1** (05 Dec 19:48:17 UTC, block 130,905,846): ok, gas 15,705,243

- PASS `T6c_initial`: got 1, want 1

**step2** (05 Dec 19:48:18 UTC, block 130,905,847): ok, gas 64,897


**step3** (05 Dec 22:48:18 UTC, block 130,905,848): ok, gas 704,131

- PASS `T6c_above_gap_no_exit`: got 1, want 1
- PASS `T6c_above_gap_held`: got 1, want 1

**step4** (05 Dec 22:48:19 UTC, block 130,905,849): ok, gas 678,739

- PASS `T6c_under_median`: got 1, want 1

**step5** (06 Dec 01:48:18 UTC, block 130,905,850): ok, gas 582,353

- PASS `T6c_before_gap`: got 1, want 1
- PASS `T6c_no_new`: got 1, want 1
- PASS `T6c_stale_add_refused`: got 3,694,906,102, want 3,694,906,102 (expected error selector)

**step6** (06 Dec 01:48:19 UTC, block 130,905,851): ok, gas 1,286,359

- PASS `T6c_gap_confirmed`: got 1, want 1
- PASS `T6c_all_out`: got 1, want 1

**T6c: PASS.** Checks: 9 pass, 0 fail. Gas in all: 27,245,853.

## T6dA: T6dA_Recovery

Claim: 23 hourly readings do not reopen; a missing hour and a low reset the count.

**T6dA: NOT RUN.** HTTP Error 429: Too Many Requests

## T6dB: T6dB_Recovery

Claim: 24 consecutive hourly readings reopen and admit the return.

**T6dB: NOT RUN.** HTTP Error 429: Too Many Requests

## T6e: T6e_Bar

Claim: Seven days and 48 hours are exact boundaries; reference median is fixed when two founders give notice.

Run on block 130,905,851 (05 Dec 2026 19:48:15 UTC), one request, 106 ms. Test contract at `0xed591dc4375a9e8c959da1aaa3712ac1063fcc18`.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6e_Bar | 6,950 bytes | 6,778 bytes | ok | 1,520,493 |

**step1** (05 Dec 19:48:17 UTC, block 130,905,853): ok, gas 6,884,166


**step2** (05 Dec 19:53:17 UTC, block 130,905,854): ok, gas 142,554

- PASS `T6e_out`: got 1, want 1
- PASS `T6e_before_7d`: got 140,371,493, want 140,371,493 (expected error selector)

**step3** (12 Dec 19:53:16 UTC, block 130,905,855): ok, gas 44,178

- PASS `T6e_7d_elapsed`: got 604,799, want 604,799
- PASS `T6e_7d_minus_one`: got 140,371,493, want 140,371,493 (expected error selector)

**step4** (12 Dec 19:53:17 UTC, block 130,905,856): ok, gas 1,498,107

- PASS `T6e_7d_exact`: got 604,800, want 604,800
- PASS `T6e_not_lowered`: got 100,000,000,000, want 100,000,000,000
- PASS `T6e_not_founder`: got 2,085,540,725, want 2,085,540,725 (expected error selector)
- PASS `T6e_proposed`: got 1, want 1
- PASS `T6e_two_founders`: got 2,085,540,725, want 2,085,540,725 (expected error selector)
- PASS `T6e_not_approved`: got 2,399,296,594, want 2,399,296,594 (expected error selector)
- PASS `T6e_approved`: got 1, want 1
- PASS `T6e_notice_reference`: got 100,000,000,000, want 100,000,000,000
- info `T6e_reference_median`: 100,000,000,000

**step5** (14 Dec 19:53:16 UTC, block 130,905,857): ok, gas 1,332,274

- PASS `T6e_median_changed`: got 60,000,000,000, want 60,000,000,000
- PASS `T6e_early_notice`: got 140,371,493, want 140,371,493 (expected error selector)
- PASS `T6e_old_bar`: got 100,000,000,000, want 100,000,000,000

**step6** (14 Dec 19:53:17 UTC, block 130,905,858): ok, gas 52,460

- PASS `T6e_new_bar`: got 30,000,000,000, want 30,000,000,000
- PASS `T6e_reference_fixed`: got 100,000,000,000, want 100,000,000,000
- PASS `T6e_not_immediate_entry`: got 1, want 1

**T6e: PASS.** Checks: 18 pass, 0 fail. Gas in all: 13,163,809.

## T6f: T6f_Sparse

Claim: 160 present readings update the median, 159 preserve it and prevent adding.

**T6f: NOT RUN.** HTTP Error 429: Too Many Requests

## T6g: T6g_FrozenBar

Claim: A lower rolling median does not reduce the frozen bar or allow funds back in.

**T6g: NOT RUN.** HTTP Error 429: Too Many Requests

## T1c: T1c_Claim

Claim: The main vault cash cap uses the claim and balance, including atom boundaries.

Run on block 130,905,856 (05 Dec 2026 19:48:16 UTC), one request, 91 ms. Test contract at `0xfa7a02a6a51322414970519fd7868fec9259777e`.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| test | T1c_Claim | 3,205 bytes | 3,043 bytes | ok | 713,790 |

**step1** (05 Dec 19:48:18 UTC, block 130,905,858): ok, gas 453,201

- PASS `T1c_claim_binds`: got 1,000,000,000, want 1,000,000,000
- PASS `T1c_claim_minus_atom`: got 999,999,999, want 999,999,999
- PASS `T1c_claim_plus_atom`: got 1,000,000,000, want 1,000,000,000
- PASS `T1c_balance_binds`: got 500,000,000, want 500,000,000

**T1c: PASS.** Checks: 4 pass, 0 fail. Gas in all: 1,166,991.

## T3c: T3c_Router

Claim: A lender can force only his approved shares and only with an earlier mark; refused paths leave funds untouched.

Run on block 130,905,856 (05 Dec 2026 19:48:16 UTC), one request, 191 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 4,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3c_Router | 23,365 bytes | 23,197 bytes | ok | 5,057,986 |

**step1** (05 Dec 19:48:18 UTC, block 130,905,858): ok, gas 10,114,555

- PASS `T3c_a`: got 1, want 1
- PASS `T3c_b`: got 1, want 1
- PASS `T3c_idle`: got 0, want 0

**step2** (05 Dec 19:48:19 UTC, block 130,905,859): ok, gas 121,209

- PASS `T3c_no_fix`: got 3,886,771,181, want 3,886,771,181 (expected error selector)
- PASS `T3c_fix_after_accrue`: got 1,964,658,850, want 1,964,658,850 (expected error selector)

**step3** (05 Dec 19:48:20 UTC, block 130,905,860): ok, gas 68,589

- PASS `T3c_fixed`: got 1, want 1
- PASS `T3c_second_fix`: got 3,886,771,181, want 3,886,771,181 (expected error selector)

**step4** (05 Dec 19:48:21 UTC, block 130,905,861): ok, gas 105,415

- PASS `T3c_not_carried`: got 1, want 1
- PASS `T3c_separate_tx`: got 3,886,771,181, want 3,886,771,181 (expected error selector)

**step5** (05 Dec 19:48:22 UTC, block 130,905,862): ok, gas 222,193

- PASS `T3c_probe_approved`: got 1, want 1
- PASS `T3c_before_fix_changed`: got 3,886,771,181, want 3,886,771,181 (expected error selector)
- PASS `T3c_change_no_burn`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000
- PASS `T3c_change_no_pay`: got 0, want 0
- PASS `T3c_refresh_in_tx`: got 1, want 1
- PASS `T3c_same_tx_refresh`: got 3,886,771,181, want 3,886,771,181 (expected error selector)
- PASS `T3c_probe_revoked`: got 1, want 1
- PASS `T3c_refresh_restored`: got 1, want 1

**step6** (05 Dec 19:48:23 UTC, block 130,905,863): ok, gas 248,282

- PASS `T3c_no_approval`: got 36, want 36 (expected arithmetic error 0x11)
- PASS `T3c_no_approval_shares`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000
- PASS `T3c_no_approval_cash`: got 0, want 0

**step7** (05 Dec 19:48:24 UTC, block 130,905,864): ok, gas 62,074

- PASS `T3c_approval`: got 1, want 1

**step8** (05 Dec 19:48:25 UTC, block 130,905,865): ok, gas 325,156

- PASS `T3c_one_call`: got 1, want 1
- PASS `T3c_paid`: got 99,000,000, want 99,000,000
- PASS `T3c_charge`: got 1, want 1
- PASS `T3c_other_shares`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000
- PASS `T3c_slots_cleared`: got 1, want 1

**step9** (05 Dec 19:48:26 UTC, block 130,905,866): ok, gas 235,646

- PASS `T3c_other_approval_unusable`: got 36, want 36 (expected arithmetic error 0x11)
- PASS `T3c_a_unchanged`: got 900,010,000,000,000,000,000, want 900,010,000,000,000,000,000
- PASS `T3c_b_unchanged`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000

**step10** (05 Dec 19:48:27 UTC, block 130,905,867): ok, gas 62,021

- PASS `T3c_b_approval`: got 1, want 1

**step11** (05 Dec 19:48:28 UTC, block 130,905,868): ok, gas 282,143

- PASS `T3c_b_one_call`: got 1, want 1
- PASS `T3c_b_paid`: got 99,000,000, want 99,000,000
- PASS `T3c_a_not_spent`: got 900,010,000,000,000,000,000, want 900,010,000,000,000,000,000

**T3c: PASS.** Checks: 33 pass, 0 fail. Gas in all: 22,061,297.

## T3d: T3d_FailedF

Claim: Failed F is not missing cash; actual ordinary payout succeeds and force is refused.

Run on block 130,905,861 (05 Dec 2026 19:48:16 UTC), one request, 162 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 5,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3d_FailedF | 17,110 bytes | 16,911 bytes | ok | 3,702,639 |

**step1** (05 Dec 19:48:18 UTC, block 130,905,863): ok, gas 17,974,248

- PASS `T3d_a`: got 1, want 1
- PASS `T3d_b`: got 1, want 1
- PASS `T3d_idle_before`: got 2,000,000,000, want 2,000,000,000
- PASS `T3d_idle_empty`: got 0, want 0
- PASS `T3d_main_cash`: got 1, want 1

**step2** (05 Dec 19:48:19 UTC, block 130,905,864): ok, gas 1,425,247

- PASS `T3d_F_failed`: got 1, want 1
- PASS `T3d_no_add`: got 1, want 1
- PASS `T3d_force_refused`: got 2,525,787,988, want 2,525,787,988 (expected error selector)
- PASS `T3d_no_force_pay`: got 0, want 0
- PASS `T3d_no_force_burn`: got 2,000,000,000,000,000,000,000, want 2,000,000,000,000,000,000,000
- PASS `T3d_no_force_sale`: got 2,000,000,000, want 2,000,000,000
- PASS `T3d_actual_main_paid`: got 1, want 1
- PASS `T3d_cash`: got 100,000,000, want 100,000,000
- PASS `T3d_no_charge`: got 99,999,999,950,000,000,038, want 99,999,999,950,000,000,038
- PASS `T3d_holding_unchanged`: got 2,000,000,000, want 2,000,000,000

**T3d: PASS.** Checks: 15 pass, 0 fail. Gas in all: 28,258,162.

## T6h: T6h_Boundary

Claim: Freshness and two-thirds recovery are strict at the exact boundary.

**T6h: NOT RUN.** HTTP Error 429: Too Many Requests

## T1d: T1d_CashClaim

Claim: The actual MainCash.read path caps market cash by the main vault claim and includes idle once.

**T1d: NOT RUN.** eth_simulateV1: {"code": -32000, "message": "unsupported block number 130905866"}

## T3e: T3e_Refresh

Claim: A same-second refresh cannot void an unchanged earlier mark; a changed mark still refuses the force.

Run on block 130,905,863 (05 Dec 2026 19:48:17 UTC), one request, 167 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 4,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3e_Refresh | 19,115 bytes | 18,947 bytes | ok | 4,138,492 |

**step1** (05 Dec 19:48:19 UTC, block 130,905,865): ok, gas 10,139,722

- PASS `T3e_deposit_a`: got 1, want 1
- PASS `T3e_deposit_b`: got 1, want 1
- PASS `T3e_approved`: got 1, want 1

**step2** (05 Dec 19:48:20 UTC, block 130,905,866): ok, gas 374,764

- PASS `T3e_stranger_refresh`: got 1, want 1
- PASS `T3e_stranger_repeat`: got 1, want 1
- PASS `T3e_old_date`: got 1,796,500,099, want 1,796,500,099
- PASS `T3e_old_value`: got 3,000,000,000, want 3,000,000,000
- PASS `T3e_same_second_pays`: got 1, want 1
- PASS `T3e_paid`: got 99,000,000, want 99,000,000
- PASS `T3e_sold`: got 99,000,000, want 99,000,000

**step3** (05 Dec 19:48:21 UTC, block 130,905,867): ok, gas 361,081

- PASS `T3e_changed_refresh`: got 1, want 1
- PASS `T3e_changed_repeat`: got 1, want 1
- PASS `T3e_prior_not_overwritten`: got 1,796,500,100, want 1,796,500,100
- PASS `T3e_prior_net`: got 2,901,000,000, want 2,901,000,000
- PASS `T3e_changed_refused`: got 3,886,771,181, want 3,886,771,181 (expected error selector)
- PASS `T3e_no_burn`: got 900,010,000,000,000,000,000, want 900,010,000,000,000,000,000
- PASS `T3e_no_pay`: got 99,000,000, want 99,000,000
- PASS `T3e_no_sale`: got 99,000,000, want 99,000,000
- PASS `T3e_restored_refresh`: got 1, want 1
- PASS `T3e_restored_pays`: got 1, want 1
- PASS `T3e_restored_paid`: got 99,000,000, want 99,000,000
- PASS `T3e_restored_sold`: got 99,000,000, want 99,000,000

**T3e: PASS.** Checks: 22 pass, 0 fail. Gas in all: 20,170,087.

## T3f: T3f_IdleAtom

Claim: The router pays one idle atom first and charges only the remaining forced amount.

Run on block 130,905,869 (05 Dec 2026 19:48:17 UTC), one request, 155 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 3,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3f_IdleAtom | 17,658 bytes | 17,490 bytes | ok | 3,823,550 |

**step1** (05 Dec 19:48:19 UTC, block 130,905,871): ok, gas 10,045,393

- PASS `T3f_deposit`: got 1, want 1
- PASS `T3f_approved`: got 1, want 1
- PASS `T3f_initial_idle`: got 0, want 0

**step2** (05 Dec 19:48:20 UTC, block 130,905,872): ok, gas 222,252

- PASS `T3f_atom_deposit`: got 1, want 1
- PASS `T3f_idle_atom`: got 1, want 1

**step3** (05 Dec 19:48:21 UTC, block 130,905,873): ok, gas 348,508

- PASS `T3f_before_accrual`: got 0, want 0
- PASS `T3f_atom_cannot_block`: got 1, want 1
- PASS `T3f_all_paid`: got 99,000,001, want 99,000,001
- PASS `T3f_force_only_rest`: got 99,000,000, want 99,000,000
- PASS `T3f_rest_charge`: got 99,990,001, want 99,990,001
- PASS `T3f_idle_consumed`: got 0, want 0
- PASS `T3f_stranger_unchanged`: got 1,000,000,000,000, want 1,000,000,000,000

**T3f: PASS.** Checks: 12 pass, 0 fail. Gas in all: 19,595,731.

## T3g: T3g_MainDust

Claim: With F unreadable the router pays an ordinary-only exit and then main dust before a charged force.

Run on block 130,905,869 (05 Dec 2026 19:48:17 UTC), one request, 169 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 6,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3g_MainDust | 21,183 bytes | 20,984 bytes | ok | 4,578,485 |

**step1** (05 Dec 19:48:19 UTC, block 130,905,871): ok, gas 18,447,850

- PASS `T3g_a`: got 1, want 1
- PASS `T3g_b`: got 1, want 1
- PASS `T3g_idle_empty`: got 0, want 0
- PASS `T3g_main_positive`: got 1, want 1

**step2** (05 Dec 19:48:20 UTC, block 130,905,872): ok, gas 1,401,255

- PASS `T3g_b_approved`: got 1, want 1
- PASS `T3g_liquid_only`: got 1, want 1
- PASS `T3g_liquid_paid`: got 100,000,000, want 100,000,000
- PASS `T3g_liquid_no_charge`: got 100,000,000, want 100,000,000
- PASS `T3g_liquid_no_sale`: got 0, want 0

**step3** (05 Dec 19:48:21 UTC, block 130,905,873): ok, gas 1,231,825

- PASS `T3g_drain_precondition`: got 1, want 1
- PASS `T3g_drained_to_dust`: got 1, want 1
- PASS `T3g_dust_exists`: got 1, want 1
- PASS `T3g_a_approved`: got 1, want 1
- PASS `T3g_refresh`: got 1, want 1

**step4** (05 Dec 19:48:22 UTC, block 130,905,874): ok, gas 1,663,630

- PASS `T3g_F_failed`: got 1, want 1
- PASS `T3g_dust_at_force`: got 1, want 1
- PASS `T3g_before_accrual`: got 0, want 0
- PASS `T3g_dust_cannot_block`: got 1, want 1
- PASS `T3g_full_paid`: got 99,000,101, want 99,000,101
- PASS `T3g_force_only_rest`: got 99,000,000, want 99,000,000
- PASS `T3g_rest_charge`: got 99,990,101, want 99,990,101
- PASS `T3g_dust_gone`: got 0, want 0

**T3g: PASS.** Checks: 22 pass, 0 fail. Gas in all: 32,479,073.

## T3h: T3h_AgeAllowance

Claim: A refreshed source cannot renew an old adapter mark; exact shares approved are enough at 3599 seconds, not at 3600 seconds.

Run on block 130,905,871 (05 Dec 2026 19:48:17 UTC), one request, 176 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 3,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3h_AgeAllowance | 20,477 bytes | 20,309 bytes | ok | 4,433,025 |

**step1** (05 Dec 19:48:19 UTC, block 130,905,873): ok, gas 10,015,975

- PASS `T3h_deposit`: got 1, want 1
- PASS `T3h_idle`: got 0, want 0

**step2** (05 Dec 20:48:18 UTC, block 130,905,874): ok, gas 537,889

- PASS `T3h_age_3599`: got 3,599, want 3,599
- PASS `T3h_short_approved`: got 1, want 1
- PASS `T3h_short_refused`: got 36, want 36 (expected arithmetic error 0x11)
- PASS `T3h_short_no_burn`: got 1,000,000,000,000,000,000,000, want 1,000,000,000,000,000,000,000
- PASS `T3h_short_no_pay`: got 0, want 0
- PASS `T3h_exact_approved`: got 1, want 1
- PASS `T3h_age_3599_pays`: got 1, want 1
- PASS `T3h_paid`: got 99,000,000, want 99,000,000
- PASS `T3h_exact_burn`: got 99,990,000,000,000,000,000, want 99,990,000,000,000,000,000
- PASS `T3h_allowance_zero`: got 0, want 0

**step3** (05 Dec 20:48:19 UTC, block 130,905,875): ok, gas 211,356

- PASS `T3h_age_3600`: got 3,600, want 3,600
- PASS `T3h_live_equal`: got 1, want 1
- PASS `T3h_stale_approved`: got 1, want 1
- PASS `T3h_age_3600_refused`: got 3,886,771,181, want 3,886,771,181 (expected error selector)
- PASS `T3h_stale_no_burn`: got 900,010,000,000,000,000,000, want 900,010,000,000,000,000,000
- PASS `T3h_stale_no_pay`: got 99,000,000, want 99,000,000
- PASS `T3h_stale_no_sale`: got 99,000,000, want 99,000,000
- PASS `T3h_refresh`: got 1, want 1

**step4** (05 Dec 20:48:20 UTC, block 130,905,876): ok, gas 259,178

- PASS `T3h_fresh_again`: got 1, want 1
- PASS `T3h_fresh_paid`: got 99,000,000, want 99,000,000

**T3h: PASS.** Checks: 22 pass, 0 fail. Gas in all: 20,613,451.

## T3i: T3i_MixedCash

Claim: The router pays one idle atom and USD 50 of actual main cash before forcing USD 99.

Run on block 130,905,874 (05 Dec 2026 19:48:18 UTC), one request, 157 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 5,000,000,000 USDG on $test; before step3: U: USD 50 main idle; isolated state override.; before step3: U: lending contract cannot deliver any USDG; isolated state override..

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T3i_MixedCash | 19,390 bytes | 19,191 bytes | ok | 4,190,516 |

**step1** (05 Dec 19:48:20 UTC, block 130,905,876): ok, gas 18,440,518

- PASS `T3i_a`: got 1, want 1
- PASS `T3i_b`: got 1, want 1
- PASS `T3i_no_idle_initial`: got 0, want 0

**step2** (05 Dec 19:48:21 UTC, block 130,905,877): ok, gas 1,145,499

- PASS `T3i_atom_deposit`: got 1, want 1
- PASS `T3i_idle_atom`: got 1, want 1
- PASS `T3i_approved`: got 1, want 1
- PASS `T3i_refresh`: got 1, want 1

**step3** (05 Dec 19:48:22 UTC, block 130,905,878): ok, gas 2,334,290

- PASS `T3i_main_idle_fixture`: got 50,000,000, want 50,000,000
- PASS `T3i_market_dry_fixture`: got 0, want 0
- PASS `T3i_holding_above_cash`: got 1, want 1
- PASS `T3i_before_accrual`: got 0, want 0
- PASS `T3i_mixed_pays`: got 1, want 1
- PASS `T3i_full_paid`: got 149,000,001, want 149,000,001
- PASS `T3i_force_only_rest`: got 99,000,000, want 99,000,000
- PASS `T3i_rest_charge`: got 149,990,001, want 149,990,001
- PASS `T3i_idle_consumed`: got 0, want 0
- PASS `T3i_main_cash_consumed`: got 0, want 0
- PASS `T3i_dry_holding_remains`: got 1, want 1

**T3i: PASS.** Checks: 18 pass, 0 fail. Gas in all: 31,266,851.

## T6i: T6i_FailedSignal

Claim: A confirmed fall pays the whole main holding through the ordinary route even with an unreadable F.

Run on block 130,905,876 (05 Dec 2026 19:48:18 UTC), one request, 142 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | MainOnlyBuilder | 8,163 bytes | 8,135 bytes | ok | 1,802,002 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6i_FailedSignal | 13,911 bytes | 13,726 bytes | ok | 3,014,554 |

**step1** (05 Dec 19:48:20 UTC, block 130,905,878): ok, gas 15,705,243

- PASS `T6i_initial`: got 1, want 1

**step2** (05 Dec 19:48:21 UTC, block 130,905,879): ok, gas 80,040

- PASS `T6i_not_out_yet`: got 1, want 1

**step3** (05 Dec 22:48:21 UTC, block 130,905,880): ok, gas 1,357,529

- PASS `T6i_anyone_protect`: got 1, want 1
- PASS `T6i_out_by_gap`: got 1, want 1
- PASS `T6i_F_unread`: got 1, want 1
- PASS `T6i_all_paid`: got 1, want 1
- PASS `T6i_resolved`: got 1, want 1

**T6i: PASS.** Checks: 7 pass, 0 fail. Gas in all: 23,648,945.

## T6j: T6j_PartialSignal

Claim: After a confirmed fall actual partial cash is withdrawn, a dry retry leaves the exit unresolved, and returned cash completes it.

Run on block 130,905,878 (05 Dec 2026 19:48:18 UTC), one request, 162 ms. Test contract at `0x2894cc3137a27e33627326fbb938dd8bd7466b41`.

Test fixtures: funding: 2,000,000,000 USDG on $test; before step3: U: main idle USD 400; synthetic capacity.; before step3: U: lending contract balance zero.; before step4: U: still dry.; before step4: U: still dry.; before step5: U: cash returned to main while F still fails.; before step5: U: lending contract remains dry..

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | MainOnlyBuilder | 8,163 bytes | 8,135 bytes | ok | 1,802,002 |
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6j_PartialSignal | 18,115 bytes | 17,930 bytes | ok | 3,923,449 |

**step1** (05 Dec 19:48:20 UTC, block 130,905,880): ok, gas 15,705,301

- PASS `T6j_initial`: got 1, want 1

**step2** (05 Dec 19:48:21 UTC, block 130,905,881): ok, gas 80,040

- PASS `T6j_not_out_yet`: got 1, want 1

**step3** (05 Dec 22:48:21 UTC, block 130,905,882): ok, gas 1,780,283

- PASS `T6j_main_cash_fixture`: got 400,000,000, want 400,000,000
- PASS `T6j_market_dry_fixture`: got 0, want 0
- PASS `T6j_partial_call`: got 1, want 1
- PASS `T6j_out_by_gap`: got 1, want 1
- PASS `T6j_partial_paid`: got 400,000,000, want 400,000,000
- PASS `T6j_partial_holding`: got 1, want 1
- PASS `T6j_unresolved`: got 1, want 1

**step4** (05 Dec 22:48:22 UTC, block 130,905,883): ok, gas 2,237,152

- PASS `T6j_dry_retry`: got 1, want 1
- PASS `T6j_dry_no_cash`: got 400,000,000, want 400,000,000
- PASS `T6j_dry_unresolved`: got 1, want 1
- PASS `T6j_no_add`: got 3,694,906,102, want 3,694,906,102 (expected error selector)
- PASS `T6j_no_new_holding`: got 1, want 1
- PASS `T6j_deposit_to_idle`: got 1, want 1
- PASS `T6j_deposit_idle_credit`: got 500,000,000, want 500,000,000
- PASS `T6j_no_new_main_shares`: got 554,885,033,075,146,393,935, want 554,885,033,075,146,393,935

**step5** (05 Dec 22:48:23 UTC, block 130,905,884): ok, gas 1,256,441

- PASS `T6j_retry_anyone`: got 1, want 1
- PASS `T6j_rest_paid`: got 1, want 1
- PASS `T6j_resolved`: got 1, want 1

**T6j: PASS.** Checks: 20 pass, 0 fail. Gas in all: 28,474,245.

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
