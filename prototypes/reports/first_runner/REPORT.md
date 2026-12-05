# Test run in a read-only simulation of chain 4663

Run 2026-12-05 19:51 UTC on the public node. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs. Nothing was sent to the chain.

| Test | Verdict | Checks | Failed | Steps reverted | Gas | On block |
|---|---|---|---|---|---|---|
| T1 | PASS | 21 | 0 | 0 | 28,967,780 | 130,906,834 |
| T1b | PASS | 6 | 0 | 0 | 7,714,314 | 130,906,853 |
| T2 | PASS | 22 | 0 | 0 | 21,525,967 | 130,906,895 |
| T2b | PASS | 11 | 0 | 0 | 27,020,562 | 130,906,897 |
| T2c | PASS | 5 | 0 | 0 | 17,722,639 | 130,906,902 |
| T3 | PASS | 27 | 0 | 0 | 20,805,286 | 130,906,944 |
| T3b | PASS | 14 | 0 | 0 | 29,362,296 | 130,906,988 |
| T4 | PASS | 13 | 0 | 0 | 17,678,131 | 130,906,989 |
| T4b | PASS | 7 | 0 | 0 | 26,946,652 | 130,906,994 |
| T4c | PASS | 15 | 0 | 0 | 11,609,136 | 130,906,999 |
| T5 | PASS | 19 | 0 | 0 | 24,909,487 | 130,907,037 |
| T5b | PASS | 2 | 0 | 0 | 10,348,964 | 130,907,040 |
| T6 | PASS | 12 | 0 | 0 | 28,269,163 | 130,907,047 |
| T6b | PASS | 5 | 0 | 0 | 26,346,689 | 130,907,091 |
| T6c | PASS | 9 | 0 | 0 | 27,245,853 | 130,907,093 |
| T6dA | PASS | 9 | 0 | 0 | 41,812,306 | 130,907,095 |
| T6dB | PASS | 8 | 0 | 0 | 42,627,624 | 130,907,720 |
| T6e | PASS | 18 | 0 | 0 | 13,163,809 | 130,907,724 |
| T6f | PASS | 10 | 0 | 0 | 16,782,771 | 130,907,725 |
| T6g | PASS | 8 | 0 | 0 | 42,209,379 | 130,907,730 |
| T1c | PASS | 4 | 0 | 0 | 1,166,991 | 130,907,734 |
| T3c | PASS | 33 | 0 | 0 | 22,061,297 | 130,907,734 |
| T3d | PASS | 15 | 0 | 0 | 28,258,162 | 130,907,738 |
| T6h | PASS | 10 | 0 | 0 | 13,352,718 | 130,907,778 |
| T1d | PASS | 4 | 0 | 0 | 4,412,822 | 130,907,780 |
| T3e | PASS | 22 | 0 | 0 | 20,170,087 | 130,907,780 |
| T3f | PASS | 12 | 0 | 0 | 19,595,731 | 130,907,786 |
| T3g | PASS | 22 | 0 | 0 | 32,479,073 | 130,907,790 |
| T3h | PASS | 22 | 0 | 0 | 20,613,451 | 130,907,792 |
| T3i | PASS | 18 | 0 | 0 | 31,266,851 | 130,907,798 |
| T6i | PASS | 7 | 0 | 0 | 23,648,945 | 130,907,801 |
| T6j | PASS | 20 | 0 | 0 | 28,474,245 | 130,907,805 |

## T1 (T1_Main): PASS

Blocked allocations leave new deposits idle; ordinary exits draw and trim the holding.

Fixtures (synthetic):
- before step1: 3,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T1_Main | ok | 4,074,068 |  |
| step1 | ok | 15,981,983 | 1 |
| step2 | ok | 1,317,146 | 1 |
| step3 | ok | 1,509,123 | 1 |
| step4 | ok | 929,432 | 300 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T1_enter | PASS | 1 | 1 |  |
| step1 | T1_at_cap | PASS | 1 | 1 |  |
| step2 | T1_cap_deposit | PASS | 1 | 1 |  |
| step2 | T1_no_new_shares | PASS | 1,969,289,155,329,505,985,894 | 1,969,289,155,329,505,985,894 |  |
| step2 | T1_no_new_exposure | PASS | 1,999,999,999 | 1,999,999,999 |  |
| step2 | T1_idle_credit | PASS | 200,000,000 | 200,000,000 |  |
| step2 | T1_over_cap | PASS | 3,176,797,424 | 3,176,797,424 | expected error selector |
| step2 | T1_idle_exit | PASS | 1 | 1 |  |
| step2 | T1_no_charge | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T1_main_unchanged | PASS | 1,969,289,155,329,505,985,894 | 1,969,289,155,329,505,985,894 |  |
| step3 | T1_draw_exit | PASS | 1 | 1 |  |
| step3 | T1_draw_paid | PASS | 200,000,000 | 200,000,000 |  |
| step3 | T1_trim_required | PASS | 1 | 1 |  |
| step3 | T1_cash_consumed | PASS | 3,500,000,000 | 3,500,000,000 | fixture precondition; not a real-market proof |
| step3 | T1_re_read_trim | PASS | 1 | 1 |  |
| step3 | T1_half_after_draw | PASS | 1 | 1 |  |
| step4 | T1_signal | PASS | 1 | 1 |  |
| step4 | T1_blocked_deposit | PASS | 1 | 1 |  |
| step4 | T1_blocked_idle | PASS | 600,000,008 | 600,000,008 |  |
| step4 | T1_blocked_exposure | PASS | 1,378,502,402,207,571,718,798 | 1,378,502,402,207,571,718,798 |  |
| step4 | T1_signal_refusal | PASS | 3,694,906,102 | 3,694,906,102 | expected error selector |

Values for the record: T1_mark (step1) = 1,999,999,999; T1_drawn (step3) = 600,000,008

After the request the test's address held 0 bytes of code on the chain.

## T1b (T1b_Cash): PASS

The main route delivers F but refuses F plus one atom, subject to the explicit share funding fixture.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)
- before step1: 200,000,000,000,000,000,000,000,000 units of MAIN_VAULT put on $test (funding)
- before step2: L: simulated main idle USD 1; synthetic main share funding supported in order 5c run, not a real owner balance.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create T1b_Cash | ok | 1,173,728 |  |
| step1 | ok | 2,180,192 | 1 |
| step2 | ok | 893,943 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T1b_covers_idle | PASS | 1 | 1 |  |
| step1 | T1b_real_deposit | PASS | 1 | 1 |  |
| step2 | T1b_claim_precondition | PASS | 1 | 1 |  |
| step2 | T1b_F_plus_atom | PASS | 100 | 100 | expected market liquidity error, not insufficient shares |
| step2 | T1b_F_withdraw | PASS | 1 | 1 |  |
| step2 | T1b_cash_received | PASS | 33,057,472,415,849 | 33,057,472,415,849 |  |

Values for the record: T1b_F (step1) = 78,047,484,200,113; T1b_F_now (step2) = 33,057,472,415,849; T1b_claim (step2) = 186,147,977,836,974

After the request the test's address held 0 bytes of code on the chain.

