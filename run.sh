#!/bin/sh
# Collects the source data with posture, then runs the metrics over it (metrics.py).
# Both read their settings from .env: see .env.example.
# The exit status reports a failure in either step.
set -u
cd "$(dirname "$0")" || exit 1

status=0

# == collect (a failed source doesn't stop the run; the other tables are still written)
posturecollect || status=1

# == run the metrics
python ./metrics.py || status=1
exit $status
