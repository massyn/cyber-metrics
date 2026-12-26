---
metric_id: identity_account_active
title: Identity - Active user accounts
domain: Identity
type: control
description: |
  The percentage of enabled accounts that have been created or used in the last
  90 days. A dormant account is an unmonitored way in, because nobody notices
  when it is misused.
how: |
  Measures the percentage of active Duo accounts that were created, or signed
  in, within the last 90 days. An account that has never signed in is judged on
  its creation date.
slo: [0.9, 0.95]
weight: 0.6
controls: [IAM-006]
tags: [duo, accounts, joiners-movers-leavers]
---
SELECT
  LOWER(COALESCE(NULLIF(TRIM(email), ''), username)) AS resource_id,
  CASE
    WHEN date_diff('day', CAST(created AS DATE), CURRENT_DATE) < 90 THEN 1
    WHEN date_diff('day', CAST(COALESCE(last_login, created) AS DATE), CURRENT_DATE) < 90 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN date_diff('day', CAST(created AS DATE), CURRENT_DATE) < 90 THEN 'New account created in the last 90 days: ' || CAST(created AS TEXT)
    WHEN last_login IS NULL THEN 'Never authenticated, so the creation date is used: ' || CAST(created AS TEXT)
    WHEN date_diff('day', CAST(last_login AS DATE), CURRENT_DATE) < 90 THEN 'Last authentication within 90 days: ' || CAST(last_login AS TEXT)
    ELSE 'Last authentication more than 90 days ago: ' || CAST(last_login AS TEXT)
  END AS detail
FROM src_duo_users
WHERE
  LOWER(status) = 'active'