## T2 (T2_Fallback): PASS

Failed or stale marks use the dated fallback and deposits close while idle exits continue.

Fixtures (synthetic):
- before step1: 125,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T2_Fallback | ok | 3,604,708 |  |
| step1 | ok | 11,549,490 | 1 |
| step2 | ok | 456,343 | 1 |
| step3 | ok | 291,217 | 259198 |
| step4 | ok | 236,679 | 1 |
| step5 | ok | 231,502 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T2_deposit | PASS | 1 | 1 |  |
| step1 | T2_last_good | PASS | 50,000,000,000 | 50,000,000,000 |  |
| step1 | T2_two_good | PASS | 50,000,000,000 | 50,000,000,000 |  |
| step2 | T2_failed_mark | PASS | 50,000,000,000 | 50,000,000,000 |  |
| step2 | T2_gas_hog_mark | PASS | 50,000,000,000 | 50,000,000,000 |  |
| step2 | T2_exit | PASS | 1 | 1 |  |
| step2 | T2_paid | PASS | 10,000,000,000 | 10,000,000,000 |  |
| step2 | T2_age_not_renewed | PASS | 1,796,500,207 | 1,796,500,207 |  |
| step2 | T2_gas_age | PASS | 1,796,500,207 | 1,796,500,207 |  |
| step2 | T2_deposit_refused | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step3 | T2_before_72h | PASS | 259,199 | 259,199 |  |
| step3 | T2_before_cut | PASS | 50,000,000,000 | 50,000,000,000 |  |
| step3 | T2_stale_answers | PASS | 50,000,000,000 | 50,000,000,000 |  |
| step3 | T2_stale_refused | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step4 | T2_at_72h | PASS | 259,200 | 259,200 |  |
| step4 | T2_cut | PASS | 40,000,000,000 | 40,000,000,000 |  |
| step4 | T2_second_cut | PASS | 40,000,000,000 | 40,000,000,000 |  |
| step4 | T2_book_cut | PASS | 90,000,000,000 | 90,000,000,000 |  |
| step5 | T2_refresh | PASS | 1 | 1 |  |
| step5 | T2_recovered_one | PASS | 49,000,000,000 | 49,000,000,000 |  |
| step5 | T2_recovered_two | PASS | 48,000,000,000 | 48,000,000,000 |  |
| step5 | T2_new_time | PASS | 1,796,759,408 | 1,796,759,408 |  |

After the request the test's address held 0 bytes of code on the chain.

## T2b (T2b_FailedPayout): PASS

A failed mark does not renew the cache age on a payout drawn from that holding.

Fixtures (synthetic):
- before step1: 3,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create MainMarkBuilder | ok | 1,882,165 |  |
| create T2b_FailedPayout | ok | 3,328,986 |  |
| step1 | ok | 16,019,938 | 1 |
| step2 | ok | 633,445 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T2b_enter | PASS | 1 | 1 |  |
| step1 | T2b_cache | PASS | 1 | 1 |  |
| step1 | T2b_idle_empty | PASS | 0 | 0 |  |
| step2 | T2b_read_fails | PASS | 1 | 1 |  |
| step2 | T2b_fallback | PASS | 1,999,999,999 | 1,999,999,999 |  |
| step2 | T2b_failed_mark_payout | PASS | 1 | 1 |  |
| step2 | T2b_paid | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T2b_holding_sold | PASS | 1 | 1 |  |
| step2 | T2b_cache_debited | PASS | 1,899,999,999 | 1,899,999,999 |  |
| step2 | T2b_paid_age_unchanged | PASS | 1,796,500,207 | 1,796,500,207 |  |
| step2 | T2b_elapsed_age | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T2c (T2c_NoLag): PASS

A failed zero-valued read alone shuts deposits with zero book lag.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T2c_NoLag | ok | 2,992,660 |  |
| step1 | ok | 9,420,795 | 1 |
| step2 | ok | 153,156 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T2c_open_control | PASS | 1 | 1 |  |
| step1 | T2c_zero_holding | PASS | 0 | 0 |  |
| step2 | T2c_only_read_fails | PASS | 1 | 1 |  |
| step2 | T2c_no_lag | PASS | 1,000,000,000 | 1,000,000,000 |  |
| step2 | T2c_fail_only_refusal | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |

After the request the test's address held 0 bytes of code on the chain.

## T3 (T3_Force): PASS

Accrued forced exit charges 1% on the forced proceeds and enforces the whole-sale floor. The mark is refreshed in an earlier step.

Fixtures (synthetic):
- before step1: 11,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3_Force | ok | 4,632,268 |  |
| step1 | ok | 9,654,895 | 1 |
| step2 | ok | 209,636 | 1 |
| step3 | ok | 579,833 | 1 |
| step4 | ok | 104,777 | 86400 |
| step5 | ok | 345,465 | 1 |
| step6 | ok | 122,384 | 86400 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3_deposit_a | PASS | 1 | 1 |  |
| step1 | T3_deposit_b | PASS | 1 | 1 |  |
| step1 | T3_idle | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T3_accrual_required | PASS | 1,964,658,850 | 1,964,658,850 | expected error selector |
| step2 | T3_ordinary_first | PASS | 2,525,787,988 | 2,525,787,988 | expected error selector |
| step2 | T3_ordinary_exit | PASS | 1 | 1 |  |
| step2 | T3_ordinary_paid | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T3_no_penalty | PASS | 100,000,000,000,000,000,000 | 100,000,000,000,000,000,000 |  |
| step3 | T3_no_allowance | PASS | 36 | 36 | expected arithmetic error 0x11 |
| step3 | T3_changed_mark | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step3 | T3_over_floor | PASS | 3,002,011,602 | 3,002,011,602 | expected error selector |
| step3 | T3_cost_020 | PASS | 1 | 1 |  |
| step3 | T3_paid_020 | PASS | 998,000,001 | 998,000,001 |  |
| step3 | T3_charge_020 | PASS | 1 | 1 |  |
| step3 | T3_remain_020 | PASS | 1,000,000,002 | 1,000,000,002 |  |
| step3 | T3_econ_020 | PASS | 8,899,999,998 | 8,899,999,998 |  |
| step3 | T3_other_shares_020 | PASS | 4,000,000,000,000,000,000,000 | 4,000,000,000,000,000,000,000 |  |
| step3 | T3_credit_020 | PASS | 4,003,589,735 | 3,999,101,325 | claim with charge exceeds counterfactual without charge |
| step5 | T3_retained_020 | PASS | 4,003,589,735 | 4,003,589,735 | remaining claim after recognition; greater than same sale without charge |
| step5 | T3_cost_100 | PASS | 1 | 1 |  |
| step5 | T3_paid_100 | PASS | 99,000,000 | 99,000,000 |  |
| step5 | T3_charge_100 | PASS | 1 | 1 |  |
| step5 | T3_remain_100 | PASS | 100,000,000 | 100,000,000 |  |
| step5 | T3_econ_100 | PASS | 8,799,999,998 | 8,799,999,998 |  |
| step5 | T3_other_shares_100 | PASS | 4,000,000,000,000,000,000,000 | 4,000,000,000,000,000,000,000 |  |
| step5 | T3_credit_100 | PASS | 4,003,585,185 | 4,003,134,833 | claim with charge exceeds counterfactual without charge |
| step6 | T3_retained_100 | PASS | 4,003,585,185 | 4,003,585,185 | remaining claim after recognition; greater than same sale without charge |

