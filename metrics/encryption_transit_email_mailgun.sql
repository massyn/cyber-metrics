---
metric_id: encryption_transit_email
title: Data - Sending domains that require TLS (Mailgun)
domain: Data
type: control
description: |
  Without required TLS an email can cross the internet unencrypted. Measures enabled Mailgun sending domains. Compliant means the domain requires TLS and does not skip certificate verification.
slo: [0.95, 1.0]
weight: 0.5
controls: [NS-005]
tags: [mailgun, email, encryption]
---
SELECT
  name AS resource_id,
  MIN(CASE WHEN require_tls = 1 AND skip_verification = 0 THEN 1 ELSE 0 END) AS compliance,
  CASE WHEN MIN(CASE WHEN require_tls = 1 AND skip_verification = 0 THEN 1 ELSE 0 END) = 1 THEN 'TLS required and verified' ELSE 'TLS not required, or verification skipped' END AS detail
FROM src_mailgun_domains
WHERE
  name IS NOT NULL
  AND (is_disabled IS NULL OR is_disabled = 0)
GROUP BY
  name
