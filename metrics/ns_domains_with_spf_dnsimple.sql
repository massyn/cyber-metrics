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
  Find all DNS zones in DNSimple. For every zone with an MX record, check that an SPF record has been created. Zones without an MX record are assumed not to send email.
slo: [0.95, 0.99]
weight: 0.5
controls: [NS-013]
tags: [dnsimple, spf, dns]
---
SELECT
  zone AS resource_id,
  CASE
    WHEN count(*) FILTER (WHERE type = 'MX' AND name = '') = 0 THEN 1
    WHEN count(*) FILTER (WHERE type = 'TXT' AND name = '' AND content ILIKE '%v=spf1%') > 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN count(*) FILTER (WHERE type = 'MX' AND name = '') = 0 THEN 'No MX record found - assumed no email'
    WHEN count(*) FILTER (WHERE type = 'TXT' AND name = '' AND content ILIKE '%v=spf1%') > 0 THEN 'SPF record found'
    ELSE 'MX record found, but no SPF record'
  END AS detail
FROM src_dnsimple_zone_records
GROUP BY zone