Values for the record: T3_penalty_020 (step3) = 9,980,001; T3_loss_020 (step3) = 2,000,001; T3_without_charge_020 (step5) = 3,999,101,325; T3_penalty_100 (step5) = 990,000; T3_loss_100 (step5) = 1,000,000; T3_without_charge_100 (step6) = 4,003,134,833

After the request the test's address held 0 bytes of code on the chain.

## T3b (T3b_Liquid): PASS

Ordinary cash is used first; with both cash routes dry a force may sell one holding while another remains.

Fixtures (synthetic):
- before step1: 5,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3b_Liquid | ok | 3,788,262 |  |
| step1 | ok | 17,974,626 | 1 |
| step2 | ok | 1,513,772 | 1 |
| step3 | ok | 929,608 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3b_a | PASS | 1 | 1 |  |
| step1 | T3b_b | PASS | 1 | 1 |  |
| step1 | T3b_idle_before | PASS | 2,000,000,000 | 2,000,000,000 |  |
| step1 | T3b_idle_empty | PASS | 0 | 0 |  |
| step1 | T3b_main_cash | PASS | 1 | 1 |  |
| step2 | T3b_force_refused | PASS | 2,525,787,988 | 2,525,787,988 | expected error selector |
| step2 | T3b_ordinary_main_exit | PASS | 1 | 1 |  |
| step2 | T3b_no_charge | PASS | 100,000,000 | 100,000,000 |  |
| step3 | T3b_dry_main | PASS | 0 | 0 |  |
| step3 | T3b_dry_idle | PASS | 0 | 0 |  |
| step3 | T3b_other_holding | PASS | 1 | 1 |  |
| step3 | T3b_dry_force | PASS | 0 | 0 | force with other holding and no ordinary cash |
| step3 | T3b_dry_paid | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3b_dry_sold | PASS | 99,000,000 | 99,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T4 (T4_Rate): PASS

Independent USD 100,000 books measure the zero wait and the 0.1% gift boundary under the 200% annual cap.

Fixtures (synthetic):
- before step1: 202,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create T4_Rate | ok | 3,064,636 |  |
| step1 | ok | 7,648,426 | 1 |
| step2 | ok | 196,350 | 1 |
| step3 | ok | 6,509,726 | 1 |
| step4 | ok | 98,775 | 14191 |
| step5 | ok | 160,218 | 2 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T4_seeded | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step1 | T4_rate | PASS | 63,419,583,967 | 63,419,583,967 |  |
| step2 | T4_001_no_wait | PASS | 0 | 0 |  |
| step2 | T4_001_cap | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step2 | T4_001_open | PASS | 1 | 1 |  |
| step3 | T4_01_exact_wait | PASS | 14,192 | 14,192 |  |
| step3 | T4_01_shut | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step4 | T4_01_before | PASS | 14,191 | 14,191 |  |
| step4 | T4_01_cap_before | PASS | 100,089,998,731 | 100,089,998,731 |  |
| step4 | T4_01_still_shut | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step5 | T4_01_after | PASS | 14,193 | 14,193 |  |
| step5 | T4_01_cap_after | PASS | 100,090,011,415 | 100,090,011,415 |  |
| step5 | T4_01_open | PASS | 1 | 1 |  |

Values for the record: T4_001_wait_s (step2) = 0; T4_01_wait_s (step3) = 14,192; T4_01_last_shut_s (step4) = 14,191; T4_01_first_open_s (step5) = 14,193

After the request the test's address held 0 bytes of code on the chain.

## T4b (T4b_Yield): PASS

A 4% annual yield is recognised under the 200% cap; a 3% cap creates lag; losses enter in full.

Fixtures (synthetic):
- before step1: 201,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T4b_Yield | ok | 3,247,468 |  |
| step1 | ok | 17,994,870 | 1 |
| step2 | ok | 431,094 | 1209600 |
| step3 | ok | 117,192 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T4b_high_cap | PASS | 63,419,583,967 | 63,419,583,967 |  |
| step1 | T4b_low_cap | PASS | 951,293,759 | 951,293,759 |  |
| step2 | T4b_high_recognised | PASS | 100,153,424,657 | 100,153,424,657 |  |
| step2 | T4b_low_lag | PASS | 1 | 1 |  |
| step2 | T4b_high_open | PASS | 1 | 1 |  |
| step2 | T4b_low_closed | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step3 | T4b_loss_in_full | PASS | 50,001,000,000 | 50,001,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T4c (T4c_OnePercent): PASS

An independent book measures the 1% gift boundary and the one-sum reward; exits remain open.

Fixtures (synthetic):
- before step1: 105,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create T4c_OnePercent | ok | 3,340,428 |  |
| step1 | ok | 7,645,760 | 1 |
| step2 | ok | 172,156 | 1 |
| step3 | ok | 98,770 | 156103 |
| step4 | ok | 160,290 | 2 |
| step5 | ok | 191,732 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T4c_seeded | PASS | 1 | 1 |  |
| step1 | T4c_book | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step2 | T4_1_exact_wait | PASS | 156,104 | 156,104 |  |
| step2 | T4_1_shut | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step2 | T4_rate_role | PASS | 2,192,845,056 | 2,192,845,056 | expected error selector |
| step3 | T4_1_before | PASS | 156,103 | 156,103 |  |
| step3 | T4_1_cap_before | PASS | 100,989,998,731 | 100,989,998,731 |  |
| step3 | T4_1_still_shut | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step4 | T4_1_after | PASS | 156,105 | 156,105 |  |
| step4 | T4_1_cap_after | PASS | 100,990,011,415 | 100,990,011,415 |  |
| step4 | T4_1_open | PASS | 1 | 1 |  |
| step5 | T4_reward_cap | PASS | 100,991,017,819 | 100,991,017,819 |  |
| step5 | T4_reward_shut | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step5 | T4_exit_during_lag | PASS | 1 | 1 |  |
| step5 | T4_paid_during_lag | PASS | 100,000,000 | 100,000,000 |  |

Values for the record: T4_1_wait_s (step2) = 156,104; T4_1_last_shut_s (step3) = 156,103; T4_1_first_open_s (step4) = 156,105; T4_reward_wait_s (step5) = 157,678

After the request the test's address held 0 bytes of code on the chain.

## T5 (T5_Seed): PASS

Setup, first shares and seed custody are locked; later deposits retain bounded rounding.

