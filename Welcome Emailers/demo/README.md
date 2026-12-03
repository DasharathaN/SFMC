# Local SFMC simulator
Open index.html in a browser after downloading the demo folder. Select a sample customer or edit the name and tier; switch between desktop and mobile widths. No credentials or network calls are required. Run `node --test logic.test.js` with Node.js 18+ to test the JavaScript model. This is not AMPscript runtime validation, email-client testing or a live SFMC deployment.

## Proposed journey
```mermaid
flowchart TD
 A[Sendable Welcome Customers DE] --> B[Entry validation and consent]
 B --> C[Welcome email with dynamic offer]
 C --> D[Exit]
```
## Proposed automation
Import staging data, validate and deduplicate with SQL, populate the sendable target, then use an approved journey entry schedule. See the SQL example. No automation is deployed.
