#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'
umask 077
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/secure_template.log"
CONFIG_FILE=""
DRY_RUN=true
VERBOSE=false
TEMP_FILE=""

cleanup() {
  if [[ -n "$TEMP_FILE" && -e "$TEMP_FILE" ]]; then rm -f -- "$TEMP_FILE"; fi
  return 0
}
trap cleanup EXIT
log_info() { printf '[%s] INFO: %s\n' "$(date -Iseconds)" "$*" | tee -a "$LOG_FILE"; }
log_warn() { printf '[%s] WARN: %s\n' "$(date -Iseconds)" "$*" >&2; }
usage() { echo "Usage: $0 [-c config] [-n] [-v] [-h]"; }
while getopts ':c:nvh' opt; do
  case "$opt" in
    c) CONFIG_FILE=$OPTARG ;;
    n) DRY_RUN=true ;;
    v) VERBOSE=true ;;
    h) usage; exit 0 ;;
    \?|:) echo "Invalid or incomplete option" >&2; usage >&2; exit 2 ;;
  esac
done

validate_config() {
  local file="$1" line key value
  [[ -f "$file" && ! -L "$file" ]] || { echo "Config must be a regular file, not a symlink" >&2; return 1; }
  local mode
  mode="$(stat -c '%a' "$file")"
  if (( (8#$mode & 077) != 0 )); then
    echo "Config permissions are too open; use chmod 600" >&2
    return 1
  fi
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ -z "$line" || "$line" == \#* ]] && continue
    [[ "$line" == *=* ]] || { echo "Invalid config line" >&2; return 1; }
    key="${line%%=*}"; value="${line#*=}"
    [[ "$key" =~ ^[A-Z_][A-Z0-9_]*$ ]] || { echo "Invalid key: $key" >&2; return 1; }
    [[ "$key" != *SECRET* && "$key" != *TOKEN* && "$key" != *PASSWORD* ]] || {
      log_warn "Ignoring secret-like config key: $key"; continue;
    }
    if $VERBOSE; then log_info "Validated key: $key"; fi
  done < "$file"
  return 0
}
[[ -z "$CONFIG_FILE" ]] || validate_config "$CONFIG_FILE"
if $DRY_RUN; then
  log_info "Dry-run: validation completed; no files changed"
else
  TEMP_FILE="$(mktemp "$SCRIPT_DIR/.report.XXXXXX")"
  printf '{"timestamp":"%s","status":"ok"}\n' "$(date -Iseconds)" > "$TEMP_FILE"
  mv -f -- "$TEMP_FILE" "$SCRIPT_DIR/secure-report.json"
  TEMP_FILE=""
  log_info "Wrote secure-report.json atomically"
fi