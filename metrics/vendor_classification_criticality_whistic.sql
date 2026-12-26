---
metric_id: vendor_classification_criticality
title: Third Party - Vendors classified by criticality
domain: Third Party
type: control
description: |
  The percentage of vendors with a criticality recorded. How closely a vendor is
  managed should follow how much damage it could do.
how: |
  Measures vendors in Whistic. Compliant means the vendor has a criticality
  assigned.
slo: [0.9, 0.95]
weight: 0.4
controls: [AM-003]
tags: [whistic, third-party, classification]
---
SELECT
  name AS resource_id,
  CASE WHEN TRIM(COALESCE(criticality, '')) <> '' THEN 1 ELSE 0 END AS compliance,
  CASE WHEN TRIM(COALESCE(criticality, '')) <> '' THEN 'Criticality ' || criticality ELSE 'No criticality assigned' END AS detail
FROM src_whistic_vendors
WHERE
  NOT name IS NULL
