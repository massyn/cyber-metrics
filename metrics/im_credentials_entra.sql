---
metric_id: im_credentials
title: Identity - Accounts with passwords rotated on time
domain: Identity
type: control
description: |
  The percentage of active accounts whose password has been changed, or whose
  account was created, within the last 365 days. An old password has had longer
  to be exposed or reused.
slo: [0.98, 0.99]
weight: 0.8
controls: [IAM-005]
tags: [entra, passwords, accounts]
how: |
  Measures enabled Entra ID accounts. Compliant means the password was changed,
  or the account was created, within the last 365 days.
---
SELECT
  user_principal_name AS resource_id,
  CASE
    WHEN date_diff('day', CAST(created_date_time AS DATE), CURRENT_DATE) < 365
    THEN 1
    WHEN date_diff('day', CAST(last_password_change_date_time AS DATE), CURRENT_DATE) < 365
    THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN date_diff('day', CAST(created_date_time AS DATE), CURRENT_DATE) < 365
    THEN 'New account created in the last 365 days: ' || created_date_time
    WHEN date_diff('day', CAST(last_password_change_date_time AS DATE), CURRENT_DATE) < 365
    THEN 'Password changed within the last 365 days: ' || last_password_change_date_time
    ELSE 'Password changed more than 365 days ago: ' || last_password_change_date_time
  END AS detail
FROM src_azure_entra_users
WHERE
  NOT user_principal_name IS NULL AND account_enabled = 1
