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
  Measures the percentage of active Okta accounts that were created, or signed
  in, within the last 90 days. An account that has never signed in is judged on
  its creation date.
slo: [0.9, 0.95]
weight: 0.8
controls: [IAM-006]
tags: [okta, accounts, joiners-movers-leavers]
---
SELECT
  profile_login AS resource_id,
  CASE
    WHEN date_diff('day', CAST(created AS DATE), CURRENT_DATE) < 90
    THEN 1
    WHEN date_diff('day', CAST(COALESCE(last_login, created) AS DATE), CURRENT_DATE) < 90
    THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN date_diff('day', CAST(created AS DATE), CURRENT_DATE) < 90
    THEN 'New account created in the last 90 days: ' || created
    WHEN date_diff('day', CAST(COALESCE(last_login, created) AS DATE), CURRENT_DATE) < 90
    THEN 'Last login within 90 days: ' || last_login
    WHEN last_login IS NULL
    THEN 'Never logged in, so the creation date is used: ' || created
    ELSE 'Last login more than 90 days ago: ' || last_login
  END AS detail
FROM src_okta_users
WHERE
  status = 'ACTIVE'
