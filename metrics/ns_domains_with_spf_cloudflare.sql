---
metric_id: ns_domains_with_spf
title: Email - Mail domains with SPF configured
domain: Email
type: risk
description: |
  The percentage of domains with an SPF record, or that cannot receive email.
  SPF lists the servers allowed to send for the domain. A domain with no MX
  record is assumed not to send email and passes.
how: |
  Find all DNS zones in Cloudflare. For every zone with an MX record, check that an SPF record has been created. Zones without an MX record are assumed not to send email.
slo: [0.95, 0.99]
weight: 0.5
controls: [NS-013]
tags: [cloudflare, spf, dns]
---
SELECT
  zones.name AS resource_id,
  CASE
    WHEN count(records.id) FILTER (WHERE records.type = 'MX' AND records.name = zones.name) = 0 THEN 1
    WHEN count(records.id) FILTER (WHERE records.type = 'TXT' AND records.name = zones.name AND records.content ILIKE '%v=spf1%') > 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN count(records.id) FILTER (WHERE records.type = 'MX' AND records.name = zones.name) = 0 THEN 'No MX record found - assumed no email'
    WHEN count(records.id) FILTER (WHERE records.type = 'TXT' AND records.name = zones.name AND records.content ILIKE '%v=spf1%') > 0 THEN 'SPF record found'
    ELSE 'MX record found, but no SPF record'
  END AS detail
FROM src_cloudflare_zones AS zones
LEFT JOIN src_cloudflare_dns_records AS records ON records.zone_id = zones.id
GROUP BY zones.name
