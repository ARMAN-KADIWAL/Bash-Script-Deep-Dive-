#!/usr/bin/env bash
set -Eeuo pipefail
ACTION=${1:-}
DIR=${SCRIPT_DIR_OVERRIDE:-"$HOME/docker-automation"}
BACKUP_SCRIPT="$DIR/backup-script.sh"
HEALTH_SCRIPT="$DIR/health-check.sh"
MARKER="# BEGIN BASH-DOCKER-LAB JOBS"
END_MARKER="# END BASH-DOCKER-LAB JOBS"
usage() { echo "Usage: $0 install|uninstall|status"; }
case $ACTION in install|uninstall|status) ;; *) usage >&2; exit 2;; esac
command -v crontab >/dev/null 2>&1 || { echo "crontab command not found" >&2; exit 127; }
CURRENT=$(mktemp)
UPDATED=$(mktemp)
FILTERED=$(mktemp)
trap 'rm -f "$CURRENT" "$UPDATED" "$FILTERED"' EXIT
crontab -l > "$CURRENT" 2>/dev/null || :
case $ACTION in
  status) crontab -l || true ;;
  install)
    awk -v start="$MARKER" -v finish="$END_MARKER" ' $0==start {skip=1; next} $0==finish {skip=0; next} !skip {print}' "$CURRENT" > "$FILTERED"
    {
      cat "$FILTERED"
      printf '%s\n' "$MARKER"
      printf '30 2 * * * /usr/bin/env bash %q >> %q 2>&1\n' "$BACKUP_SCRIPT" "$DIR/backup-cron.log"
      printf '*/10 * * * * /usr/bin/env bash %q >> %q 2>&1\n' "$HEALTH_SCRIPT" "$DIR/health-cron.log"
      printf '%s\n' "$END_MARKER"
    } > "$UPDATED"
    crontab "$UPDATED"
    echo "Installed the lab's marked cron entries. Existing unrelated entries were retained."
    ;;
  uninstall)
    awk -v start="$MARKER" -v finish="$END_MARKER" ' $0==start {skip=1; next} $0==finish {skip=0; next} !skip {print}' "$CURRENT" > "$UPDATED"
    crontab "$UPDATED"
    echo "Removed only the lab's marked cron entries."
    ;;
esac