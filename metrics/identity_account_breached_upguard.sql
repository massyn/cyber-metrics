---
metric_id: identity_account_breached
title: User Security - Monitored identities without an unresolved breach
domain: User Security
type: control
description: |
  Measures the percentage of UpGuard-monitored identities with no breach recorded in the last 12 months (or already triaged/ignored). Credentials surfaced in a data breach are a common initial-access vector for account takeover, so unresolved breached identities represent standing exposure.
slo: [0.9, 0.98]
weight: 0.5
controls: [IAM-012]
tags: [upguard, breached-credentials, accounts]
---
SELECT
  b.breached_identity_id AS resource_id,
  CASE
    WHEN b.ignored = 1
    THEN 1
    WHEN b.last_breach_date IS NULL
    THEN 1
    WHEN date_diff('day', CAST(b.last_breach_date AS DATE), CURRENT_DATE) > 365
    THEN 1
    ELSE 0
  END AS compliance,
  COALESCE(b.identity_name, b.breached_identity_id) || ' - ' || COALESCE(b.num_breaches, 0) || ' breach(es), last: ' || COALESCE(CAST(b.last_breach_date AS VARCHAR), 'never') AS detail
FROM src_upguard_breached_identities AS b
WHERE
  NOT b.breached_identity_id IS NULL
