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
  Measures active Okta users who hold an administrator role. Compliant means the
  user has at least one active authentication factor.
slo: [0.99, 1.0]
weight: 0.9
controls: [IAM-002]
tags: [okta, mfa, privileged-access]
---
SELECT
  u.profile_login AS resource_id,
  CASE WHEN COUNT(DISTINCT f.id) > 0 THEN 1 ELSE 0 END AS compliance,
  'Roles: ' || GROUP_CONCAT(DISTINCT r.label) || CASE
    WHEN COUNT(DISTINCT f.id) = 0 THEN ' - no active MFA factor'
    ELSE ' - active MFA factors: ' || GROUP_CONCAT(DISTINCT f.factor_type)
  END AS detail
FROM src_okta_users AS u
INNER JOIN src_okta_user_roles AS r
  ON r.user_id = u.id
LEFT JOIN src_okta_user_factors AS f
  ON f.user_id = u.id
  AND f.status = 'ACTIVE'
WHERE
  u.status = 'ACTIVE'
GROUP BY
  u.profile_login
