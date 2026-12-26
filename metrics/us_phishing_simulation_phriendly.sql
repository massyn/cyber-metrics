---
metric_id: us_phishing_simulation
title: User Security - Users who resisted phishing simulations
domain: User Security
type: risk
description: |
  The percentage of users who did not fall for any simulated phishing email in
  the last 12 months. Staff who recognise social engineering are a defence
  against it.
slo: [0.8, 0.9]
weight: 0.5
controls: [AWR-003]
tags: [phriendly, knowbe4, phishing, security-awareness]
how: |
  Takes the Phriendly Phishing simulation emails sent in the last 12 months. A
  user is compliant if they did not click in any of them.
---
SELECT
  LOWER(email) AS resource_id,
  CASE WHEN SUM(CASE WHEN NOT clicked_date IS NULL THEN 1 ELSE 0 END) = 0 THEN 1 ELSE 0 END AS compliance,
  'Clicked ' || CAST(SUM(CASE WHEN NOT clicked_date IS NULL THEN 1 ELSE 0 END) AS TEXT) || ' of ' || CAST(COUNT(*) AS TEXT) || ' phishing emails in the last 365 days' AS detail
FROM src_phriendly_phishing_clicks
WHERE
  NOT email IS NULL
  AND NOT sent_date IS NULL
  AND date_diff('day', CAST(sent_date AS DATE), CURRENT_DATE) <= 365
GROUP BY
  LOWER(email)
