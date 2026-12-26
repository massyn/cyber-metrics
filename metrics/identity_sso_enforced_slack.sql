---
metric_id: identity_sso_enforced
title: Identity - Slack users that sign in with single sign-on (Slack)
domain: Identity
type: control
description: |
  Accounts that sign in with their own Slack password sit outside central account management, so a leaver or a password policy change in the identity provider does not reach them. Measures the percentage of active, non-bot Slack users that sign in with single sign-on. Compliant means Slack reports the user as using SSO.
slo: [0.95, 1.0]
weight: 0.6
controls: [IAM-001]
tags: [slack, sso, accounts]
---
SELECT
  LOWER(COALESCE(NULLIF(TRIM(email), ''), username, id)) AS resource_id,
  CASE WHEN has_sso = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN has_sso = 1 THEN 'Signs in with single sign-on' ELSE 'Does not use single sign-on' END AS detail
FROM src_slack_users
WHERE
  is_active = 1
  AND is_bot = 0