Fixtures (synthetic):
- before step1: 3,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T5_Seed | ok | 3,873,996 |  |
| step1 | ok | 15,173,291 | 1 |
| step2 | ok | 389,819 | 1 |
| step3 | ok | 316,353 | 15811200 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T5_before_ready | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |
| step1 | T5_force_charge | PASS | 10,000,000,000,000,000 | 10,000,000,000,000,000 |  |
| step1 | T5_recorder_ready | PASS | 1 | 1 |  |
| step1 | T5_seed | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |
| step1 | T5_roles | PASS | 1 | 1 |  |
| step1 | T5_zero_perf | PASS | 0 | 0 |  |
| step1 | T5_zero_management | PASS | 0 | 0 |  |
| step1 | T5_gates | PASS | 1 | 1 |  |
| step1 | T5_role_locked | PASS | 1 | 1 |  |
| step2 | T5_atom | PASS | 1 | 1 | rounding at most one USDG atom |
| step2 | T5_small | PASS | 10,000,000 | 10,000,000 | rounding at most one USDG atom |
| step2 | T5_seed_redeem | PASS | 2,271,688,401 | 2,271,688,401 | expected error selector |
| step2 | T5_seed_transfer | PASS | 2,271,688,401 | 2,271,688,401 | expected error selector |
| step2 | T5_lock_no_exec | PASS | 254,696,300 | 254,696,300 | expected error selector |
| step2 | T5_no_role_change | PASS | 2,192,845,056 | 2,192,845,056 | expected error selector |
| step2 | T5_no_role_submit | PASS | 2,192,845,056 | 2,192,845,056 | expected error selector |
| step3 | T5_donation_atom | PASS | 0 | 1 | rounding at most one USDG atom |
| step3 | T5_donation_small | PASS | 9,999,999 | 10,000,000 | rounding at most one USDG atom |
| step3 | T5_seed_unchanged | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T5b (T5b_Unseeded): PASS

Without the seed the smallest first deposit is vulnerable to a long donation recognition lag.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create T5b_Unseeded | ok | 2,621,727 |  |
| step1 | ok | 7,616,834 | 1 |
| step2 | ok | 110,403 | 15811200 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T5b_atom | PASS | 1 | 1 |  |
| step2 | T5b_unseeded_lag | PASS | 1,364,950,233 | 1,364,950,233 | expected error selector |

Values for the record: T5b_unseeded_book (step2) = 2; T5b_unseeded_cash (step2) = 1,000,000,001

After the request the test's address held 0 bytes of code on the chain.

## T6 (T6_Signal): PASS

A second low after 5 minutes with no intervening high confirms; a high resets; 299 seconds does not confirm.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6_Signal | ok | 3,191,687 |  |
| step1 | ok | 15,730,842 | 1 |
| step2 | ok | 737,550 | 1 |
| step3 | ok | 721,907 | 299 |
| step4 | ok | 66,297 | 1 |
| step5 | ok | 737,506 | 1 |
| step6 | ok | 1,927,346 | 300 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6_holding | PASS | 1 | 1 |  |
| step1 | T6_median | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step2 | T6_one_low | PASS | 1 | 1 |  |
| step3 | T6_below_no_reset | PASS | 1,796,500,224 | 1,796,500,224 |  |
| step3 | T6_299s_no_exit | PASS | 1 | 1 |  |
| step4 | T6_honest_reset | PASS | 0 | 0 |  |
| step5 | T6_after_reset_no_exit | PASS | 1 | 1 |  |
| step6 | T6_confirmed | PASS | 1 | 1 |  |
| step6 | T6_no_role | PASS | 1 | 1 |  |
| step6 | T6_anyone_protect | PASS | 1 | 1 |  |
| step6 | T6_all_out | PASS | 1 | 1 |  |
| step6 | T6_idle | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6b (T6b_Timer): PASS

A low left uncleared for 60 minutes confirms the exit.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6b_Timer | ok | 2,877,449 |  |
| step1 | ok | 15,727,322 | 1 |
| step2 | ok | 604,323 | 1 |
| step3 | ok | 699,604 | 3599 |
| step4 | ok | 1,281,963 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6b_initial | PASS | 1 | 1 |  |
| step2 | T6b_not_yet | PASS | 1 | 1 |  |
| step3 | T6b_3599 | PASS | 1 | 1 |  |
| step4 | T6b_3600 | PASS | 1 | 1 |  |
| step4 | T6b_all_out | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6c (T6c_Gap): PASS

A three-hour gap after a reading below the median confirms and stale data blocks adding.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6c_Gap | ok | 3,068,103 |  |
| step1 | ok | 15,705,243 | 1 |
| step2 | ok | 64,897 | 1 |
| step3 | ok | 704,131 | 10800 |
| step4 | ok | 678,739 | 1 |
| step5 | ok | 582,353 | 10799 |
| step6 | ok | 1,286,359 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6c_initial | PASS | 1 | 1 |  |
| step3 | T6c_above_gap_no_exit | PASS | 1 | 1 |  |
| step3 | T6c_above_gap_held | PASS | 1 | 1 |  |
| step4 | T6c_under_median | PASS | 1 | 1 |  |
| step5 | T6c_before_gap | PASS | 1 | 1 |  |
| step5 | T6c_no_new | PASS | 1 | 1 |  |
| step5 | T6c_stale_add_refused | PASS | 3,694,906,102 | 3,694,906,102 | expected error selector |
| step6 | T6c_gap_confirmed | PASS | 1 | 1 |  |
| step6 | T6c_all_out | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6dA (T6dA_Recovery): PASS

23 hourly readings do not reopen; a missing hour and a low reset the count.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create MainOnlyBuilder | ok | 1,802,002 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6dA_Recovery | ok | 3,060,006 |  |
| step1 | ok | 15,729,841 | 1 |
| step2 | ok | 1,294,897 | 300 |
| step3 | ok | 718,708 | 3600 |
| step4 | ok | 731,231 | 3600 |
| step5 | ok | 731,051 | 3600 |
| step6 | ok | 729,933 | 3600 |
| step7 | ok | 729,863 | 3600 |
| step8 | ok | 729,749 | 3600 |
| step9 | ok | 729,677 | 3600 |
| step10 | ok | 730,540 | 3600 |
| step11 | ok | 727,862 | 3600 |
| step12 | ok | 730,398 | 3600 |
| step13 | ok | 730,305 | 3600 |
| step14 | ok | 726,956 | 3600 |
| step15 | ok | 726,818 | 3600 |
| step16 | ok | 730,005 | 3600 |
| step17 | ok | 729,890 | 3600 |
| step18 | ok | 750,372 | 3600 |
| step19 | ok | 749,820 | 3600 |
| step20 | ok | 749,177 | 3600 |
| step21 | ok | 748,624 | 3600 |
| step22 | ok | 748,048 | 3600 |
| step23 | ok | 747,407 | 3600 |
| step24 | ok | 746,784 | 3600 |
| step25 | ok | 753,131 | 3600 |
| step26 | ok | 656,181 | 7200 |
| step27 | ok | 653,453 | 3600 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6d_initial | PASS | 1 | 1 |  |
| step2 | T6d_out | PASS | 1 | 1 |  |
| step2 | T6d_bar | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step25 | T6d_23 | PASS | 23 | 23 |  |
| step25 | T6d_not_back | PASS | 1 | 1 |  |
| step26 | T6d_gap_restart | PASS | 1 | 1 |  |
| step26 | T6d_gap_out | PASS | 1 | 1 |  |
| step27 | T6d_reset | PASS | 0 | 0 |  |
| step27 | T6d_bar_fixed | PASS | 100,000,000,000 | 100,000,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6dB (T6dB_Recovery): PASS

