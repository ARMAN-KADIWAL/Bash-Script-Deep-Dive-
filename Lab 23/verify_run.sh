#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${1:-$SCRIPT_DIR/heartbeat.log}"
[[ -f "$LOG_FILE" ]] || { echo "No heartbeat log found" >&2; exit 1; }
echo "Recent heartbeat entries:"
tail -5 "$LOG_FILE"
bash "$SCRIPT_DIR/cron_health.sh" "$LOG_FILE"