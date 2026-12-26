---
metric_id: vendor_questionnaire_remediation
title: Third Party - Open questionnaire risks actively in remediation
domain: Third Party
type: control
description: |
  Measures the percentage of currently open (non-waived) questionnaire-derived risk findings that are marked as actively being remediated. This is a process/hygiene signal distinct from tpr03 - it asks whether known risks are being worked, not just how many exist.
slo: [0.5, 0.9]
weight: 0.5
controls: [TPR-001]
tags: [upguard, third-party, questionnaire, remediation]
---
SELECT
  q.vendor_id || ':' || q.questionnaire_id || ':' || q.risk_id AS resource_id,
  CASE
    WHEN q.in_remediation = 1 THEN 1
    ELSE 0
  END AS compliance,
  q.risk_name || ' (' || q.risk_severity || ') - vendor ' || q.vendor_id AS detail
FROM
  src_upguard_questionnaire_risks q
WHERE
  (q.risk_waivers IS NULL OR q.risk_waivers = '[]')
