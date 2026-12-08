#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MARKER="# BASH_LAB_23_MANAGED"
CRON_BIN="$(command -v crontab || true)"
[[ -n "$CRON_BIN" ]] || { echo "crontab command not found" >&2; exit 127; }
install_jobs() {
  local current
  current="$(mktemp)"
  trap 'rm -f "$current"' RETURN
  "$CRON_BIN" -l 2>/dev/null | grep -v "$MARKER" > "$current" || true
  {
    cat "$current"
    printf '*/5 * * * * /bin/bash "%s/heartbeat.sh" "%s/heartbeat.log" %s\n' "$SCRIPT_DIR" "$SCRIPT_DIR" "$MARKER"
    printf '0 * * * * /bin/bash "%s/cron_health.sh" "%s/heartbeat.log" >> "%s/health.log" 2>&1 %s\n' "$SCRIPT_DIR" "$SCRIPT_DIR" "$SCRIPT_DIR" "$MARKER"
  } | "$CRON_BIN" -
  echo "Installed Lab 23 cron entries"
}
uninstall_jobs() {
  local current
  current="$(mktemp)"
  trap 'rm -f "$current"' RETURN
  "$CRON_BIN" -l 2>/dev/null | grep -v "$MARKER" > "$current" || true
  "$CRON_BIN" "$current"
  echo "Removed Lab 23 cron entries; unrelated entries preserved"
}
case "${1:-status}" in
  install) install_jobs ;;
  uninstall) uninstall_jobs ;;
  status) "$CRON_BIN" -l 2>/dev/null | grep "$MARKER" || echo "No Lab 23 cron entries installed" ;;
  *) echo "Usage: $0 {install|uninstall|status}" >&2; exit 2 ;;
esac