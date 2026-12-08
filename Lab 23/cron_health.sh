#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${1:-$SCRIPT_DIR/heartbeat.log}"
MAX_AGE="${2:-900}"
[[ "$MAX_AGE" =~ ^[1-9][0-9]*$ ]] || { echo "MAX_AGE must be positive seconds" >&2; exit 2; }
if [[ ! -s "$LOG_FILE" ]]; then echo "CRITICAL: heartbeat log missing or empty"; exit 2; fi
last="$(tail -n 1 "$LOG_FILE")"
timestamp="${last%% heartbeat*}"
last_epoch="$(date -d "$timestamp" +%s 2>/dev/null)" || { echo "CRITICAL: invalid timestamp"; exit 2; }
now="$(date +%s)"
age=$((now-last_epoch))
if ((age <= MAX_AGE)); then echo "OK: last heartbeat ${age}s ago"; else echo "CRITICAL: heartbeat is ${age}s old"; exit 2; fi