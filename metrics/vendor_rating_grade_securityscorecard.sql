---
metric_id: vendor_rating_grade
title: Third Party - Vendors rated A or B (SecurityScorecard)
domain: Third Party
type: control
description: |
  An externally observed security rating shows how a vendor looks to an attacker, between formal assessments. Measures the percentage of companies in SecurityScorecard portfolios that hold a grade of A or B. Compliant means the grade is A or B, and a C, D or F is not.
slo: [0.8, 0.9]
weight: 0.5
controls: [TPR-002]
tags: [securityscorecard, third-party, vendor-risk]
---
SELECT
  domain AS resource_id,
  CASE WHEN UPPER(grade) IN ('A', 'B') THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, domain) || ' - grade ' || COALESCE(grade, 'not rated') || ', score ' || COALESCE(CAST(score AS TEXT), 'unknown') AS detail
FROM src_securityscorecard_portfolio_companies
WHERE
  NOT domain IS NULL
