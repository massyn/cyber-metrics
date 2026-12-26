---
metric_id: awareness_training_completed
title: User Security - Users who completed security awareness training in the last 12 months (Phriendly Phishing)
domain: User Security
type: control
description: |
  Regular security awareness training reduces the risk of human error by making people aware of security issues. Measures the percentage of users assigned training in Phriendly Phishing who completed a course in the last 12 months. Compliant means a completion date within the last 12 months.
slo: [0.9, 0.95]
weight: 0.5
controls: [AWR-002]
tags: [phriendly-phishing, security-awareness, training]
---
SELECT
  LOWER(email) AS resource_id,
  CASE WHEN MAX(completed_date) IS NOT NULL AND date_diff('day', CAST(MAX(completed_date) AS DATE), CURRENT_DATE) < 365 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN MAX(completed_date) IS NULL THEN 'Awareness training never completed'
    WHEN date_diff('day', CAST(MAX(completed_date) AS DATE), CURRENT_DATE) < 365 THEN 'Last training completed on ' || CAST(MAX(completed_date) AS TEXT)
    ELSE 'Last training completed more than 12 months ago on ' || CAST(MAX(completed_date) AS TEXT)
  END AS detail
FROM src_phriendly_phishing_trainings
WHERE
  NOT email IS NULL
GROUP BY
  LOWER(email)
