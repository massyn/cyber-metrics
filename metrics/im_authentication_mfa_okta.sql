---
metric_id: im_authentication_mfa
title: Identity - Users with multi-factor authentication
domain: Identity
type: control
description: |
  The percentage of active user accounts with a second factor enrolled. A
  password on its own is easily phished, reused or guessed, so an account
  without a second factor is the most likely route to an account takeover.
how: |
  Find all active Okta users and their enrolled authentication factors. Users
  are considered compliant if they have at least one active multi-factor
  authentication factor.
slo: [0.9, 0.95]
weight: 0.5
controls: [IAM-002]
tags: [okta, mfa, accounts]
---
SELECT
  users.profile_login AS resource_id,
  CASE WHEN count(factors.id) > 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN count(factors.id) = 0 THEN 'No active MFA factor'
    ELSE 'Active MFA factors: ' || string_agg(DISTINCT factors.factor_type, ', ')
  END AS detail
FROM src_okta_users AS users
LEFT JOIN src_okta_user_factors AS factors
  ON factors.user_id = users.id
  AND factors.status = 'ACTIVE'
WHERE users.status = 'ACTIVE'
GROUP BY users.profile_login
