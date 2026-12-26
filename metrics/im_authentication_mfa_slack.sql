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
tags: [slack, mfa, accounts]
how: |
  A password on its own is easily phished, reused or guessed, so an account without a second factor is the most likely route to an account takeover. Measures the percentage of active, non-bot Slack users that have two-factor authentication enabled.
---
SELECT
  LOWER(COALESCE(NULLIF(TRIM(email), ''), username, id)) AS resource_id,
  CASE WHEN has_2fa = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN has_2fa = 1 THEN 'Two-factor authentication enabled' ELSE 'Two-factor authentication not enabled' END AS detail
FROM src_slack_users
WHERE
  is_active = 1
  AND is_bot = 0
