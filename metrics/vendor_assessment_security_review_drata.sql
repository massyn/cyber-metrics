---
metric_id: vendor_assessment_security_review
title: Third Party - Vendors with a security review (Drata)
domain: Third Party
type: control
description: |
  A vendor is only as safe as the evidence that it has been looked at. Measures the percentage of vendors in Drata that have had a security review recorded. Compliant means Drata reports a security review.
slo: [0.9, 0.95]
weight: 0.5
controls: [TPR-001]
tags: [drata, third-party, vendor-assessment]
---
SELECT
  name AS resource_id,
  CASE WHEN has_security_review = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN has_security_review = 1 THEN 'Security review on record' ELSE 'No security review on record' END AS detail
FROM src_drata_vendors
WHERE
  NOT name IS NULL
