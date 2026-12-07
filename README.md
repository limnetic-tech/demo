# Limnetic

**Beyond the shallows.**

Limnetic is building the infrastructure for yield-bearing dollars on Robinhood Chain: a net-yield vault, issuer redemption deals, and a market to lend, multiply and swap them.

*Not live yet: a design, its rule and prototype contracts in tests; none is audited.*

An independent project on Robinhood Chain. This repository is where we show our work as it stands, and we keep it up to date as we build: the open demo of the vault as designed, in one file, and the prototype contracts of the vault's main route with their tests. The demo replays recorded chain readings through a model of ours and marks each figure as read at the source, cited or modelled. Nothing here is a product, and nothing is live.

| Where | What |
|---|---|
| `Limnetic_demo_open.html` | The open demo, one file. The same file, live: https://limnetic-tech.github.io/demo/ |
| `prototypes/` | Prototypes of the vault's main route, their 32 tests, two test runners and the test report |
| Test network | Nothing is deployed yet. When a test network build exists, its addresses are listed here. |

## Updates

- 7 Dec 2026: the demo's last screen, "Where we stand", is up to date: what is built and tested, the review that has started, what is not done, and what is planned next. It names this repository, the docs and the website.
- 5 Dec 2026: the prototypes of the vault's main route, their tests and the test report are public in `prototypes/`. The demo has a live link.
- 4 Dec 2026: the open demo.

## What the demo shows

Four screens, in one file you can click:

- **The record**: the vault's rule, replayed hour by hour on Robinhood Chain, 1 Jul to 22 Nov 2026. The past, not a forecast, and a model of ours: not a return anyone earned. Base yield, what USDG earned lent in the chain's main lending vault, was 3.53% a year. The replayed vault ended USD 77 ahead of it at USD 500,000 and USD 36 behind it at USD 1M, with everything sold on 22 Nov and every booked reward counted as claimed; counted strictly, USD 24 and USD 137 behind. The replay ran with the loan part, up to 3.7 times, switched on; the vault would keep it off until an opportunity is worth taking. Costs before 14 Nov 2026 are November's quotes carried back. That our contract can claim is not shown. Each move and each refusal names the point of the rule that decided it.
- **Case by case**: 34 of the vault's 212 cases, the ones that matter for gain and for safety.
- **An issuer deal**: a model of one lending market for an issuer's dollar, with a Lend side and a Multiply side, in good cases and bad ones. No issuer has signed and nobody has been asked. The vault would not lend there.
- **Where we stand**: the plan, a picture of the planned product in which nothing works, every on-chain part of the design with its state, and the data in the file with a fingerprint of each source.

The file runs on its own: it makes no outside request and connects to no wallet, server or contract.

## How to open the demo

Open the live link, https://limnetic-tech.github.io/demo/, or keep your own copy:

1. Download `Limnetic_demo_open.html` (on GitHub: open the file, then "Download raw file").
2. Double-click it. It opens in your browser, with no install and no internet connection needed.

## The prototypes

`prototypes/` holds the prototypes of the vault's main route: four prototype files and one file of test doubles (309 lines, 14 contracts), their interfaces, 32 tests and the two runners we use. The tests run as a read-only simulation of Robinhood Chain on its public node: nothing is sent to the chain, and nothing is deployed. They pass 32 of 32 with 430 checks on both runners; the last run, of 5 Dec 2026, is in `prototypes/TEST_REPORT.md`.

The report says first what is open. A blind check broke 69 rules on purpose and the tests caught 58; the report says what the other 11 are. The blind check's seven findings and one fault our own probes found are not repaired yet; two of them are the cases K42 and K44 in the demo. The blind check was a separate AI review. An engineer started an initial scope check of this code on 4 Dec 2026; there is no contract yet, no human review is finished, and none of this is an audit.

These are prototypes for tests, not product code. No product code exists yet, and there is no prototype of the adapters for a posted reward, for holding or for a loan. No contract is audited. The prototypes are published to be read and run, not to be deployed or reused: they carry no licence, except `prototypes/pack/interfaces/Core.sol` (MIT).

Code: built with two AI systems that work together and check each other, under the founders' direction. Still to come, in this order: review and editing by our own engineer (to be named), then an outside audit. Product code is published with its audit report, before anyone can deposit.

## Links

- Docs: https://docs.limnetic.tech
- Website: https://limnetic.tech

## Licence

The demo is under the MIT License, in `LICENSE`. The folder `prototypes/` is not under it: it carries no licence, except the one file that names its own (`prototypes/pack/interfaces/Core.sol`, MIT), as `LICENSE` and `prototypes/README.md` say. The name Limnetic and the Limnetic logo are not licensed. The three fonts embedded in the demo keep their own licence, the SIL Open Font License 1.1, also in `LICENSE`.

An independent project on Robinhood Chain. Nothing is live. Nothing here is an offer or advice. You can lose money. A vault share is not a dollar. No partnership with any company named. Not for persons in the UK or the US.
