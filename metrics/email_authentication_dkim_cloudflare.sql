---
metric_id: email_authentication_dkim
title: Email - Domains with DKIM configured
domain: Email
type: control
description: |
  The percentage of domains that publish a DKIM key, or cannot receive email.
  DKIM lets receivers check that a message was signed by the domain and not
  altered on the way. A domain with no MX record is assumed not to send email
  and passes.
how: |
  Looks at every zone in Cloudflare. A domain with an MX record is compliant if
  a TXT or CNAME record exists under _domainkey. A domain without an MX record
  passes.
slo: [0.9, 0.95]
weight: 0.5
controls: [NS-013]
tags: [cloudflare, email-authentication, dkim]
---
SELECT
  z.name AS resource_id,
  CASE
    WHEN SUM(CASE WHEN r.type = 'MX' AND r.name = z.name THEN 1 ELSE 0 END) = 0 THEN 1
    WHEN SUM(CASE WHEN r.type IN ('TXT', 'CNAME') AND r.name ILIKE '%._domainkey.' || z.name THEN 1 ELSE 0 END) > 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN SUM(CASE WHEN r.type = 'MX' AND r.name = z.name THEN 1 ELSE 0 END) = 0 THEN 'No MX record found, so no email is assumed'
    WHEN SUM(CASE WHEN r.type IN ('TXT', 'CNAME') AND r.name ILIKE '%._domainkey.' || z.name THEN 1 ELSE 0 END) > 0 THEN 'DKIM record found'
    ELSE 'MX record found, but no DKIM record'
  END AS detail
FROM src_cloudflare_zones AS z
LEFT JOIN src_cloudflare_dns_records AS r
  ON r.zone_id = z.id
GROUP BY
  z.name
