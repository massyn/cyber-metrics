---
metric_id: ns_domains_with_dmarc
title: Email - Mail domains with DMARC configured
domain: Email
type: risk
description: |
  The percentage of domains with a DMARC record, or that cannot receive email. A
  domain with no MX record is assumed not to send email and passes.
how: |
  Find all DNS zones in DNSimple. For every zone with an MX record, check that a DMARC record is present at _dmarc. Zones without an MX record are assumed not to send email.
slo: [0.9, 0.95]
weight: 0.6
controls: [NS-013]
tags: [dnsimple, dmarc, dns]
---
SELECT
  zone AS resource_id,
  CASE
    WHEN count(*) FILTER (WHERE type = 'MX' AND name = '') = 0 THEN 1
    WHEN count(*) FILTER (WHERE type = 'TXT' AND name = '_dmarc' AND content ILIKE '%v=DMARC1%') > 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN count(*) FILTER (WHERE type = 'MX' AND name = '') = 0 THEN 'No MX record found - assumed no email'
    WHEN count(*) FILTER (WHERE type = 'TXT' AND name = '_dmarc' AND content ILIKE '%v=DMARC1%') > 0 THEN 'DMARC record found'
    ELSE 'MX record found, but no DMARC record'
  END AS detail
FROM src_dnsimple_zone_records
GROUP BY zone
