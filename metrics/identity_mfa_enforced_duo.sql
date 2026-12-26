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
  Measures Duo integrations that sign users in, leaving out the Admin and
  Accounts API integrations. Compliant means the new user policy requires
  enrolment or denies access.
slo: [0.95, 1.0]
weight: 0.7
controls: [IAM-002]
tags: [duo, mfa, access-control]
---
SELECT
  integration_key AS resource_id,
  CASE WHEN LOWER(enroll_policy) IN ('enroll', 'deny') THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, integration_key) || ' - new user policy: ' || enroll_policy AS detail
FROM src_duo_integrations
WHERE
  integration_key IS NOT NULL
  AND TRIM(COALESCE(enroll_policy, '')) <> ''
  AND LOWER(COALESCE(type, '')) NOT IN ('adminapi', 'accountsapi')
