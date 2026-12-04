/* Proposed query; not executed in SFMC. Age is an integer, consent is normalized to 1/0. Source has one row per SubscriberKey. */
SELECT SubscriberKey, FirstName, AudienceRole, Age, MarketingConsent,
CASE WHEN Region IN ('Northeast','South','Midwest','West') THEN Region ELSE 'General' END AS Region,
CASE WHEN ContentPreference = 'Budget' THEN 'Budget' ELSE 'Financial aid' END AS ContentPreference
FROM Education_Audience_Staging
WHERE Age >= 18 AND MarketingConsent = 1
AND AudienceRole IN ('Student','Parent')
AND SubscriberKey IS NOT NULL
/* Join authorized contact data before sending; recheck consent. No gender-based financial segmentation. */