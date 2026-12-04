SELECT SubscriberKey, FirstName, AudienceRole, Age, MarketingConsent, Region, ContentPreference
FROM Education_Subscribers
WHERE Age >= 18 AND MarketingConsent = 1 AND AudienceRole = 'Student'
