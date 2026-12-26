---
metric_id: identity_mfa_admin_enrolled
title: Identity - Administrators enrolled in MFA
domain: Identity
type: control
description: |
  The percentage of administrator accounts enrolled in multi-factor
  authentication. An administrator is the highest value target, and a stolen
  password alone must not be enough.
how: |
  Measures active Slack administrators and owners, excluding bots. Compliant
  means two-factor authentication is enabled.
slo: [0.99, 1.0]
weight: 0.9
controls: [IAM-002]
tags: [slack, mfa, privileged-access]
---
SELECT
  LOWER(COALESCE(NULLIF(TRIM(email), ''), username, id)) AS resource_id,
  CASE WHEN has_2fa = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN has_2fa = 1 THEN 'Administrator with two-factor authentication' ELSE 'Administrator without two-factor authentication' END AS detail
FROM src_slack_users
WHERE
  is_active = 1
  AND is_bot = 0
  AND (is_admin = 1 OR is_owner = 1)
