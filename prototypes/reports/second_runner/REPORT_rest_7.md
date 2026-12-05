# Test run: pack

*Harness version 1, 05 Dec 2026, 20:58 (Zurich). Read-only simulation on the public node of chain 4663 (`eth_simulateV1`, validation off); nothing was sent to the chain. Compiler 0.8.28+commit.7893614a.Emscripten.clang, EVM cancun, optimizer 200 runs; 41 files, 64 contracts, 0 errors, 1 warnings.*

**In three lines.**
1. 0 of 1 tests pass; 0 fail; 1 not run.
2. A test passes when no step reverts and every check says ok. The state is the chain's newest at the block named per test.
3. Fixtures (funding, replaced code, set balances) exist only inside the simulation and are listed per test.

| Test | Contract | Result | Checks pass | Checks fail | Gas | Note |
|---|---|---|---|---|---|---|
| T6dA | T6dA_Recovery | NOT RUN | 0 | 0 |  | HTTP Error 429: Too Many Requests |

## T6dA: T6dA_Recovery

Claim: 23 hourly readings do not reopen; a missing hour and a low reset the count.

**T6dA: NOT RUN.** HTTP Error 429: Too Many Requests

## Compiler warnings (1)

```
Warning: Transient storage as defined by EIP-1153 can break the composability of smart contracts: Since transient storage is cleared only at the end of the transaction and not at the end of the outermost call frame to the contract within a transaction, your contract may unintentionally misbehave whe
```