24 consecutive hourly readings reopen and admit the return.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create MainOnlyBuilder | ok | 1,802,002 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6dB_Recovery | ok | 3,099,638 |  |
| step1 | ok | 15,729,942 | 1 |
| step2 | ok | 1,294,910 | 300 |
| step3 | ok | 718,686 | 3600 |
| step4 | ok | 731,209 | 3600 |
| step5 | ok | 731,118 | 3600 |
| step6 | ok | 729,911 | 3600 |
| step7 | ok | 729,841 | 3600 |
| step8 | ok | 729,727 | 3600 |
| step9 | ok | 729,655 | 3600 |
| step10 | ok | 730,607 | 3600 |
| step11 | ok | 727,840 | 3600 |
| step12 | ok | 730,376 | 3600 |
| step13 | ok | 730,283 | 3600 |
| step14 | ok | 726,934 | 3600 |
| step15 | ok | 726,796 | 3600 |
| step16 | ok | 729,983 | 3600 |
| step17 | ok | 729,890 | 3600 |
| step18 | ok | 750,350 | 3600 |
| step19 | ok | 749,820 | 3600 |
| step20 | ok | 749,243 | 3600 |
| step21 | ok | 748,602 | 3600 |
| step22 | ok | 748,026 | 3600 |
| step23 | ok | 747,473 | 3600 |
| step24 | ok | 746,851 | 3600 |
| step25 | ok | 753,166 | 3600 |
| step26 | ok | 2,085,168 | 3600 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6d_initial | PASS | 1 | 1 |  |
| step2 | T6d_out | PASS | 1 | 1 |  |
| step2 | T6d_bar | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step25 | T6d_again_23 | PASS | 23 | 23 |  |
| step25 | T6d_still_out | PASS | 1 | 1 |  |
| step26 | T6d_back_24 | PASS | 1 | 1 |  |
| step26 | T6d_admit | PASS | 1 | 1 |  |
| step26 | T6d_money_back | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6e (T6e_Bar): PASS

Seven days and 48 hours are exact boundaries; reference median is fixed when two founders give notice.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6e_Bar | ok | 1,520,493 |  |
| step1 | ok | 6,884,166 | 1 |
| step2 | ok | 142,554 | 300 |
| step3 | ok | 44,178 | 604799 |
| step4 | ok | 1,498,107 | 1 |
| step5 | ok | 1,332,274 | 172799 |
| step6 | ok | 52,460 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step2 | T6e_out | PASS | 1 | 1 |  |
| step2 | T6e_before_7d | PASS | 140,371,493 | 140,371,493 | expected error selector |
| step3 | T6e_7d_elapsed | PASS | 604,799 | 604,799 |  |
| step3 | T6e_7d_minus_one | PASS | 140,371,493 | 140,371,493 | expected error selector |
| step4 | T6e_7d_exact | PASS | 604,800 | 604,800 |  |
| step4 | T6e_not_lowered | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step4 | T6e_not_founder | PASS | 2,085,540,725 | 2,085,540,725 | expected error selector |
| step4 | T6e_proposed | PASS | 1 | 1 |  |
| step4 | T6e_two_founders | PASS | 2,085,540,725 | 2,085,540,725 | expected error selector |
| step4 | T6e_not_approved | PASS | 2,399,296,594 | 2,399,296,594 | expected error selector |
| step4 | T6e_approved | PASS | 1 | 1 |  |
| step4 | T6e_notice_reference | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step5 | T6e_median_changed | PASS | 60,000,000,000 | 60,000,000,000 |  |
| step5 | T6e_early_notice | PASS | 140,371,493 | 140,371,493 | expected error selector |
| step5 | T6e_old_bar | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step6 | T6e_new_bar | PASS | 30,000,000,000 | 30,000,000,000 |  |
| step6 | T6e_reference_fixed | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step6 | T6e_not_immediate_entry | PASS | 1 | 1 |  |

Values for the record: T6e_reference_median (step4) = 100,000,000,000

After the request the test's address held 0 bytes of code on the chain.

## T6f (T6f_Sparse): PASS

160 present readings update the median, 159 preserve it and prevent adding.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6f_Sparse | ok | 1,002,801 |  |
| step1 | ok | 12,771,295 | 1 |
| step2 | ok | 792,295 | 32400 |
| step3 | ok | 526,803 | 3600 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6f_initial_160 | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step1 | T6f_initial_159 | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step2 | T6f_160_count | PASS | 160 | 160 |  |
| step2 | T6f_160_median | PASS | 60,000,000,000 | 60,000,000,000 |  |
| step2 | T6f_160_time | PASS | 1,796,532,694 | 1,796,532,694 |  |
| step2 | T6f_160_add | PASS | 1 | 1 |  |
| step3 | T6f_159_count | PASS | 159 | 159 |  |
| step3 | T6f_159_median | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step3 | T6f_159_time | PASS | 1,796,500,294 | 1,796,500,294 |  |
| step3 | T6f_159_no_add | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6g (T6g_FrozenBar): PASS

A lower rolling median does not reduce the frozen bar or allow funds back in.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create MainOnlyBuilder | ok | 1,802,002 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6g_FrozenBar | ok | 3,137,777 |  |
| step1 | ok | 15,722,267 | 1 |
| step2 | ok | 1,294,911 | 300 |
| step3 | ok | 1,286,269 | 3600 |
| step4 | ok | 728,125 | 3600 |
| step5 | ok | 728,034 | 3600 |
| step6 | ok | 726,827 | 3600 |
| step7 | ok | 726,757 | 3600 |
| step8 | ok | 726,643 | 3600 |
| step9 | ok | 726,571 | 3600 |
| step10 | ok | 727,523 | 3600 |
| step11 | ok | 724,756 | 3600 |
| step12 | ok | 727,292 | 3600 |
| step13 | ok | 727,199 | 3600 |
| step14 | ok | 723,850 | 3600 |
| step15 | ok | 723,712 | 3600 |
| step16 | ok | 726,899 | 3600 |
| step17 | ok | 726,806 | 3600 |
| step18 | ok | 747,266 | 3600 |
| step19 | ok | 746,736 | 3600 |
| step20 | ok | 746,159 | 3600 |
| step21 | ok | 745,518 | 3600 |
| step22 | ok | 744,942 | 3600 |
| step23 | ok | 744,389 | 3600 |
| step24 | ok | 743,767 | 3600 |
| step25 | ok | 743,105 | 3600 |
| step26 | ok | 1,143,700 | 3600 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step2 | T6g_exit | PASS | 1 | 1 |  |
| step2 | T6g_initial_bar | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step3 | T6g_fallen_median | PASS | 60,000,000,000 | 60,000,000,000 |  |
| step3 | T6g_frozen_bar | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step26 | T6g_final_bar | PASS | 100,000,000,000 | 100,000,000,000 |  |
| step26 | T6g_recovery_zero | PASS | 0 | 0 |  |
| step26 | T6g_stays_out | PASS | 1 | 1 |  |
| step26 | T6g_no_money_back | PASS | 3,694,906,102 | 3,694,906,102 | expected error selector |

