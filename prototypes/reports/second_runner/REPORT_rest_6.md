# Test run: pack

*Harness version 1, 05 Dec 2026, 20:57 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 1 of 1 tests pass; 0 fail; 0 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T1d | T1d_CashClaim | PASS | 4 | 0 | 4,412,822 |  |

## T1d: T1d_CashClaim

Claim: The actual MainCash.read path caps market cash by the main vault claim and includes idle once.

Run on block 130,911,000 (05 Dec 2026 19:57:42 UTC), one request, 115 ms. Test contract at `0xed591dc4375a9e8c959da1aaa3712ac1063fcc18`.

Test fixtures: before step2: U: test-only claim read; no live position change.; before step2: U: test-only supply 6000 USDG and borrow 1000 USDG.; before step2: U: main idle USD 1.; before step2: U: lending contract USDG balance USD 9000.; before step3: U: test-only claim read; no live position change.; before step3: U: test-only supply 6000 USDG and borrow 1000 USDG.; before step3: U: main idle USD 1.; before step3: U: lending contract USDG balance USD 9000..

| Created | Contract | Creation code | Runtime | Status | Gas |
|---|---|---|---|---|---|
| adapters | AdapterBuilder | 15,892 bytes | 15,864 bytes | ok | 3,466,451 |
| test | T1d_CashClaim | 1,526 bytes | 1,361 bytes | ok | 350,200 |

**step1** (05 Dec 19:57:44 UTC, block 130,911,002): ok, gas 443,547


**step2** (05 Dec 19:57:45 UTC, block 130,911,003): ok, gas 80,341

- PASS `T1d_idle_fixture`: got 1,000,000, want 1,000,000
- PASS `T1d_market_balance_fixture`: got 9,000,000,000, want 9,000,000,000
- PASS `T1d_read_claim_binds`: got 1,001,000,000, want 1,001,000,000

**step3** (05 Dec 19:57:46 UTC, block 130,911,004): ok, gas 72,283

- PASS `T1d_read_market_binds`: got 5,001,000,000, want 5,001,000,000

**T1d: PASS.** Checks: 4 pass, 0 fail. Gas in all: 4,412,822.

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
