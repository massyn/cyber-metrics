---
metric_id: asset_ownership_staff
title: Identity - Active staff with an assigned fixed asset on record
domain: Identity
type: control
description: |
  Measures the percentage of currently active project resources (staff) in Salesforce with at least one fixed asset recorded against them. An active person with no asset on record is either an accountability gap (an issued device that was never logged) or a provisioning gap - both are asset-register hygiene risks. Assumption - "assigned" is treated as any linked fixed_asset__c row, regardless of its status__c value; revisit if a specific in-use/returned status distinction is wanted.
slo: [0.85, 0.95]
weight: 0.4
controls: [AM-002]
tags: [salesforce, asset-inventory, accountability]
---
SELECT
  pr.id AS resource_id,
  CASE
    WHEN COUNT(a.id) > 0 THEN 1
    ELSE 0
  END AS compliance,
  COALESCE(pr.name, pr.id) || ' - ' || COUNT(a.id) || ' asset(s)' AS detail
FROM
  src_salesforce_krow__project_resources__c pr
LEFT JOIN
  src_salesforce_fixed_asset__c a ON a.project_resource__c = pr.id
WHERE
  pr.krow__active__c = 1
  AND pr.employment_end_date__c IS NULL
GROUP BY
  pr.id, pr.name