After the request the test's address held 0 bytes of code on the chain.

## T1c (T1c_Claim): PASS

The main vault cash cap uses the claim and balance, including atom boundaries.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create T1c_Claim | ok | 713,790 |  |
| step1 | ok | 453,201 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T1c_claim_binds | PASS | 1,000,000,000 | 1,000,000,000 |  |
| step1 | T1c_claim_minus_atom | PASS | 999,999,999 | 999,999,999 |  |
| step1 | T1c_claim_plus_atom | PASS | 1,000,000,000 | 1,000,000,000 |  |
| step1 | T1c_balance_binds | PASS | 500,000,000 | 500,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3c (T3c_Router): PASS

A lender can force only his approved shares and only with an earlier mark; refused paths leave funds untouched.

Fixtures (synthetic):
- before step1: 4,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3c_Router | ok | 5,057,986 |  |
| step1 | ok | 10,114,555 | 1 |
| step2 | ok | 121,209 | 1 |
| step3 | ok | 68,589 | 1 |
| step4 | ok | 105,415 | 1 |
| step5 | ok | 222,193 | 1 |
| step6 | ok | 248,282 | 1 |
| step7 | ok | 62,074 | 1 |
| step8 | ok | 325,156 | 1 |
| step9 | ok | 235,646 | 1 |
| step10 | ok | 62,021 | 1 |
| step11 | ok | 282,143 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3c_a | PASS | 1 | 1 |  |
| step1 | T3c_b | PASS | 1 | 1 |  |
| step1 | T3c_idle | PASS | 0 | 0 |  |
| step2 | T3c_no_fix | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step2 | T3c_fix_after_accrue | PASS | 1,964,658,850 | 1,964,658,850 | expected error selector |
| step3 | T3c_fixed | PASS | 1 | 1 |  |
| step3 | T3c_second_fix | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step4 | T3c_not_carried | PASS | 1 | 1 |  |
| step4 | T3c_separate_tx | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step5 | T3c_probe_approved | PASS | 1 | 1 |  |
| step5 | T3c_before_fix_changed | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step5 | T3c_change_no_burn | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |
| step5 | T3c_change_no_pay | PASS | 0 | 0 |  |
| step5 | T3c_refresh_in_tx | PASS | 1 | 1 |  |
| step5 | T3c_same_tx_refresh | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step5 | T3c_probe_revoked | PASS | 1 | 1 |  |
| step5 | T3c_refresh_restored | PASS | 1 | 1 |  |
| step6 | T3c_no_approval | PASS | 36 | 36 | expected arithmetic error 0x11 |
| step6 | T3c_no_approval_shares | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |
| step6 | T3c_no_approval_cash | PASS | 0 | 0 |  |
| step7 | T3c_approval | PASS | 1 | 1 |  |
| step8 | T3c_one_call | PASS | 1 | 1 |  |
| step8 | T3c_paid | PASS | 99,000,000 | 99,000,000 |  |
| step8 | T3c_charge | PASS | 1 | 1 |  |
| step8 | T3c_other_shares | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |
| step8 | T3c_slots_cleared | PASS | 1 | 1 |  |
| step9 | T3c_other_approval_unusable | PASS | 36 | 36 | expected arithmetic error 0x11 |
| step9 | T3c_a_unchanged | PASS | 900,010,000,000,000,000,000 | 900,010,000,000,000,000,000 |  |
| step9 | T3c_b_unchanged | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |
| step10 | T3c_b_approval | PASS | 1 | 1 |  |
| step11 | T3c_b_one_call | PASS | 1 | 1 |  |
| step11 | T3c_b_paid | PASS | 99,000,000 | 99,000,000 |  |
| step11 | T3c_a_not_spent | PASS | 900,010,000,000,000,000,000 | 900,010,000,000,000,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3d (T3d_FailedF): PASS

Failed F is not missing cash; actual ordinary payout succeeds and force is refused.

Fixtures (synthetic):
- before step1: 5,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3d_FailedF | ok | 3,702,639 |  |
| step1 | ok | 17,974,248 | 1 |
| step2 | ok | 1,425,247 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3d_a | PASS | 1 | 1 |  |
| step1 | T3d_b | PASS | 1 | 1 |  |
| step1 | T3d_idle_before | PASS | 2,000,000,000 | 2,000,000,000 |  |
| step1 | T3d_idle_empty | PASS | 0 | 0 |  |
| step1 | T3d_main_cash | PASS | 1 | 1 |  |
| step2 | T3d_F_failed | PASS | 1 | 1 |  |
| step2 | T3d_no_add | PASS | 1 | 1 |  |
| step2 | T3d_force_refused | PASS | 2,525,787,988 | 2,525,787,988 | expected error selector |
| step2 | T3d_no_force_pay | PASS | 0 | 0 |  |
| step2 | T3d_no_force_burn | PASS | 2,000,000,000,000,000,000,000 | 2,000,000,000,000,000,000,000 |  |
| step2 | T3d_no_force_sale | PASS | 2,000,000,000 | 2,000,000,000 |  |
| step2 | T3d_actual_main_paid | PASS | 1 | 1 |  |
| step2 | T3d_cash | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T3d_no_charge | PASS | 99,999,999,950,000,000,038 | 99,999,999,950,000,000,038 |  |
| step2 | T3d_holding_unchanged | PASS | 2,000,000,000 | 2,000,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6h (T6h_Boundary): PASS

Freshness and two-thirds recovery are strict at the exact boundary.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6h_Boundary | ok | 923,767 |  |
| step1 | ok | 6,863,735 | 1 |
| step2 | ok | 37,968 | 3599 |
| step3 | ok | 698,011 | 1 |
| step4 | ok | 135,033 | 300 |
| step5 | ok | 774,331 | 3600 |
| step6 | ok | 738,528 | 3600 |
| step7 | ok | 735,827 | 3600 |
| step8 | ok | 755,941 | 3600 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6h_initial_add | PASS | 1 | 1 |  |
| step2 | T6h_fresh_3599 | PASS | 1 | 1 |  |
| step3 | T6h_stale_3600 | PASS | 1 | 1 |  |
| step4 | T6h_out | PASS | 1 | 1 |  |
| step4 | T6h_bar | PASS | 90,000,000,000 | 90,000,000,000 |  |
| step5 | T6h_one_above | PASS | 1 | 1 |  |
| step6 | T6h_exact_two_thirds | PASS | 0 | 0 |  |
| step6 | T6h_exact_still_out | PASS | 1 | 1 |  |
| step7 | T6h_one_below | PASS | 0 | 0 |  |
| step8 | T6h_above_restarts | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T1d (T1d_CashClaim): PASS

The actual MainCash.read path caps market cash by the main vault claim and includes idle once.

