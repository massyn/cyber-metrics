---
metric_id: endpoint_risk_low
title: Operations - MDE devices at low or no risk
domain: Operations
type: risk
description: |
  Measures the percentage of active Microsoft Defender for Endpoint devices reporting a risk score of "Low" or "None". A high or medium risk score indicates unresolved active alerts or vulnerable software on the device, which represents an unmanaged exposure if left unaddressed. MDE holds no serial number, so devices are identified by hostname, and a hostname with several records is assessed on the most recently seen one.
slo: [0.9, 0.95]
weight: 0.5
controls: [IR-001]
tags: [mde, edr, endpoint]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(m.device_name)) AS hostname,
    m.risk_score,
    m.health_status,
    ROW_NUMBER() OVER (PARTITION BY LOWER(TRIM(m.device_name)) ORDER BY m.last_seen DESC) AS rn
  FROM src_mde_machines AS m
  WHERE
    TRIM(COALESCE(m.device_name, '')) <> ''
)
SELECT
  hostname AS resource_id,
  CASE
    WHEN risk_score IN ('Low', 'None', 'Informational') THEN 1
    ELSE 0
  END AS compliance,
  hostname || ' - risk: ' || COALESCE(risk_score, 'Unknown')
    || ', health: ' || COALESCE(health_status, 'Unknown') AS detail
FROM ranked
WHERE
  rn = 1
  AND health_status = 'Active'
