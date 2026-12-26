---
metric_id: vendor_risk_residual_high
title: Third Party - Vendors without a high residual risk (Whistic)
domain: Third Party
type: risk
description: |
  Measures the percentage of risk-rated Whistic vendors whose residual risk, the risk left after the vendor's controls are taken into account, is below High. A vendor still rated High has an exposure that has not been reduced to an acceptable level. Vendors with no residual risk rating yet are not in scope, since they have not been assessed.
slo: [0.9, 1.0]
weight: 0.5
controls: [TPR-001]
tags: [whistic, third-party, vendor-risk]
---
SELECT
  v.identifier AS resource_id,
  CASE
    WHEN v.residual_risk = 'High Risk'
    THEN 0
    ELSE 1
  END AS compliance,
  v.name || ' - residual risk: ' || v.residual_risk AS detail
FROM src_whistic_vendors AS v
WHERE
  NOT v.residual_risk IS NULL
