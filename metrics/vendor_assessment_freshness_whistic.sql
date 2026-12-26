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
  Measures vendors in Whistic. Compliant means an approved or completed
  assessment was updated within 365 days.
slo: [0.8, 0.95]
weight: 0.5
controls: [TPR-001]
tags: [whistic, third-party, vendor-assessment]
---
SELECT
  v.identifier AS resource_id,
  CASE
    WHEN NOT a.last_assessed IS NULL
    AND date_diff('day', CAST(a.last_assessed AS DATE), CURRENT_DATE) <= 365
    THEN 1
    ELSE 0
  END AS compliance,
  v.name || ' - last assessed: ' || COALESCE(CAST(a.last_assessed AS VARCHAR), 'never') AS detail
FROM src_whistic_vendors AS v
LEFT JOIN (
  SELECT
    vendor_identifier,
    MAX(updated_date) AS last_assessed
  FROM src_whistic_assessments
  WHERE
    status IN ('APPROVED', 'COMPLETED')
  GROUP BY
    vendor_identifier
) AS a
  ON a.vendor_identifier = v.identifier
