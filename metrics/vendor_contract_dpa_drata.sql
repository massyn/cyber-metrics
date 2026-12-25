---
metric_id: vendor_contract_dpa
title: Third Party - Vendors with a data processing agreement (Drata)
domain: Third Party
type: control
description: |
  A vendor that handles company data without a signed data processing agreement has no contractual duty to protect it. Measures the percentage of vendors in Drata that have a data processing agreement on record. Compliant means Drata reports a DPA.
slo: [0.9, 0.95]
weight: 0.5
tags: [drata, third-party, contracts]
---
SELECT
  name AS resource_id,
  CASE WHEN has_dpa = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN has_dpa = 1 THEN 'Data processing agreement on record' ELSE 'No data processing agreement on record' END AS detail
FROM src_drata_vendors
WHERE
  NOT name IS NULL
