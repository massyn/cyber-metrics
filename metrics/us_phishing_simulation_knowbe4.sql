---
metric_id: us_phishing_simulation
title: User Security - Users who resisted phishing simulations
domain: User Security
type: risk
description: |
  The percentage of users who did not fall for any simulated phishing email in
  the last 12 months. Staff who recognise social engineering are a defence
  against it.
how: |
  Find all active Okta users who were sent a KnowBe4 simulated phishing email in
  the last 12 months. Users are considered compliant if, in every simulation,
  they did not click a link, open an attachment, enable macros, scan a QR code
  or enter data.
slo: [0.8, 0.9]
weight: 0.5
controls: [AWR-003]
tags: [knowbe4, phishing, security-awareness]
---
WITH results AS (
  SELECT lower(recipients.user_email) AS email,
         count(*) AS simulations,
         count(*) FILTER (WHERE coalesce(clicked_at, data_entered_at, attachment_opened_at, macro_enabled_at, qr_code_scanned_at) IS NOT NULL) AS failures,
         max(coalesce(data_entered_at, clicked_at, attachment_opened_at, macro_enabled_at, qr_code_scanned_at)) AS last_failure
  FROM src_knowbe4_pst_recipients AS recipients
  WHERE recipients.delivered_at >= CURRENT_DATE - INTERVAL 365 DAY
  GROUP BY 1
)
SELECT
  users.profile_login AS resource_id,
  CASE WHEN results.failures = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN results.failures = 0 THEN 'Passed all ' || CAST(results.simulations AS VARCHAR) || ' simulated phishing emails'
    ELSE 'Failed ' || CAST(results.failures AS VARCHAR) || ' of ' || CAST(results.simulations AS VARCHAR) || ' simulated phishing emails, last on ' || CAST(CAST(results.last_failure AS DATE) AS VARCHAR)
  END AS detail
FROM results
JOIN src_okta_users AS users
  ON lower(users.profile_login) = results.email
WHERE users.status = 'ACTIVE'
