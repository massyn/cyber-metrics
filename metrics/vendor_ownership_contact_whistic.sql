---
metric_id: vendor_ownership_contact
title: Third Party - Vendors with a named internal contact (Whistic)
domain: Third Party
type: control
description: |
  A vendor nobody owns is not reviewed, renewed or removed. Measures active vendors in Whistic. Compliant means at least one internal contact is recorded against the vendor.
slo: [0.9, 0.95]
weight: 0.4
controls: [AM-002]
tags: [whistic, third-party, accountability]
---
SELECT
  name AS resource_id,
  MAX(CASE WHEN COALESCE(CAST(internal_contacts AS TEXT), '') NOT IN ('', '[]', 'null') THEN 1 ELSE 0 END) AS compliance,
  CASE
    WHEN MAX(CASE WHEN COALESCE(CAST(internal_contacts AS TEXT), '') NOT IN ('', '[]', 'null') THEN 1 ELSE 0 END) = 1 THEN 'Internal contact recorded'
    ELSE 'No internal contact'
  END AS detail
FROM src_whistic_vendor_details
WHERE
  UPPER(status) = 'ACTIVE'
  AND name IS NOT NULL
GROUP BY
  name
