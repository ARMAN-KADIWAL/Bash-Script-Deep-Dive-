#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
mkdir -p "$LOG_DIR"
log_maintenance() { printf '[%s] MAINTENANCE: %s\n' "$(date -Iseconds)" "$*" | tee -a "$LOG_DIR/maintenance.log"; }
run_health_report() {
  log_maintenance "Health report started"
  printf 'timestamp,cpu_load,memory_used,disk_used\n' > "$LOG_DIR/health.csv"
  local load mem disk
  load="$(awk '{print $1}' /proc/loadavg 2>/dev/null || echo unavailable)"
  mem="$(free -m 2>/dev/null | awk '/Mem:/ {print $3 "/" $2 "MB"}' || echo unavailable)"
  disk="$(df -h "$SCRIPT_DIR" | awk 'NR==2 {print $5}')"
  printf '"%s","%s","%s","%s"\n' "$(date -Iseconds)" "$load" "$mem" "$disk" >> "$LOG_DIR/health.csv"
  cat "$LOG_DIR/health.csv"
  log_maintenance "Health report completed"
}