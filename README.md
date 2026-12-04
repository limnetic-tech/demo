# Limnetic

**Beyond the shallows.**

Limnetic is building the infrastructure for yield-bearing dollars on Robinhood Chain: a net-yield vault, issuer redemption deals, and a market to lend, multiply and swap them.

*Not live yet: a design, its rule and prototype contracts in tests; none is audited.*

An independent project on Robinhood Chain. This repository holds the open demo of the vault as designed, in one file. The demo replays recorded chain readings through a model of ours and marks each figure as read at the source, cited or modelled. Nothing in it is a product, and nothing is live.

## What the demo shows

Four screens, in one file you can click:

- **The record**: the vault's rule, replayed hour by hour on Robinhood Chain, 1 Jul to 22 Nov 2026. The past, not a forecast, and a model of ours: not a return anyone earned. Base yield, what USDG earned lent in the chain's main lending vault, was 3.53% a year. The replayed vault ended USD 77 ahead of it at USD 500,000 and USD 36 behind it at USD 1M, with everything sold on 22 Nov and every booked reward counted as claimed; counted strictly, USD 24 and USD 137 behind. The replay runs the loan part, up to 3.7 times, which the vault would start with switched off; costs before 14 Nov 2026 are November's quotes carried back. That our contract can claim is not shown. Each move and each refusal names the point of the rule that decided it.
- **Case by case**: 34 of the vault's 212 cases, the ones that matter for gain and for safety.
- **An issuer deal**: a model of one lending market for an issuer's dollar, with a Lend side and a Multiply side, in good cases and bad ones. No issuer has signed and nobody has been asked. The vault does not lend there.
- **Where we stand**: the plan, a picture of the planned product in which nothing works, every on-chain part of the design with its state, and the data in the file with a fingerprint of each source.

The file runs on its own: it makes no outside request and connects to no wallet, server or contract. It was built while this repository was private: its line "Repository: on request." dates from then.

## The contracts

They are not in this repository. Prototypes of the main route pass 32 of 32 tests with 430 checks on two test runners; no product code exists yet. The demo shows two faults our own probe found in the prototype, not repaired yet (cases K42 and K44). Nothing is deployed.

Code: built with two AI systems that work together and check each other, under the founders' direction. Still to come, in this order: review and editing by our own engineer (to be named), then an outside audit. The source is closed until the audit and is published with the audit report, before anyone can deposit.

## How to open the demo

1. Download `Limnetic_demo_open.html` (on GitHub: open the file, then "Download raw file").
2. Double-click it. It opens in your browser, with no install and no internet connection needed.

## Links

- Docs: https://docs.limnetic.tech

## Licence

The demo is under the MIT License, in `LICENSE`. The name Limnetic and the Limnetic logo are not licensed. The three fonts embedded in the demo keep their own licence, the SIL Open Font License 1.1, also in `LICENSE`.

An independent project on Robinhood Chain. Nothing is live. Nothing here is an offer or advice. You can lose money. A vault share is not a dollar. No partnership with any company named. Not for persons in the UK or the US.
