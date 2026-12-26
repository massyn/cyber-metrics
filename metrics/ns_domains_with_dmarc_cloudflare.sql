---
metric_id: ns_domains_with_dmarc
title: Email - Mail domains with DMARC configured
domain: Email
type: risk
description: |
  The percentage of domains with a DMARC record, or that cannot receive email. A
  domain with no MX record is assumed not to send email and passes.
how: |
  Find all DNS zones in Cloudflare. For every zone with an MX record, check that a DMARC record is present at _dmarc. Zones without an MX record are assumed not to send email.
slo: [0.9, 0.95]
weight: 0.6
controls: [NS-013]
tags: [cloudflare, dmarc, dns]
---
SELECT
  zones.name AS resource_id,
  CASE
    WHEN count(records.id) FILTER (WHERE records.type = 'MX' AND records.name = zones.name) = 0 THEN 1
    WHEN count(records.id) FILTER (WHERE records.type = 'TXT' AND records.name = '_dmarc.' || zones.name AND records.content ILIKE '%v=DMARC1%') > 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN count(records.id) FILTER (WHERE records.type = 'MX' AND records.name = zones.name) = 0 THEN 'No MX record found - assumed no email'
    WHEN count(records.id) FILTER (WHERE records.type = 'TXT' AND records.name = '_dmarc.' || zones.name AND records.content ILIKE '%v=DMARC1%') > 0 THEN 'DMARC record found'
    ELSE 'MX record found, but no DMARC record'
  END AS detail
FROM src_cloudflare_zones AS zones
LEFT JOIN src_cloudflare_dns_records AS records ON records.zone_id = zones.id
GROUP BY zones.name