Fixtures (synthetic):
- before step2: U: test-only claim read; no live position change.
- before step2: U: test-only supply 6000 USDG and borrow 1000 USDG.
- before step2: U: main idle USD 1.
- before step2: U: lending contract USDG balance USD 9000.
- before step3: U: test-only claim read; no live position change.
- before step3: U: test-only supply 6000 USDG and borrow 1000 USDG.
- before step3: U: main idle USD 1.
- before step3: U: lending contract USDG balance USD 9000.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create T1d_CashClaim | ok | 350,200 |  |
| step1 | ok | 443,547 | 1 |
| step2 | ok | 80,341 | 1 |
| step3 | ok | 72,283 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step2 | T1d_idle_fixture | PASS | 1,000,000 | 1,000,000 |  |
| step2 | T1d_market_balance_fixture | PASS | 9,000,000,000 | 9,000,000,000 |  |
| step2 | T1d_read_claim_binds | PASS | 1,001,000,000 | 1,001,000,000 |  |
| step3 | T1d_read_market_binds | PASS | 5,001,000,000 | 5,001,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3e (T3e_Refresh): PASS

A same-second refresh cannot void an unchanged earlier mark; a changed mark still refuses the force.

Fixtures (synthetic):
- before step1: 4,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3e_Refresh | ok | 4,138,492 |  |
| step1 | ok | 10,139,722 | 1 |
| step2 | ok | 374,764 | 1 |
| step3 | ok | 361,081 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3e_deposit_a | PASS | 1 | 1 |  |
| step1 | T3e_deposit_b | PASS | 1 | 1 |  |
| step1 | T3e_approved | PASS | 1 | 1 |  |
| step2 | T3e_stranger_refresh | PASS | 1 | 1 |  |
| step2 | T3e_stranger_repeat | PASS | 1 | 1 |  |
| step2 | T3e_old_date | PASS | 1,796,500,300 | 1,796,500,300 |  |
| step2 | T3e_old_value | PASS | 3,000,000,000 | 3,000,000,000 |  |
| step2 | T3e_same_second_pays | PASS | 1 | 1 |  |
| step2 | T3e_paid | PASS | 99,000,000 | 99,000,000 |  |
| step2 | T3e_sold | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3e_changed_refresh | PASS | 1 | 1 |  |
| step3 | T3e_changed_repeat | PASS | 1 | 1 |  |
| step3 | T3e_prior_not_overwritten | PASS | 1,796,500,301 | 1,796,500,301 |  |
| step3 | T3e_prior_net | PASS | 2,901,000,000 | 2,901,000,000 |  |
| step3 | T3e_changed_refused | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step3 | T3e_no_burn | PASS | 900,010,000,000,000,000,000 | 900,010,000,000,000,000,000 |  |
| step3 | T3e_no_pay | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3e_no_sale | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3e_restored_refresh | PASS | 1 | 1 |  |
| step3 | T3e_restored_pays | PASS | 1 | 1 |  |
| step3 | T3e_restored_paid | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3e_restored_sold | PASS | 99,000,000 | 99,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3f (T3f_IdleAtom): PASS

The router pays one idle atom first and charges only the remaining forced amount.

Fixtures (synthetic):
- before step1: 3,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3f_IdleAtom | ok | 3,823,550 |  |
| step1 | ok | 10,045,393 | 1 |
| step2 | ok | 222,252 | 1 |
| step3 | ok | 348,508 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3f_deposit | PASS | 1 | 1 |  |
| step1 | T3f_approved | PASS | 1 | 1 |  |
| step1 | T3f_initial_idle | PASS | 0 | 0 |  |
| step2 | T3f_atom_deposit | PASS | 1 | 1 |  |
| step2 | T3f_idle_atom | PASS | 1 | 1 |  |
| step3 | T3f_before_accrual | PASS | 0 | 0 |  |
| step3 | T3f_atom_cannot_block | PASS | 1 | 1 |  |
| step3 | T3f_all_paid | PASS | 99,000,001 | 99,000,001 |  |
| step3 | T3f_force_only_rest | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3f_rest_charge | PASS | 99,990,001 | 99,990,001 |  |
| step3 | T3f_idle_consumed | PASS | 0 | 0 |  |
| step3 | T3f_stranger_unchanged | PASS | 1,000,000,000,000 | 1,000,000,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3g (T3g_MainDust): PASS

With F unreadable the router pays an ordinary-only exit and then main dust before a charged force.

Fixtures (synthetic):
- before step1: 6,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3g_MainDust | ok | 4,578,485 |  |
| step1 | ok | 18,447,850 | 1 |
| step2 | ok | 1,401,255 | 1 |
| step3 | ok | 1,231,825 | 1 |
| step4 | ok | 1,663,630 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3g_a | PASS | 1 | 1 |  |
| step1 | T3g_b | PASS | 1 | 1 |  |
| step1 | T3g_idle_empty | PASS | 0 | 0 |  |
| step1 | T3g_main_positive | PASS | 1 | 1 |  |
| step2 | T3g_b_approved | PASS | 1 | 1 |  |
| step2 | T3g_liquid_only | PASS | 1 | 1 |  |
| step2 | T3g_liquid_paid | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T3g_liquid_no_charge | PASS | 100,000,000 | 100,000,000 |  |
| step2 | T3g_liquid_no_sale | PASS | 0 | 0 |  |
| step3 | T3g_drain_precondition | PASS | 1 | 1 |  |
| step3 | T3g_drained_to_dust | PASS | 1 | 1 |  |
| step3 | T3g_dust_exists | PASS | 1 | 1 |  |
| step3 | T3g_a_approved | PASS | 1 | 1 |  |
| step3 | T3g_refresh | PASS | 1 | 1 |  |
| step4 | T3g_F_failed | PASS | 1 | 1 |  |
| step4 | T3g_dust_at_force | PASS | 1 | 1 |  |
| step4 | T3g_before_accrual | PASS | 0 | 0 |  |
| step4 | T3g_dust_cannot_block | PASS | 1 | 1 |  |
| step4 | T3g_full_paid | PASS | 99,000,101 | 99,000,101 |  |
| step4 | T3g_force_only_rest | PASS | 99,000,000 | 99,000,000 |  |
| step4 | T3g_rest_charge | PASS | 99,990,101 | 99,990,101 |  |
| step4 | T3g_dust_gone | PASS | 0 | 0 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3h (T3h_AgeAllowance): PASS

A refreshed source cannot renew an old adapter mark; exact shares approved are enough at 3599 seconds, not at 3600 seconds.

