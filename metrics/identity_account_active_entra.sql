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
  Measures the percentage of enabled Entra ID accounts that were created in the
  last 90 days, or have a sign-in within the last 90 days in the Entra ID
  sign-in logs.
slo: [0.9, 0.95]
weight: 0.8
controls: [IAM-006]
tags: [entra, accounts, joiners-movers-leavers]
---
WITH last_login AS (
  SELECT
    user_principal_name,
    MAX(created_date_time) AS last_login
  FROM src_azure_entra_signins
  GROUP BY
    user_principal_name
)
SELECT
  u.user_principal_name AS resource_id,
  CASE
    WHEN date_diff('day', CAST(u.created_date_time AS DATE), CURRENT_DATE) < 90
    THEN 1
    WHEN date_diff('day', CAST(l.last_login AS DATE), CURRENT_DATE) < 90
    THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN date_diff('day', CAST(u.created_date_time AS DATE), CURRENT_DATE) < 90
    THEN 'New account created in the last 90 days: ' || u.created_date_time
    WHEN date_diff('day', CAST(l.last_login AS DATE), CURRENT_DATE) < 90
    THEN 'Last login within 90 days: ' || l.last_login
    WHEN l.last_login IS NULL
    THEN 'No sign-in recorded, account created: ' || COALESCE(CAST(u.created_date_time AS TEXT), 'unknown')
    ELSE 'Last login more than 90 days ago: ' || l.last_login
  END AS detail
FROM src_azure_entra_users AS u
LEFT JOIN last_login AS l
  ON l.user_principal_name = u.user_principal_name
WHERE
  NOT u.user_principal_name IS NULL AND u.account_enabled = 1
