#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'
umask 077

SCRIPT_NAME="$(basename "$0")"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE=""
DRY_RUN=false
VERBOSE=false
REPORT_FILE="$SCRIPT_DIR/health-report.json"
TEMP_FILES=()

cleanup() {
  local f
  for f in "${TEMP_FILES[@]}"; do
    if [[ -n "$f" && -e "$f" ]]; then rm -f -- "$f"; fi
  done
  return 0
}
trap cleanup EXIT

log_info() { printf '[%s] INFO: %s\n' "$(date -Iseconds)" "$*" >&1; }
log_warn() { printf '[%s] WARN: %s\n' "$(date -Iseconds)" "$*" >&2; }
log_err() { printf '[%s] ERROR: %s\n' "$(date -Iseconds)" "$*" >&2; }

usage() {
  cat <<USAGE
Usage: $SCRIPT_NAME [-c config] [-n] [-v] [-h]
  -c FILE  Parse a simple KEY=VALUE config file
  -n       Dry-run mode; do not write the report
  -v       Verbose output
  -h       Show help
USAGE
}
while getopts ':c:nvh' opt; do
  case "$opt" in
    c) CONFIG_FILE=$OPTARG ;;
    n) DRY_RUN=true ;;
    v) VERBOSE=true ;;
    h) usage; exit 0 ;;
    \?) log_err "Invalid option: -$OPTARG"; usage >&2; exit 2 ;;
    :) log_err "Option -$OPTARG requires a value"; usage >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
(($# == 0)) || { log_err "Unexpected positional arguments"; exit 2; }

validate_config() {
  local file="$1" line key value
  [[ -f "$file" && ! -L "$file" ]] || { log_err "Config must be a regular non-symlink file"; return 1; }
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ -z "$line" || "$line" == \#* ]] && continue
    [[ "$line" == *=* ]] || { log_err "Invalid config record"; return 1; }
    key="${line%%=*}"; value="${line#*=}"
    [[ "$key" =~ ^[A-Z_][A-Z0-9_]*$ ]] || { log_err "Invalid config key"; return 1; }
    [[ "$value" != *$'\n'* ]] || return 1
    [[ "$key" != *PASSWORD* && "$key" != *TOKEN* && "$key" != *SECRET* ]] || {
      log_warn "Secret-like key '$key' is ignored; pass secrets through environment variables"; continue;
    }
    if $VERBOSE; then log_info "Validated config key: $key"; fi
  done < "$file"
  return 0
}
if [[ -n "$CONFIG_FILE" ]]; then validate_config "$CONFIG_FILE"; fi

if $DRY_RUN; then
  log_info "Dry-run: would write JSON health report to $REPORT_FILE"
else
  tmp="$(mktemp "$SCRIPT_DIR/.health.XXXXXX")"
  TEMP_FILES+=("$tmp")
  {
    printf '{\n'
    printf '  "timestamp": "%s",\n' "$(date -Iseconds)"
    printf '  "hostname": "%s",\n' "$(hostname | tr -cd '[:alnum:]._-')"
    printf '  "disk_usage": "%s"\n' "$(df -P "$SCRIPT_DIR" | awk 'NR==2 {print $5}')"
    printf '}\n'
  } > "$tmp"
  mv -f -- "$tmp" "$REPORT_FILE"
  TEMP_FILES=()
  log_info "Health report written: $REPORT_FILE"
fi