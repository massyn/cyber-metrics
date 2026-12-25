---
metric_id: governance_policy_reviewed
title: Governance - Policies reviewed in the last 12 months (Drata)
domain: Governance
type: control
description: |
  A policy that is not reviewed drifts away from how the organisation works and what it must comply with. Measures the policies recorded in Drata. Compliant means the policy was reviewed, or approved, in the last 365 days.
slo: [0.9, 1.0]
weight: 0.5
tags: [drata, policy, governance]
---
SELECT
  id AS resource_id,
  CASE WHEN date_diff('day', CAST(COALESCE(last_reviewed_at, approved_at) AS DATE), CURRENT_DATE) <= 365 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, id) || ' - last reviewed: ' || COALESCE(CAST(COALESCE(last_reviewed_at, approved_at) AS TEXT), 'never') AS detail
FROM src_drata_policies
WHERE
  id IS NOT NULL
