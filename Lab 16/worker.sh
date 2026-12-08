#!/usr/bin/env bash
set -Eeuo pipefail
NAME="${1:-WorkerProcess}"
INTERVAL="${2:-1}"
MAX_HEARTBEATS="${3:-1000}"
[[ "$INTERVAL" =~ ^[0-9]+([.][0-9]+)?$ ]] || exit 2
[[ "$MAX_HEARTBEATS" =~ ^[1-9][0-9]*$ ]] || exit 2
running=true
trap 'running=false' TERM INT
counter=1
printf '[%s] Started (PID: %s)\n' "$NAME" "$$"
while $running && ((counter <= MAX_HEARTBEATS)); do
  printf '[%s] Heartbeat #%d at %s (PID: %s)\n' "$NAME" "$counter" "$(date -Iseconds)" "$$"
  sleep "$INTERVAL" &
  wait $! || true
  ((counter += 1))
done
printf '[%s] Exiting\n' "$NAME"