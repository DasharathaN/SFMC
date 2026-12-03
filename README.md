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
| Responsive layout | Not verified; fixed-width tables require review |
| CTA | Placeholder destination |
| Profile Center and Unsubscribe | Tokens present; functionality unverified |
| Sender information | Tokens present; regulatory compliance unverified |
| Data Extension and test sends | Evidence pending |
| Journey Builder and Automation Studio | Outside verified scope |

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
