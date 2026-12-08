#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/maintenance.log"
TMP_DIR="$SCRIPT_DIR/tmp-demo"
DRY_RUN=true
FORCE=false
APPLY=false
DAYS=7

usage() {
  cat <<'USAGE'
Usage: maintenance.sh [OPTIONS]
  -n, --dry-run       Report actions without changing files (default)
  -t, --tmp-dir DIR   Directory to inspect/clean (default: ./tmp-demo)
  -d, --days N        Minimum age of .tmp files (default: 7)
  -f, --force         Do not prompt before cleanup when --apply is used
      --apply         Permit cleanup and apt package-index update
  -h, --help          Show help
USAGE
}

log() {
  local level="$1"; shift
  printf '[%s] %-5s %s\n' "$(date -Iseconds)" "$level" "$*" | tee -a "$LOG_FILE"
}

while (($#)); do
  case "$1" in
    -n|--dry-run) DRY_RUN=true ;;
    -t|--tmp-dir) (($# >= 2)) || { usage >&2; exit 2; }; TMP_DIR=$2; shift ;;
    -d|--days) (($# >= 2)) || { usage >&2; exit 2; }; DAYS=$2; shift ;;
    -f|--force) FORCE=true ;;
    --apply) APPLY=true; DRY_RUN=false ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

[[ "$DAYS" =~ ^[0-9]{1,4}$ ]] || { echo "Days must be a non-negative integer." >&2; exit 2; }
if ! $APPLY; then DRY_RUN=true; fi
mkdir -p -- "$TMP_DIR"
TMP_DIR="$(cd -- "$TMP_DIR" && pwd)"
[[ "$TMP_DIR" != "/" ]] || { echo "Refusing to operate on /." >&2; exit 2; }

log INFO "Maintenance audit started"
log INFO "Target directory: $TMP_DIR"
log INFO "Disk usage: $(df -h "$TMP_DIR" | awk 'NR==2 {print $5 " used of " $2}')"

mapfile -d '' old_files < <(find "$TMP_DIR" -type f -name '*.tmp' -mtime "+$DAYS" -print0)
log INFO "Found ${#old_files[@]} .tmp file(s) older than $DAYS day(s)"
for path in "${old_files[@]}"; do log INFO "Candidate: $path"; done

if $APPLY && ((${#old_files[@]})); then
  if ! $FORCE; then
    read -r -p "Delete these files from $TMP_DIR? [y/N] " answer
    [[ "$answer" == [yY] || "$answer" == [yY][eE][sS] ]] || { log WARN "Cleanup cancelled"; exit 0; }
  fi
  for path in "${old_files[@]}"; do
    [[ "$path" == "$TMP_DIR/"* && -f "$path" && ! -L "$path" ]] || { log WARN "Skipped unsafe path: $path"; continue; }
    rm -- "$path"
    log INFO "Removed: $path"
  done
fi

if $APPLY; then
  if command -v apt-get >/dev/null 2>&1; then
    log INFO "Updating package index with apt-get"
    sudo apt-get update
  else
    log WARN "apt-get is not available; package update skipped"
  fi
else
  log INFO "Dry-run: package index update and file deletion were not performed"
fi

log INFO "Maintenance audit completed"