---
metric_id: awareness_training_overdue
title: User Security - Users with no overdue security awareness training (KnowBe4)
domain: User Security
type: performance
description: |
  Training that is assigned but not done does nothing for the risk it was meant to reduce. Measures the percentage of active Okta users who have no KnowBe4 training enrolment that is past due. A user with no enrolment at all is not overdue. Compliant means no enrolment is past due.
slo: [0.9, 0.95]
weight: 0.5
controls: [AWR-002]
tags: [knowbe4, security-awareness, training]
---
SELECT
  u.profile_login AS resource_id,
  CASE WHEN SUM(CASE WHEN e.status = 'Past Due' THEN 1 ELSE 0 END) = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN SUM(CASE WHEN e.status = 'Past Due' THEN 1 ELSE 0 END) = 0 THEN 'No training past due'
    ELSE CAST(SUM(CASE WHEN e.status = 'Past Due' THEN 1 ELSE 0 END) AS TEXT) || ' training enrolments past due'
  END AS detail
FROM src_okta_users AS u
LEFT JOIN src_knowbe4_training_enrollments AS e
  ON LOWER(e.user_email) = LOWER(u.profile_login)
WHERE
  u.status = 'ACTIVE'
  AND NOT u.profile_login IS NULL
GROUP BY
  u.profile_login
