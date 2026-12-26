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
tags: [duo, mfa, accounts]
how: |
  A password on its own is easily phished, reused or guessed, so an account without a second factor is the most likely route to an account takeover. Measures the percentage of active Duo users that have enrolled a device or other authenticator.
---
SELECT
  LOWER(COALESCE(NULLIF(TRIM(email), ''), username)) AS resource_id,
  CASE WHEN is_enrolled = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN is_enrolled = 1 THEN 'Enrolled in Duo' ELSE 'Not enrolled in Duo' END AS detail
FROM src_duo_users
WHERE
  LOWER(status) = 'active'
