/* Proposed SFMC SQL; not executed. Source one row per SubscriberKey. */
SELECT SubscriberKey, FirstName, AudienceRole, Age, MarketingConsent, Region, ContentPreference
FROM Newsletter_Staging
WHERE Age >= 18 AND MarketingConsent = 1 AND AudienceRole = 'Student' AND SubscriberKey IS NOT NULL
