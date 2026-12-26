---
metric_id: identity_token_expiring
title: Identity - Access tokens that expire and are in use (JFrog)
domain: Identity
type: control
description: |
  A token that never expires, or that nobody uses, is a standing way in that is easily forgotten. Measures access tokens in JFrog that have not already expired. Compliant means the token has an expiry date and was used, or issued, in the last 90 days.
slo: [0.9, 0.95]
weight: 0.5
controls: [IAM-005]
tags: [jfrog, tokens, access-control]
---
SELECT
  token_id AS resource_id,
  CASE WHEN expiry IS NOT NULL AND date_diff('day', CAST(COALESCE(last_used, issued_at) AS DATE), CURRENT_DATE) <= 90 THEN 1 ELSE 0 END AS compliance,
  COALESCE(subject, token_id) || CASE
    WHEN expiry IS NULL THEN ' - never expires'
    WHEN date_diff('day', CAST(COALESCE(last_used, issued_at) AS DATE), CURRENT_DATE) <= 90 THEN ' - expires and in use'
    ELSE ' - not used for 90 days'
  END AS detail
FROM src_jfrog_access_tokens
WHERE
  token_id IS NOT NULL
  AND (expiry IS NULL OR date_diff('day', CAST(expiry AS DATE), CURRENT_DATE) <= 0)
