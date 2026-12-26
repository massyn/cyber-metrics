---
metric_id: encryption_transit_hsts
title: Data - Hosts that enforce HTTPS with HSTS (HTTP)
domain: Data
type: control
description: |
  Measures the percentage of monitored hosts that answered and send the Strict-Transport-Security header, which tells browsers to use HTTPS only and defeats downgrade and interception attacks on later visits. Compliant means the response carries the header. A host that did not respond is not assessed. Each host is assessed once, however many headers were collected for it.
slo: [0.9, 0.95]
weight: 0.4
controls: [NS-005]
tags: [http, hsts, external-attack-surface]
---
SELECT
  host AS resource_id,
  MAX(CASE WHEN LOWER(header_name) = 'strict-transport-security' THEN 1 ELSE 0 END) AS compliance,
  CASE
    WHEN MAX(CASE WHEN LOWER(header_name) = 'strict-transport-security' THEN 1 ELSE 0 END) = 1
    THEN 'Strict-Transport-Security: ' || COALESCE(MAX(CASE WHEN LOWER(header_name) = 'strict-transport-security' THEN header_value END), '')
    ELSE 'No Strict-Transport-Security header'
  END AS detail
FROM src_http_headers
WHERE
  TRIM(COALESCE(host, '')) <> ''
  AND ok = 1
GROUP BY
  host
