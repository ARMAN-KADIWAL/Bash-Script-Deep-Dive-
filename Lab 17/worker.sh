#!/usr/bin/env bash
set -Eeuo pipefail
NAME="${1:-OpsSuiteWorker}"
INTERVAL="${2:-2}"
running=true
trap 'running=false' TERM INT
count=0
while $running && ((count < 120)); do
  printf '[%s] heartbeat %d %s\n' "$NAME" "$count" "$(date -Iseconds)"
  sleep "$INTERVAL" & wait $! || true
  ((count += 1))
done