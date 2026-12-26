---
metric_id: vendor_assessment_freshness
title: Third Party - Vendors assessed in the last 12 months
domain: Third Party
type: control
description: |
  The percentage of vendors with a security assessment in the last 12 months. A
  vendor that has not been reassessed may have changed its risk without anyone
  noticing.
how: |
  Measures vendors monitored in UpGuard. Compliant means the vendor was last
  assessed within 365 days.
slo: [0.8, 0.95]
weight: 0.5
controls: [TPR-001]
tags: [upguard, third-party, vendor-assessment]
---
SELECT
  v.vendor_id AS resource_id,
  CASE
    WHEN NOT v.last_assessed IS NULL
    AND date_diff('day', CAST(v.last_assessed AS DATE), CURRENT_DATE) <= 365
    THEN 1
    ELSE 0
  END AS compliance,
  v.vendor_name || ' - last assessed: ' || COALESCE(CAST(v.last_assessed AS VARCHAR), 'never') AS detail
FROM src_upguard_vendors AS v
WHERE
  v.monitored = '1'
