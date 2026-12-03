/* Proposed SFMC query; not executed. Latest state, one row per cart; LastSentStage defaults to zero. */
SELECT CartID, SubscriberKey, FirstName, CartTotal,
CASE WHEN HoursSinceAbandonment >= 72 THEN 3 WHEN HoursSinceAbandonment >= 24 THEN 2 ELSE 1 END AS ReminderStage
FROM Cart_Staging
WHERE MarketingConsent = 1 AND PurchaseCompleted = 0 AND CartTotal > 0 AND HoursSinceAbandonment >= 1
AND LastSentStage < CASE WHEN HoursSinceAbandonment >= 72 THEN 3 WHEN HoursSinceAbandonment >= 24 THEN 2 ELSE 1 END
/* Recheck eligibility before send; persist confirmed send history. Late records skip expired earlier stages. */