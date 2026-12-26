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
  Measures the percentage of active Google Workspace accounts that were created,
  or signed in, within the last 90 days. An account that has never signed in is
  judged on its creation date.
slo: [0.9, 0.95]
weight: 0.8
controls: [IAM-006]
tags: [google-workspace, accounts, joiners-movers-leavers]
---
SELECT
  primary_email AS resource_id,
  CASE
    WHEN date_diff('day', CAST(creation_time AS DATE), CURRENT_DATE) < 90 THEN 1
    WHEN date_diff('day', CAST(COALESCE(last_login_time, creation_time) AS DATE), CURRENT_DATE) < 90 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN date_diff('day', CAST(creation_time AS DATE), CURRENT_DATE) < 90 THEN 'New account created in the last 90 days: ' || CAST(creation_time AS TEXT)
    WHEN last_login_time IS NULL THEN 'Never signed in, so the creation date is used: ' || CAST(creation_time AS TEXT)
    WHEN date_diff('day', CAST(last_login_time AS DATE), CURRENT_DATE) < 90 THEN 'Last sign in within 90 days: ' || CAST(last_login_time AS TEXT)
    ELSE 'Last sign in more than 90 days ago: ' || CAST(last_login_time AS TEXT)
  END AS detail
FROM src_google_workspace_users
WHERE
  suspended = 0
  AND archived = 0
