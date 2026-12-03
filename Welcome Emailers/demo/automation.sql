/* Proposed SFMC Query Activity. Assumes Welcome_Staging includes UpdatedAt and unique RecordID; target schema matches selected columns. Use Overwrite on a dedicated test target only. Not executed in SFMC. */
SELECT SubscriberKey, EmailAddress, FirstName, CustomerID, Country, Status, LoyaltyTier
FROM (
 SELECT SubscriberKey, EmailAddress, FirstName, CustomerID, Country, Status, LoyaltyTier,
 ROW_NUMBER() OVER (PARTITION BY SubscriberKey ORDER BY UpdatedAt DESC, RecordID DESC) AS rn
 FROM Welcome_Staging
 WHERE SubscriberKey IS NOT NULL AND EmailAddress IS NOT NULL
) s
WHERE rn = 1
/* Consent and suppression checks must be configured before sending. */
