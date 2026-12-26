---
metric_id: vendor_questionnaire_critical_risks
title: Third Party - Monitored vendors without an open critical/high questionnaire risk
domain: Third Party
type: risk
description: |
  Measures the percentage of UpGuard-monitored vendors with no open critical- or high-severity risk raised by a security questionnaire, that isn't already being remediated or covered by a documented waiver. Complements tpr02 (automated scan risk) with the human-assessed risk population, which the automated scanner cannot see.
slo: [0.9, 1.0]
weight: 0.5
controls: [TPR-001]
tags: [upguard, third-party, vendor-risk, questionnaire]
---
SELECT
  v.vendor_id AS resource_id,
  CASE
    WHEN EXISTS (
      SELECT 1
      FROM src_upguard_questionnaire_risks q
      WHERE CAST(q.vendor_id AS TEXT) = v.vendor_id
        AND q.risk_severity IN ('critical', 'high')
        AND q.in_remediation = 0
        AND (q.risk_waivers IS NULL OR q.risk_waivers = '[]')
    ) THEN 0
    ELSE 1
  END AS compliance,
  v.vendor_name || ' - ' ||
    (SELECT COUNT(*)
     FROM src_upguard_questionnaire_risks q
     WHERE CAST(q.vendor_id AS TEXT) = v.vendor_id
       AND q.risk_severity IN ('critical', 'high')
       AND q.in_remediation = 0
       AND (q.risk_waivers IS NULL OR q.risk_waivers = '[]')) ||
    ' open critical/high questionnaire risk(s)' AS detail
FROM
  src_upguard_vendors v
WHERE
  v.monitored = '1'
