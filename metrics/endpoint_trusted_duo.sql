---
metric_id: endpoint_trusted
title: Endpoint - Endpoints trusted for access to applications (Duo)
domain: Endpoint
type: control
description: |
  Measures the percentage of endpoints seen by Duo in the last 30 days that Duo can vouch for as managed and healthy before they are allowed to reach applications. An endpoint that is not trusted gives corporate resources to a device nobody controls. Compliant means Duo reports the endpoint as trusted. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.
slo: [0.9, 0.95]
weight: 0.6
controls: [IAM-003]
tags: [duo, device-trust, remote-access]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(computer_name)) AS key,
    computer_name AS name,
    trusted_endpoint,
    last_updated,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(computer_name))
      ORDER BY CASE WHEN last_updated IS NULL THEN 1 ELSE 0 END, last_updated DESC
    ) AS rn
  FROM src_duo_endpoints
  WHERE
    TRIM(COALESCE(computer_name, '')) <> '' AND date_diff('day', CAST(last_updated AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN LOWER(trusted_endpoint) = 'trusted' THEN 1 ELSE 0 END AS compliance,
  'Trusted endpoint: ' || COALESCE(trusted_endpoint, 'not reported') AS detail
FROM ranked
WHERE
  rn = 1
