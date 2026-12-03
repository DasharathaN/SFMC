# Proposed SFMC architecture
Event ingestion -> latest cart staging -> SQL eligibility -> sendable audience -> journey/email -> confirmed send history. Use synthetic data in a test business unit.

## Data model
Cart_Staging: CartID Text(50) primary key; SubscriberKey Text(50); FirstName Text(100) nullable; CartTotal Decimal(18,2); HoursSinceAbandonment Number; MarketingConsent Boolean; PurchaseCompleted Boolean; LastSentStage Number default 0. Production should derive elapsed hours from UTC abandonment timestamp. Cart_Eligible: CartID primary key, SubscriberKey, FirstName, CartTotal, ReminderStage, and EmailAddress populated through authorized contact lookup before send. Map SubscriberKey to subscriber key. SendHistory: CartID + ReminderStage composite key, confirmed timestamp and send identifier.

## Orchestration decision
Use either a scheduled SQL stage dispatcher or a single journey with timed waits, not both independently. SQL example models the dispatcher. For Journey Builder use fresh purchase/consent checks, re-entry rules and contact-level frequency limits. Ensure idempotency and prevent concurrent sends; update history only after confirmed send. Use approved signed cart restoration links and avoid PII in URLs.

## Deployment gates
Validate field mapping, consent, suppression, secure checkout links, sender profiles, test sends, rendering and monitoring before activation. No production configuration is claimed.