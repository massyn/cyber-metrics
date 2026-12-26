---
metric_id: im_authentication_mfa
title: Identity - Users with multi-factor authentication
domain: Identity
type: control
description: |
  The percentage of active user accounts with a second factor enrolled. A
  password on its own is easily phished, reused or guessed, so an account
  without a second factor is the most likely route to an account takeover.
slo: [0.9, 0.95]
weight: 0.5
controls: [IAM-002]
tags: [google_workspace, mfa, accounts]
how: |
  A password on its own is easily phished, reused or guessed, so an account without a second factor is the most likely route to an account takeover. Measures the percentage of active Google Workspace users (not suspended or archived) enrolled in 2-step verification.
---
SELECT
  primary_email AS resource_id,
  CASE WHEN is_enrolled_in_2sv = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN is_enrolled_in_2sv = 1 THEN 'Enrolled in 2-step verification' ELSE 'Not enrolled in 2-step verification' END AS detail
FROM src_google_workspace_users
WHERE
  suspended = 0
  AND archived = 0
