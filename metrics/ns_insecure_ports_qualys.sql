---
metric_id: ns_insecure_ports
title: Network - External endpoints without insecure ports exposed
domain: Network
type: risk
description: |
  The percentage of endpoints that expose no insecure port, such as Telnet or
  FTP. These services send data or sign-ins with little or no protection.
slo: [0.9, 0.95]
weight: 0.5
controls: [NS-005]
tags: [qualys, attack-surface]
how: |
  FTP, Telnet, TFTP, the r-services and VNC send data or sign-ins with little or no protection. Measures hosts for which Qualys reports open ports. Compliant means none of TCP or UDP ports 21, 23, 69, 512, 513, 514 (TCP) or 5900 is open. A host with no port data is not assessed.
---
SELECT
  LOWER(TRIM(asset_name)) AS resource_id,
  CASE WHEN COUNT(CASE WHEN port IN (21, 23, 69, 512, 513, 5900) OR (port = 514 AND UPPER(protocol) = 'TCP') THEN 1 END) = 0 THEN 1 ELSE 0 END AS compliance,
  CAST(COUNT(CASE WHEN port IN (21, 23, 69, 512, 513, 5900) OR (port = 514 AND UPPER(protocol) = 'TCP') THEN 1 END) AS TEXT) || ' insecure service(s) listening' AS detail
FROM src_qualys_assets_open_ports
WHERE
  TRIM(COALESCE(asset_name, '')) <> ''
GROUP BY
  LOWER(TRIM(asset_name))
