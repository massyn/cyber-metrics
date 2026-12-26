---
metric_id: application_webapp_headers
title: Application - Web hosts sending browser security headers (HTTP)
domain: Application
type: control
description: |
  Browser security headers limit script injection, content type confusion and clickjacking. Measures monitored hosts that answered. Compliant means the response carries a Content-Security-Policy, X-Content-Type-Options, and protection against framing (X-Frame-Options or a frame-ancestors directive).
slo: [0.8, 0.95]
weight: 0.4
controls: [CFG-002]
tags: [http, web, external-attack-surface]
---
SELECT
  host AS resource_id,
  CASE WHEN MAX(CASE WHEN LOWER(header_name) = 'content-security-policy' THEN 1 ELSE 0 END) = 1 AND MAX(CASE WHEN LOWER(header_name) = 'x-content-type-options' THEN 1 ELSE 0 END) = 1 AND MAX(CASE WHEN LOWER(header_name) = 'x-frame-options' OR (LOWER(header_name) = 'content-security-policy' AND LOWER(header_value) ILIKE '%frame-ancestors%') THEN 1 ELSE 0 END) = 1 THEN 1 ELSE 0 END AS compliance,
  'Content-Security-Policy: ' || CASE WHEN MAX(CASE WHEN LOWER(header_name) = 'content-security-policy' THEN 1 ELSE 0 END) = 1 THEN 'yes' ELSE 'no' END
    || ', X-Content-Type-Options: ' || CASE WHEN MAX(CASE WHEN LOWER(header_name) = 'x-content-type-options' THEN 1 ELSE 0 END) = 1 THEN 'yes' ELSE 'no' END
    || ', frame protection: ' || CASE WHEN MAX(CASE WHEN LOWER(header_name) = 'x-frame-options' OR (LOWER(header_name) = 'content-security-policy' AND LOWER(header_value) ILIKE '%frame-ancestors%') THEN 1 ELSE 0 END) = 1 THEN 'yes' ELSE 'no' END AS detail
FROM src_http_headers
WHERE
  TRIM(COALESCE(host, '')) <> ''
  AND ok = 1
GROUP BY
  host
