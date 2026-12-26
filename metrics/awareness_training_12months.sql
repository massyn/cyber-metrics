---
metric_id: awareness_training_12months
title: User Security - Users who completed Security Awareness training in the last 12 months
domain: User Security
type: performance
description: |
  Regular security awareness training will reduce the risk of human error by providing awareness of security issues to your team.
slo: [0.9, 0.95]
weight: 0.5
controls: [AWR-002]
tags: [security-awareness, training]
---
WITH awareness AS (
  SELECT
    user_email,
    MAX(completion_date) AS completion_date
  FROM src_knowbe4_training_enrollments
  WHERE
    status = 'Passed'
  GROUP BY
    user_email
)
SELECT
  u.profile_login AS resource_id,
  CASE
    WHEN date_diff('day', CAST(a.completion_date AS DATE), CURRENT_DATE) < 365
    THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN a.completion_date IS NULL
    THEN 'Awareness training never completed yet'
    WHEN date_diff('day', CAST(a.completion_date AS DATE), CURRENT_DATE) < 365
    THEN 'Awareness training completed in the last 12 months on ' || a.completion_date
    ELSE 'Awareness training completed more than 12 months ago on ' || a.completion_date
  END AS detail
FROM src_okta_users AS u
LEFT JOIN awareness AS a
  ON a.user_email = u.profile_login
WHERE
  NOT u.profile_login IS NULL AND u.status = 'ACTIVE'
