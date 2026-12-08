#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${1:-$SCRIPT_DIR/heartbeat.log}"
mkdir -p -- "$(dirname -- "$LOG_FILE")"
printf '%s heartbeat pid=%s\n' "$(date -Iseconds)" "$$" >> "$LOG_FILE"