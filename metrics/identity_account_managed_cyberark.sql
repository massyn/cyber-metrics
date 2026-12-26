---
metric_id: identity_account_managed
title: Identity - Privileged accounts under automatic management (CyberArk)
domain: Identity
type: performance
description: |
  A privileged account whose password nobody rotates keeps the same secret for as long as it exists, so anyone who has ever seen it can use it. Measures the percentage of privileged accounts held in CyberArk that have automatic password management switched on. Compliant means automatic management is enabled.
slo: [0.9, 0.95]
weight: 0.7
controls: [IAM-005, IAM-007]
tags: [cyberark, accounts, privileged-access]
---
SELECT
  COALESCE(safe_name, 'unknown safe') || '/' || COALESCE(name, user_name || '@' || address, id) AS resource_id,
  CASE WHEN automatic_management_enabled = 1 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN automatic_management_enabled = 1 THEN 'Automatic management enabled'
    ELSE 'Managed manually' || COALESCE(': ' || manual_management_reason, '')
  END AS detail
FROM src_cyberark_accounts
