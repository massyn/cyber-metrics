---
metric_id: endpoint_threats_resolved
title: Endpoint - Threats resolved on devices
domain: Incident Response
type: control
description: |
  The percentage of devices or detections with no malware threat left to deal
  with. Malware still active on a device is an incident that has not been
  handled.
how: |
  Measures SentinelOne threats created in the last 90 days, one row per threat
  rather than per device. Compliant means the threat is resolved, or was
  detected in the last 7 days and is still within the time allowed.
slo: [0.9, 0.95]
weight: 0.6
controls: [IR-001]
tags: [sentinelone, edr, incident-response]
---
SELECT
  COALESCE(threat_name, 'Unnamed threat') || ' (' || threat_id || ')' AS resource_id,
  CASE
    WHEN UPPER(incident_status) = 'RESOLVED'
    THEN 1
    WHEN date_diff('day', CAST(created_at AS DATE), CURRENT_DATE) <= 7
    THEN 1
    ELSE 0
  END AS compliance,
  COALESCE(incident_status, 'unknown') || ', ' || CAST(date_diff('day', CAST(created_at AS DATE), CURRENT_DATE) AS TEXT) || ' days since detection' AS detail
FROM src_sentinelone_threats
WHERE
  NOT created_at IS NULL
  AND date_diff('day', CAST(created_at AS DATE), CURRENT_DATE) <= 90
