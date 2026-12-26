---
metric_id: vendor_risk_dual_source_critical
title: Third Party - Monitored vendors not flagged critical by both automated scan and questionnaire
domain: Third Party
type: risk
description: |
  Measures the percentage of UpGuard-monitored vendors that are not simultaneously flagged with an open critical risk from the automated external scan (tpr02's source) and an open critical/high risk from a questionnaire (tpr03's source). A vendor flagged by both independent signals is the highest-confidence risk in the portfolio.
slo: [0.9, 1.0]
weight: 0.25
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
    )
    AND EXISTS (
      SELECT 1
      FROM src_upguard_questionnaire_risks q
      WHERE CAST(q.vendor_id AS TEXT) = v.vendor_id
        AND q.risk_severity IN ('critical', 'high')
        AND q.in_remediation = 0
        AND (q.risk_waivers IS NULL OR q.risk_waivers = '[]')
    ) THEN 0
    ELSE 1
  END AS compliance,
  v.vendor_name || ' - automated critical: ' ||
    (SELECT COUNT(*)
     FROM src_upguard_vendor_risks r
     WHERE r.requested_primary_hostname = v.primary_hostname
       AND r.severity = 'critical') ||
    ', questionnaire critical/high open: ' ||
    (SELECT COUNT(*)
     FROM src_upguard_questionnaire_risks q
     WHERE CAST(q.vendor_id AS TEXT) = v.vendor_id
       AND q.risk_severity IN ('critical', 'high')
       AND q.in_remediation = 0
       AND (q.risk_waivers IS NULL OR q.risk_waivers = '[]')) AS detail
FROM
  src_upguard_vendors v
WHERE
  v.monitored = '1'
