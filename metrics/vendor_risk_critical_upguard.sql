---
metric_id: vendor_risk_critical
title: Third Party - Monitored vendors without an open critical risk (UpGuard)
domain: Third Party
type: risk
description: |
  Measures the percentage of UpGuard-monitored vendors with no open critical-severity risk finding. A critical finding on a vendor's external surface is a strong signal of exploitable exposure that could be inherited through the relationship.
slo: [0.9, 1.0]
weight: 0.5
controls: [TPR-002]
tags: [upguard, third-party, vendor-risk]
---
SELECT
  v.vendor_id AS resource_id,
  CASE
    WHEN EXISTS (
      SELECT 1
      FROM src_upguard_vendor_risks r
      WHERE r.requested_primary_hostname = v.primary_hostname
        AND r.severity = 'critical'
    ) THEN 0
    ELSE 1
  END AS compliance,
  v.vendor_name || ' - ' ||
    (SELECT COUNT(*)
     FROM src_upguard_vendor_risks r
     WHERE r.requested_primary_hostname = v.primary_hostname
       AND r.severity = 'critical') || ' critical risk(s)' AS detail
FROM
  src_upguard_vendors v
WHERE
  v.monitored = '1'
