---
metric_id: vendor_questionnaire_waiver_approver
title: Third Party - Waived questionnaire risks with a documented approver
domain: Third Party
type: control
description: |
  Measures the percentage of waived questionnaire-derived risks that record an approver, rather than only a justification from whoever created the waiver. A waiver with no approver is effectively self-signed risk acceptance, undermining the control the waiver process exists to enforce.
slo: [0.8, 1.0]
weight: 0.5
tags: [upguard, third-party, questionnaire, governance]
---
SELECT
  q.vendor_id || ':' || q.questionnaire_id || ':' || q.risk_id AS resource_id,
  CASE
    WHEN COALESCE(NULLIF(TRIM(json_extract_string(q.risk_waivers, '$[0].approved_by')), ''), '') != '' THEN 1
    ELSE 0
  END AS compliance,
  q.risk_name || ' - waived by ' || COALESCE(json_extract_string(q.risk_waivers, '$[0].created_by'), 'unknown') AS detail
FROM
  src_upguard_questionnaire_risks q
WHERE
  q.risk_waivers IS NOT NULL
  AND q.risk_waivers != '[]'
