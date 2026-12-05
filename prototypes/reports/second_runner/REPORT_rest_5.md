# Test run: pack

*Harness version 1, 05 Dec 2026, 20:57 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 1 of 1 tests pass; 0 fail; 0 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T6h | T6h_Boundary | PASS | 10 | 0 | 14,013,143 |  |

## T6h: T6h_Boundary

Claim: Freshness and two-thirds recovery are strict at the exact boundary.

Run on block 130,910,613 (05 Dec 2026 19:56:59 UTC), one request, 115 ms. Test contract at `0xed591dc4375a9e8c959da1aaa3712ac1063fcc18`.

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| readings | ReadingBuilder | 7,622 bytes | 7,594 bytes | ok | 1,689,577 |
| test | T6h_Boundary | 4,189 bytes | 4,017 bytes | ok | 923,767 |

**step1** (05 Dec 19:57:01 UTC, block 130,910,615): ok, gas 6,863,735

- PASS `T6h_initial_add`: got 1, want 1

**step2** (05 Dec 20:57:00 UTC, block 130,910,616): ok, gas 37,968

- PASS `T6h_fresh_3599`: got 1, want 1

**step3** (05 Dec 20:57:01 UTC, block 130,910,617): ok, gas 698,011

- PASS `T6h_stale_3600`: got 1, want 1

**step4** (05 Dec 21:02:01 UTC, block 130,910,618): ok, gas 796,898

- PASS `T6h_out`: got 1, want 1
- PASS `T6h_bar`: got 90,000,000,000, want 90,000,000,000

**step5** (05 Dec 22:02:01 UTC, block 130,910,619): ok, gas 774,238

- PASS `T6h_one_above`: got 1, want 1

**step6** (05 Dec 23:02:01 UTC, block 130,910,620): ok, gas 737,367

- PASS `T6h_exact_two_thirds`: got 0, want 0
- PASS `T6h_exact_still_out`: got 1, want 1

**step7** (06 Dec 00:02:01 UTC, block 130,910,621): ok, gas 735,734

- PASS `T6h_one_below`: got 0, want 0

**step8** (06 Dec 01:02:01 UTC, block 130,910,622): ok, gas 755,848

- PASS `T6h_above_restarts`: got 1, want 1

**T6h: PASS.** Checks: 10 pass, 0 fail. Gas in all: 14,013,143.

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
