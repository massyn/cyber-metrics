---
metric_id: awareness_phishing_reported
title: User Security - Phishing simulations reported by users
domain: User Security
type: control
description: |
  The share of simulated phishing emails from the last 90 days that users
  reported. A user who reports a phishing email gives the security team early
  warning for everyone else.
how: |
  Takes the KnowBe4 simulated phishing emails delivered in the last 90 days.
  Each user scores the share of their emails that they reported, so a user who
  reported every one scores 100%.
slo: [0.5, 0.8]
weight: 0.3
controls: [AWR-003]
tags: [knowbe4, security-awareness, phishing, reporting]
---
SELECT
  user_email AS resource_id,
  CAST(SUM(CASE WHEN NOT reported_at IS NULL THEN 1 ELSE 0 END) AS DOUBLE) / CAST(COUNT(*) AS DOUBLE) AS compliance,
  'Reported ' || CAST(SUM(CASE WHEN NOT reported_at IS NULL THEN 1 ELSE 0 END) AS TEXT) || ' of ' || CAST(COUNT(*) AS TEXT) || ' phishing emails in the last 90 days' AS detail
FROM src_knowbe4_pst_recipients
WHERE
  NOT delivered_at IS NULL
  AND NOT user_email IS NULL
  AND date_diff('day', CAST(delivered_at AS DATE), CURRENT_DATE) <= 90
GROUP BY
  user_email
