---
metric_id: email_authentication_dmarc_enforced
title: Email - Domains enforcing a DMARC policy
domain: Email
type: control
description: |
  The percentage of domains with a DMARC policy of quarantine or reject, or that
  cannot receive email. A policy of none only reports spoofing and does nothing
  to stop it. A domain with no MX record is assumed not to send email and
  passes.
how: |
  Looks at every zone in Cloudflare. A domain with an MX record is compliant if
  the DMARC record at _dmarc sets p=quarantine or p=reject. A domain without an
  MX record passes.
slo: [0.8, 0.9]
weight: 0.6
controls: [NS-013]
tags: [cloudflare, email-authentication, dmarc-enforced]
---
SELECT
  z.name AS resource_id,
  CASE
    WHEN SUM(CASE WHEN r.type = 'MX' AND r.name = z.name THEN 1 ELSE 0 END) = 0 THEN 1
    WHEN SUM(CASE WHEN r.type = 'TXT' AND r.name = '_dmarc.' || z.name AND LOWER(r.content) ILIKE '%v=dmarc1%' AND (REPLACE(REPLACE(LOWER(r.content), ' ', ''), 'sp=', '') ILIKE '%p=reject%' OR REPLACE(REPLACE(LOWER(r.content), ' ', ''), 'sp=', '') ILIKE '%p=quarantine%') THEN 1 ELSE 0 END) > 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN SUM(CASE WHEN r.type = 'MX' AND r.name = z.name THEN 1 ELSE 0 END) = 0 THEN 'No MX record found, so no email is assumed'
    WHEN SUM(CASE WHEN r.type = 'TXT' AND r.name = '_dmarc.' || z.name AND LOWER(r.content) ILIKE '%v=dmarc1%' AND (REPLACE(REPLACE(LOWER(r.content), ' ', ''), 'sp=', '') ILIKE '%p=reject%' OR REPLACE(REPLACE(LOWER(r.content), ' ', ''), 'sp=', '') ILIKE '%p=quarantine%') THEN 1 ELSE 0 END) > 0 THEN 'DMARC policy is enforced'
    ELSE 'MX record found, but no enforcing DMARC policy'
  END AS detail
FROM src_cloudflare_zones AS z
LEFT JOIN src_cloudflare_dns_records AS r
  ON r.zone_id = z.id
GROUP BY
  z.name
