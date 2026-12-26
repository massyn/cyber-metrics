---
metric_id: us_awareness
title: User Security - Users who have completed awareness training (KnowBe4)
domain: User Security
type: control
description: |
  The percentage of users who have completed security awareness training in the last 12 months, ensuring that employees are equipped with the latest knowledge to identify and mitigate cyber threats, which is critical for reducing organizational vulnerabilities and enhancing overall security posture.
how: |
  Find all active users from Okta and join with KnowBe4 training completion
  records to determine which users have completed awareness training within
  the last 365 days. Users are considered compliant if they have a matching
  training completion record in the specified timeframe.
slo: [0.8, 0.9]
weight: 0.4
controls: [AWR-002]
tags: [knowbe4, security-awareness]
---
SELECT
  users.profile_login AS resource_id,
  CASE
    WHEN training.user_email IS NOT NULL THEN 1
    ELSE 0
  END AS compliance,
  users.profile_login AS detail
  FROM
    src_okta_users AS users
  LEFT JOIN
    src_knowbe4_training_enrollments AS training
  ON
    users.profile_login = training.user_email and
    CURRENT_DATE - CAST(training.completion_date AS DATE) <= 365
  WHERE
    users.status = 'ACTIVE';
