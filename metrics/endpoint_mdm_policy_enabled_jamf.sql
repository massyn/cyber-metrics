---
metric_id: endpoint_mdm_policy_enabled
title: Operations - Jamf policies actively enabled
domain: Operations
type: control
description: |
  Measures the percentage of configured Jamf computer management policies that are enabled. Jamf's catalog exposes no per-device compliance status, so policy enablement is used as the best available proxy for management hygiene - a large share of disabled policies suggests stale, abandoned, or incompletely rolled-out configuration rather than a deliberately maintained baseline. Assumption - "compliant" is read from the policy's own is_enabled flag; revisit if per-device policy-application data becomes available in posture.
slo: [0.8, 0.95]
weight: 0.3
controls: [CFG-002]
tags: [jamf, mdm, endpoint]
---
SELECT
  p.policy_id AS resource_id,
  CASE
    WHEN p.is_enabled = 1 THEN 1
    ELSE 0
  END AS compliance,
  COALESCE(p.policy_name, p.policy_id) || ' - ' || CASE WHEN p.is_enabled = 1 THEN 'enabled' ELSE 'disabled' END AS detail
FROM
  src_jamf_policies p
WHERE
  p.policy_id IS NOT NULL
