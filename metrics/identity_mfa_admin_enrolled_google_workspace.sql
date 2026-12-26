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
  Measures active Google Workspace super administrators and delegated
  administrators. Compliant means the account is enrolled in 2-step
  verification.
slo: [0.99, 1.0]
weight: 0.9
controls: [IAM-002]
tags: [google-workspace, mfa, privileged-access]
---
SELECT
  primary_email AS resource_id,
  CASE WHEN is_enrolled_in_2sv = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN is_enrolled_in_2sv = 1 THEN 'Administrator enrolled in 2-step verification' ELSE 'Administrator not enrolled in 2-step verification' END AS detail
FROM src_google_workspace_users
WHERE
  suspended = 0
  AND archived = 0
  AND (is_admin = 1 OR is_delegated_admin = 1)
