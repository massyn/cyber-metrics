---
metric_id: encryption_transit_tls
title: Data - Hosts serving HTTPS with a valid certificate (HTTP)
domain: Data
type: control
description: |
  Measures the percentage of monitored hosts that answer over HTTPS with a certificate the client trusts, so that data sent to them is encrypted in transit and the host is who it claims to be. Compliant means the host responded and the TLS connection was secure, and a host that did not respond, or failed certificate validation, is not compliant. Each host is assessed once, however many headers were collected for it.
slo: [0.95, 1.0]
weight: 0.6
controls: [NS-006]
tags: [http, tls, external-attack-surface]
---
SELECT
  host AS resource_id,
  CASE WHEN MAX(CASE WHEN ok = 1 AND secure = 1 THEN 1 ELSE 0 END) = 1 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN MAX(CASE WHEN ok = 1 AND secure = 1 THEN 1 ELSE 0 END) = 1 THEN 'HTTPS with a valid certificate'
    ELSE 'Not secure: ' || COALESCE(MAX(tls_error), MAX(error), 'no valid HTTPS response')
  END AS detail
FROM src_http_headers
WHERE
  TRIM(COALESCE(host, '')) <> ''
GROUP BY
  host
