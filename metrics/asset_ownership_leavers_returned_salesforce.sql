---
metric_id: asset_ownership_leavers_returned
title: Assets - Leaver laptops returned or disposed of (Salesforce)
domain: Assets
type: control
description: |
  A laptop still held by someone who has left carries company data outside its control. Measures active laptop records in Salesforce assigned to a person whose employment ended more than 14 days ago. Compliant means the asset status records a return or disposal (In Office, To Be Given To Compnow, Disposed to Compnow, To Be Auctioned, Donated or End of Life Team Member Donation). Any other status, or none, is not compliant. A laptop already unlinked from the person is not assessed.
slo: [0.9, 0.95]
weight: 0.5
controls: [AM-007]
tags: [salesforce, asset-inventory, joiner-leaver]
---
SELECT
  COALESCE(NULLIF(UPPER(TRIM(a.serial_number__c)), ''), a.id) AS resource_id,
  MIN(CASE WHEN a.status__c IN ('In Office', 'To Be Given To Compnow', 'Disposed to Compnow', 'To Be Auctioned', 'Donated', 'End of Life Team Member Donation') THEN 1 ELSE 0 END) AS compliance,
  MAX(COALESCE(p.name, p.id)) || ' - status: ' || MAX(COALESCE(a.status__c, 'not recorded')) AS detail
FROM src_salesforce_fixed_asset__c AS a
INNER JOIN src_salesforce_krow__project_resources__c AS p
  ON p.id = a.project_resource__c
WHERE
  a.type__c = 'Laptop'
  AND a.active__c = 1
  AND p.employment_end_date__c IS NOT NULL
  AND date_diff('day', CAST(p.employment_end_date__c AS DATE), CURRENT_DATE) > 14
GROUP BY
  COALESCE(NULLIF(UPPER(TRIM(a.serial_number__c)), ''), a.id)
