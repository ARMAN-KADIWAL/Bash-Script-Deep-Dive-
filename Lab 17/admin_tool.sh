#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$SCRIPT_DIR/logs" "$SCRIPT_DIR/reports"
# shellcheck source=maintenance.sh
source "$SCRIPT_DIR/maintenance.sh"
case "${1:-menu}" in
  health) run_health_report ;;
  worker)
    case "${2:-status}" in
      start|stop|status) bash "$SCRIPT_DIR/proc_guard.sh" "$2" ;;
      *) echo "Usage: $0 worker {start|stop|status}" >&2; exit 2 ;;
    esac
    ;;
  menu)
    while true; do
      cat <<'MENU'
=== Ops Mini Suite ===
1. System health report
2. Start demo worker
3. Check demo worker
4. Stop demo worker
5. Exit
MENU
      read -r -p "Choose: " choice
      case "$choice" in
        1) run_health_report ;;
        2) bash "$SCRIPT_DIR/proc_guard.sh" start ;;
        3) bash "$SCRIPT_DIR/proc_guard.sh" status || true ;;
        4) bash "$SCRIPT_DIR/proc_guard.sh" stop ;;
        5) exit 0 ;;
        *) echo "Invalid choice" ;;
      esac
    done
    ;;
  --help|-h)
    echo "Usage: $0 {health|worker start|worker stop|worker status|menu}"
    ;;
  *)
    echo "Unknown command: $1" >&2
    echo "Use --help for usage." >&2
    exit 2
    ;;
esac