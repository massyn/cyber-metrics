---
metric_id: identity_mfa_enforced
title: Identity - MFA enforced
domain: Identity
type: control
description: |
  The percentage of users or applications where multi-factor authentication is
  required, not merely available. Where it is optional, a password alone may be
  enough to get in.
how: |
  Measures active Google Workspace users. Compliant means 2-step verification is
  enforced for the account.
slo: [0.95, 1.0]
weight: 0.7
controls: [IAM-002]
tags: [google-workspace, mfa, authentication]
---
SELECT
  primary_email AS resource_id,
  CASE WHEN is_enforced_in_2sv = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN is_enforced_in_2sv = 1 THEN '2-step verification enforced' ELSE '2-step verification not enforced' END AS detail
FROM src_google_workspace_users
WHERE
  suspended = 0
  AND archived = 0
