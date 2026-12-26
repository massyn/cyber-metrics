---
metric_id: identity_account_correlated
title: Identity - Accounts linked to a known identity (SailPoint)
domain: Identity
type: control
description: |
  An account that belongs to nobody has no owner to answer for it, review it or remove it. Measures the percentage of enabled SailPoint accounts that are correlated to an identity. Compliant means the account is linked to a person or other known identity. Service and system accounts are included, so an uncorrelated one is one that has no recorded owner.
slo: [0.95, 0.99]
weight: 0.6
controls: [IAM-006]
tags: [sailpoint, accounts, inventory]
---
SELECT
  COALESCE(source_id, 'unknown source') || '/' || COALESCE(native_identity, name, id) AS resource_id,
  CASE WHEN uncorrelated = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN uncorrelated = 0 THEN 'Linked to identity ' || COALESCE(identity_id, 'unknown')
    ELSE 'No identity linked to account ' || COALESCE(name, native_identity, id)
  END AS detail
FROM src_sailpoint_accounts
WHERE
  disabled = 0
