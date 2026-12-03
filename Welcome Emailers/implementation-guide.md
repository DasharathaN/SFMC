# SFMC implementation guide (proposed, not deployed)

## Data Extension
Create a sendable Welcome_Customers Data Extension. SubscriberKey: Text(50), primary key; EmailAddress: EmailAddress; FirstName: Text(100), nullable; CustomerID: Text(50); Country: Text(100); Status: Text(30); LoyaltyTier: Text(30), nullable. Map SubscriberKey to Subscriber Key. Import synthetic sample records for preview only. Replace example addresses with authorized test inboxes before sending.

## Content Builder and testing
Create an HTML email using index.html. Configure approved sender and delivery profiles, replace demo CTA URL, and use Subscriber Preview with each test record. Validate desktop/mobile rendering and links. Perform an authorized test send. Capture screenshots with synthetic data only.

## Journey Builder (proposed)
Use a test Data Extension entry source, configure entry schedule and re-entry policy, add the welcome email activity, validate and test with authorized records. Do not activate a production journey until consent, audience and send settings are approved.

## Automation Studio (proposed)
For a future batch workflow, configure a controlled import or SQL Query Activity to populate a staging Data Extension, validate required fields and deduplicate by SubscriberKey, then schedule only after testing. No automation is deployed by this repository.
