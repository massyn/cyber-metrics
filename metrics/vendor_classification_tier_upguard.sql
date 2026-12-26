---
metric_id: vendor_classification_tier
title: Third Party - Vendors classified by tier (UpGuard)
domain: Third Party
type: control
description: |
  How closely a vendor is managed should follow how much damage it could do, and that needs a recorded classification. Measures the percentage of vendors in UpGuard that have a tier assigned. Compliant means the vendor has a tier.
slo: [0.9, 0.95]
weight: 0.4
controls: [AM-003]
tags: [upguard, third-party, classification]
---
SELECT
  vendor_name AS resource_id,
  CASE WHEN TRIM(COALESCE(tier, '')) <> '' THEN 1 ELSE 0 END AS compliance,
  CASE WHEN TRIM(COALESCE(tier, '')) <> '' THEN 'Tier ' || tier ELSE 'No tier assigned' END AS detail
FROM src_upguard_vendors
WHERE
  NOT vendor_name IS NULL
