---
metric_id: application_webapp_scanned
title: Application - Web applications scanned for vulnerabilities (Qualys)
domain: Application
type: control
description: |
  A web application that is never scanned is never tested for the flaws attackers look for first, such as injection and cross-site scripting. Measures the percentage of web applications registered in Qualys that have been scanned. Compliant means Qualys reports the application as scanned.
slo: [0.9, 0.95]
weight: 0.5
controls: [VM-003]
tags: [qualys, dast, web-application]
---
SELECT
  COALESCE(name, url, webapp_id) AS resource_id,
  CASE WHEN is_scanned = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN is_scanned = 1 THEN 'Scanned' ELSE 'Never scanned' END AS detail
FROM src_qualys_webapps
