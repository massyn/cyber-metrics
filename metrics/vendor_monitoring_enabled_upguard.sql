---
metric_id: vendor_monitoring_enabled
title: Third Party - Vendors under continuous monitoring (UpGuard)
domain: Third Party
type: control
description: |
  A vendor's security posture changes between assessments, so one that is not monitored can degrade without anyone noticing. Measures the percentage of vendors in UpGuard that are monitored. Compliant means monitoring is switched on for the vendor.
slo: [0.9, 0.95]
weight: 0.5
controls: [TPR-002]
tags: [upguard, third-party, monitoring]
---
SELECT
  vendor_name AS resource_id,
  CASE WHEN monitored = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN monitored = 1 THEN 'Monitored' ELSE 'Not monitored' END AS detail
FROM src_upguard_vendors
WHERE
  NOT vendor_name IS NULL
