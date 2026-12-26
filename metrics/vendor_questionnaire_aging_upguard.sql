---
metric_id: vendor_questionnaire_aging
title: Third Party - Monitored vendors without a stale open critical questionnaire risk
domain: Third Party
type: control
description: |
  Measures the percentage of UpGuard-monitored vendors with no critical-severity questionnaire risk that has been open more than 90 days without remediation or a documented waiver. Flags risks that exist but nobody appears to be acting on, which raw severity counts alone would miss.
slo: [0.9, 1.0]
weight: 0.5
controls: [TPR-001]
tags: [upguard, third-party, questionnaire, remediation]
---
SELECT
  v.vendor_id AS resource_id,
  CASE
    WHEN EXISTS(
      SELECT
        1
      FROM src_upguard_questionnaire_risks AS q
      WHERE
        CAST(q.vendor_id AS TEXT) = v.vendor_id
        AND q.risk_severity = 'critical'
        AND q.in_remediation = 0
        AND (
          q.risk_waivers IS NULL OR q.risk_waivers = '[]'
        )
        AND date_diff('day', CAST(q.created_at AS DATE), CURRENT_DATE) > 90
    )
    THEN 0
    ELSE 1
  END AS compliance,
  v.vendor_name || ' - ' || (
    SELECT
      COUNT(*)
    FROM src_upguard_questionnaire_risks AS q
    WHERE
      CAST(q.vendor_id AS TEXT) = v.vendor_id
      AND q.risk_severity = 'critical'
      AND q.in_remediation = 0
      AND (
        q.risk_waivers IS NULL OR q.risk_waivers = '[]'
      )
      AND date_diff('day', CAST(q.created_at AS DATE), CURRENT_DATE) > 90
  ) || ' stale (>90d) open critical questionnaire risk(s)' AS detail
FROM src_upguard_vendors AS v
WHERE
  v.monitored = '1'
