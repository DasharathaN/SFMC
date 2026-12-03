# Salesforce Marketing Cloud – Personalized Welcome Email Campaign

## Project Overview
A portfolio project demonstrating personalized customer onboarding emails using AMPscript, subscriber attributes and dynamic promotional offers.

## Business Objective
Design a reusable welcome email that personalizes customer communications, displays membership information and delivers targeted offers without maintaining separate templates for each loyalty segment.

## Technical Implementation
- AMPscript IF, ELSEIF and ELSE conditional logic.
- Subscriber attribute personalization and dynamic promotional content.
- Table-based HTML email architecture with inline CSS.
- Member benefits and call-to-action sections.
- Profile Center, Unsubscribe and business sender personalization tokens.

## Dynamic Offer Personalization

| Loyalty Tier | Promotional Offer |
|---|---|
| Gold | 25% OFF on next purchase |
| Silver | 15% OFF on next purchase |
| Other tiers | 10% OFF on next purchase |

The assigned offer is displayed using the AMPscript variable `@Offer`.

## Subscriber Personalization

| Attribute | Purpose |
|---|---|
| FirstName | Welcome greeting |
| CustomerID | Customer identification |
| Country | Customer location |
| Status | Membership status |
| LoyaltyTier | Promotional offer selection |

## Technology Stack
Salesforce Marketing Cloud Engagement, AMPscript, HTML5, inline CSS and Email Studio personalization concepts.

## Project Deliverables
- [Welcome email source code](Welcome%20Emailers/index.html)
- [Project documentation and referenced sample screenshot](Welcome%20Emailers/Readme.md)

## Implementation and Validation Status
The repository contains the HTML template, personalization tokens and conditional offer logic. SFMC runtime execution has not been independently verified.

| Area | Status |
|---|---|
| HTML and AMPscript | Present in source |
| Responsive layout | Fluid layout and mobile CSS implemented; client tests pending |
| CTA | Demo example.com destination; approved URL pending |
| Profile Center and Unsubscribe | Tokens present; functionality unverified |
| Sender information | Tokens present; regulatory compliance unverified |
| Data Extension and test sends | Sample CSV and setup guide added; platform evidence pending |
| Journey Builder and Automation Studio | Proposed setup documented; not deployed |

## Supporting Resources
- [Synthetic subscriber CSV](Welcome%20Emailers/test-data/sample-customers.csv)
- [Implementation guide](Welcome%20Emailers/implementation-guide.md)
- [Test plan and expected results](Welcome%20Emailers/test-results.md)
- [Screenshot evidence checklist](Welcome%20Emailers/screenshots/README.md)

The revised template uses fictional Demo Rewards branding, explicit attribute retrieval, a missing-name fallback, fluid layout and clickable preference tokens. Runtime validation remains pending.

## Validation Roadmap
- [ ] Verify Data Extension fields using synthetic subscriber records.
- [ ] Capture Content Builder and Gold, Silver and other-tier subscriber previews.
- [ ] Validate missing attributes and default offer behavior.
- [ ] Improve and test desktop and mobile rendering.
- [ ] Configure and verify CTA, preference and unsubscribe links.
- [ ] Capture successful SFMC test send and inbox rendering.

## Project Outcome
The source demonstrates a reusable, rule-based personalization approach supporting multiple customer segments within a single email template. Production deployment and campaign performance metrics have not been established.

## Author
**Dhasharatha Nakirekanti**

Email Development | Salesforce Marketing Cloud | AMPscript | Email Personalization

## Interactive Local Demonstration

[Open simulator source](Welcome%20Emailers/demo/index.html) · [Run instructions and proposed workflow](Welcome%20Emailers/demo/README.md) · [Local test evidence](Welcome%20Emailers/demo/local-test-results.md) · [Proposed Automation Studio SQL](Welcome%20Emailers/demo/automation.sql)

The standalone browser demo supports sample customer selection, editable personalization and desktop/mobile preview widths. Eight JavaScript logic tests passed locally. This is not a live SFMC deployment; browser interaction, AMPscript execution, SQL and email-client compatibility remain unverified. GitHub Pages hosting is not configured or verified. Download the demo folder and open index.html locally.
