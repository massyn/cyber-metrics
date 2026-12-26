---
metric_id: ns_waf
title: Network - External endpoints protected by a WAF (Cloudflare)
domain: Network
type: control
description: |
  The metric measures the proportion of external-facing endpoints shielded by a Web Application Firewall (WAF), highlighting an organization's ability to prevent unauthorized access, mitigate threats like SQL injection and cross-site scripting, and safeguard critical systems from cyberattacks, making it a key indicator of external-facing application security.
how: |
  Find all DNS records in Cloudflare that can be proxied (A, AAAA and CNAME
  records for web endpoints). Records are considered compliant if they are
  proxied through Cloudflare, which places Cloudflare's WAF in front of the
  endpoint.
slo: [0.9, 0.95]
weight: 0.5
controls: [NS-008, NS-009]
tags: [cloudflare, waf, attack-surface]
---
SELECT
  name || ' (' || type || ')' AS resource_id,
  CASE WHEN proxied THEN 1 ELSE 0 END AS compliance,
  CASE WHEN proxied THEN 'Proxied through Cloudflare' ELSE type || ' record is DNS only, not proxied through Cloudflare' END AS detail
FROM src_cloudflare_dns_records
WHERE proxiable