Fixtures (synthetic):
- before step1: 3,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3h_AgeAllowance | ok | 4,433,025 |  |
| step1 | ok | 10,015,975 | 1 |
| step2 | ok | 537,889 | 3599 |
| step3 | ok | 211,356 | 1 |
| step4 | ok | 259,178 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3h_deposit | PASS | 1 | 1 |  |
| step1 | T3h_idle | PASS | 0 | 0 |  |
| step2 | T3h_age_3599 | PASS | 3,599 | 3,599 |  |
| step2 | T3h_short_approved | PASS | 1 | 1 |  |
| step2 | T3h_short_refused | PASS | 36 | 36 | expected arithmetic error 0x11 |
| step2 | T3h_short_no_burn | PASS | 1,000,000,000,000,000,000,000 | 1,000,000,000,000,000,000,000 |  |
| step2 | T3h_short_no_pay | PASS | 0 | 0 |  |
| step2 | T3h_exact_approved | PASS | 1 | 1 |  |
| step2 | T3h_age_3599_pays | PASS | 1 | 1 |  |
| step2 | T3h_paid | PASS | 99,000,000 | 99,000,000 |  |
| step2 | T3h_exact_burn | PASS | 99,990,000,000,000,000,000 | 99,990,000,000,000,000,000 |  |
| step2 | T3h_allowance_zero | PASS | 0 | 0 |  |
| step3 | T3h_age_3600 | PASS | 3,600 | 3,600 |  |
| step3 | T3h_live_equal | PASS | 1 | 1 |  |
| step3 | T3h_stale_approved | PASS | 1 | 1 |  |
| step3 | T3h_age_3600_refused | PASS | 3,886,771,181 | 3,886,771,181 | expected error selector |
| step3 | T3h_stale_no_burn | PASS | 900,010,000,000,000,000,000 | 900,010,000,000,000,000,000 |  |
| step3 | T3h_stale_no_pay | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3h_stale_no_sale | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3h_refresh | PASS | 1 | 1 |  |
| step4 | T3h_fresh_again | PASS | 1 | 1 |  |
| step4 | T3h_fresh_paid | PASS | 99,000,000 | 99,000,000 |  |

After the request the test's address held 0 bytes of code on the chain.

## T3i (T3i_MixedCash): PASS

The router pays one idle atom and USD 50 of actual main cash before forcing USD 99.

Fixtures (synthetic):
- before step1: 5,000,000,000 units of USDG put on $test (funding)
- before step3: U: USD 50 main idle; isolated state override.
- before step3: U: lending contract cannot deliver any USDG; isolated state override.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create AdapterBuilder | ok | 3,466,451 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T3i_MixedCash | ok | 4,190,516 |  |
| step1 | ok | 18,440,518 | 1 |
| step2 | ok | 1,145,499 | 1 |
| step3 | ok | 2,334,290 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T3i_a | PASS | 1 | 1 |  |
| step1 | T3i_b | PASS | 1 | 1 |  |
| step1 | T3i_no_idle_initial | PASS | 0 | 0 |  |
| step2 | T3i_atom_deposit | PASS | 1 | 1 |  |
| step2 | T3i_idle_atom | PASS | 1 | 1 |  |
| step2 | T3i_approved | PASS | 1 | 1 |  |
| step2 | T3i_refresh | PASS | 1 | 1 |  |
| step3 | T3i_main_idle_fixture | PASS | 50,000,000 | 50,000,000 |  |
| step3 | T3i_market_dry_fixture | PASS | 0 | 0 |  |
| step3 | T3i_holding_above_cash | PASS | 1 | 1 |  |
| step3 | T3i_before_accrual | PASS | 0 | 0 |  |
| step3 | T3i_mixed_pays | PASS | 1 | 1 |  |
| step3 | T3i_full_paid | PASS | 149,000,001 | 149,000,001 |  |
| step3 | T3i_force_only_rest | PASS | 99,000,000 | 99,000,000 |  |
| step3 | T3i_rest_charge | PASS | 149,990,001 | 149,990,001 |  |
| step3 | T3i_idle_consumed | PASS | 0 | 0 |  |
| step3 | T3i_main_cash_consumed | PASS | 0 | 0 |  |
| step3 | T3i_dry_holding_remains | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6i (T6i_FailedSignal): PASS

A confirmed fall pays the whole main holding through the ordinary route even with an unreadable F.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create MainOnlyBuilder | ok | 1,802,002 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6i_FailedSignal | ok | 3,014,554 |  |
| step1 | ok | 15,705,243 | 1 |
| step2 | ok | 80,040 | 1 |
| step3 | ok | 1,357,529 | 10800 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6i_initial | PASS | 1 | 1 |  |
| step2 | T6i_not_out_yet | PASS | 1 | 1 |  |
| step3 | T6i_anyone_protect | PASS | 1 | 1 |  |
| step3 | T6i_out_by_gap | PASS | 1 | 1 |  |
| step3 | T6i_F_unread | PASS | 1 | 1 |  |
| step3 | T6i_all_paid | PASS | 1 | 1 |  |
| step3 | T6i_resolved | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.

## T6j (T6j_PartialSignal): PASS

After a confirmed fall actual partial cash is withdrawn, a dry retry leaves the exit unresolved, and returned cash completes it.

Fixtures (synthetic):
- before step1: 2,000,000,000 units of USDG put on $test (funding)
- before step3: U: main idle USD 400; synthetic capacity.
- before step3: U: lending contract balance zero.
- before step4: U: still dry.
- before step4: U: still dry.
- before step5: U: cash returned to main while F still fails.
- before step5: U: lending contract remains dry.

| Step | Result | Gas | Seconds after the step before |
|---|---|---|---|
| create MainOnlyBuilder | ok | 1,802,002 |  |
| create ReadingBuilder | ok | 1,689,577 |  |
| create T6j_PartialSignal | ok | 3,923,449 |  |
| step1 | ok | 15,705,301 | 1 |
| step2 | ok | 80,040 | 1 |
| step3 | ok | 1,780,283 | 10800 |
| step4 | ok | 2,237,152 | 1 |
| step5 | ok | 1,256,441 | 1 |

| Step | Check | Result | Got | Want | Note |
|---|---|---|---|---|---|
| step1 | T6j_initial | PASS | 1 | 1 |  |
| step2 | T6j_not_out_yet | PASS | 1 | 1 |  |
| step3 | T6j_main_cash_fixture | PASS | 400,000,000 | 400,000,000 |  |
| step3 | T6j_market_dry_fixture | PASS | 0 | 0 |  |
| step3 | T6j_partial_call | PASS | 1 | 1 |  |
| step3 | T6j_out_by_gap | PASS | 1 | 1 |  |
| step3 | T6j_partial_paid | PASS | 400,000,000 | 400,000,000 |  |
| step3 | T6j_partial_holding | PASS | 1 | 1 |  |
| step3 | T6j_unresolved | PASS | 1 | 1 |  |
| step4 | T6j_dry_retry | PASS | 1 | 1 |  |
| step4 | T6j_dry_no_cash | PASS | 400,000,000 | 400,000,000 |  |
| step4 | T6j_dry_unresolved | PASS | 1 | 1 |  |
| step4 | T6j_no_add | PASS | 3,694,906,102 | 3,694,906,102 | expected error selector |
| step4 | T6j_no_new_holding | PASS | 1 | 1 |  |
| step4 | T6j_deposit_to_idle | PASS | 1 | 1 |  |
| step4 | T6j_deposit_idle_credit | PASS | 500,000,000 | 500,000,000 |  |
| step4 | T6j_no_new_main_shares | PASS | 554,885,474,628,419,897,330 | 554,885,474,628,419,897,330 |  |
| step5 | T6j_retry_anyone | PASS | 1 | 1 |  |
| step5 | T6j_rest_paid | PASS | 1 | 1 |  |
| step5 | T6j_resolved | PASS | 1 | 1 |  |

After the request the test's address held 0 bytes of code on the chain.
