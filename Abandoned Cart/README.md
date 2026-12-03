# Abandoned Cart Recovery | Salesforce Marketing Cloud

## Executive summary
An e-commerce lifecycle marketing portfolio project demonstrating a three-stage cart recovery campaign. Implemented: standalone JavaScript simulator and test suite. Proposed: SFMC email, Data Extensions, SQL and Journey Builder configuration. No live SFMC access or measured campaign results.

## Business rules
1 hour: reminder; 24 hours: follow-up; 72 hours: final reminder. Final-stage carts worth INR 1000 or more qualify for a 10% illustrative offer. Suppress completed purchases, empty carts and missing marketing consent. These are demo assumptions, not client requirements.

## Explore
- [Interactive simulator](index.html) — download folder and open in browser.
- [Decision engine](logic.js)
- [Unit tests](logic.test.js) — run node --test logic.test.js (Node 18+).
- [AMPscript email](email.html)
- [SQL audience selection](automation.sql)
- [Synthetic data](sample-carts.csv)
- [Architecture and deployment guide](docs/architecture.md)
- [QA checklist](docs/qa.md)

## Journey design
```mermaid
flowchart TD
 A[Abandoned cart event] --> B[Wait until hour 1]
 B --> C{Eligible and not purchased?}
 C -->|No| X[Exit]
 C -->|Yes| D[Reminder 1]
 D --> E[Wait until hour 24]
 E --> F{Still eligible?}
 F -->|No| X
 F -->|Yes| G[Reminder 2]
 G --> H[Wait until hour 72]
 H --> I{Still eligible?}
 I -->|No| X
 I -->|Yes| J[Final reminder]
 J --> X
```
## Limitations
The simulator selects the current stage rather than scheduling sends. The SFMC template requires a prefiltered audience. SQL and AMPscript are not runtime verified. Browser and inbox compatibility require testing. No real coupon, checkout URL, customer data or credentials. Product-level rendering and production event integration are future work.

## Success measurement plan
Track unique eligible carts, delivered reminders, recovered orders, recovery rate, attributed revenue, opt-outs and discount cost. Use a randomized holdout to estimate incremental impact; no metrics are claimed.
