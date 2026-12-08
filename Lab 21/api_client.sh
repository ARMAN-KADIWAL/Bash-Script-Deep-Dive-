#!/usr/bin/env bash
set -Eeuo pipefail
BASE_URL=""
RESOURCE=""
OUTFILE="output.json"
PAGE_SIZE=10
API_KEY="${API_KEY:-}"
METHOD=GET
JSON_BODY=""
LOGFILE="api_client.log"
usage() {
  cat <<'USAGE'
Usage: api_client.sh -u BASE_URL -r RESOURCE [-p PAGE_SIZE] [-o FILE] [-X GET|POST] [-d JSON]
API_KEY may be supplied through the environment.
USAGE
}
require() { command -v "$1" >/dev/null 2>&1 || { echo "Missing required command: $1" >&2; exit 127; }; }
while getopts ':u:r:p:o:X:d:h' opt; do
  case "$opt" in
    u) BASE_URL=$OPTARG ;;
    r) RESOURCE=$OPTARG ;;
    p) PAGE_SIZE=$OPTARG ;;
    o) OUTFILE=$OPTARG ;;
    X) METHOD=${OPTARG^^} ;;
    d) JSON_BODY=$OPTARG ;;
    h) usage; exit 0 ;;
    \?) echo "Unknown option: -$OPTARG" >&2; usage >&2; exit 2 ;;
    :) echo "Option -$OPTARG requires an argument" >&2; exit 2 ;;
  esac
done
[[ "$BASE_URL" == https://* ]] || { echo "Base URL must use HTTPS" >&2; exit 2; }
[[ "$RESOURCE" != /* && "$RESOURCE" != *..* ]] || { echo "Resource must be a relative path without '..'" >&2; exit 2; }
[[ "$PAGE_SIZE" =~ ^[1-9][0-9]*$ && "$PAGE_SIZE" -le 100 ]] || { echo "Page size must be 1..100" >&2; exit 2; }
[[ "$METHOD" == GET || "$METHOD" == POST ]] || { echo "Method must be GET or POST" >&2; exit 2; }
require curl
require jq
url="${BASE_URL%/}/${RESOURCE}?limit=${PAGE_SIZE}"
headers=(-H 'Accept: application/json')
[[ -n "$API_KEY" ]] && headers+=(-H "Authorization: Bearer $API_KEY")
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
log() { printf '[%s] %s\n' "$(date -Iseconds)" "$*" | tee -a "$LOGFILE"; }
log "Requesting $METHOD $BASE_URL/$RESOURCE"
curl_args=(--silent --show-error --fail --connect-timeout 5 --max-time 30 --retry 2 --retry-delay 1 -X "$METHOD" "${headers[@]}")
if [[ "$METHOD" == POST ]]; then
  [[ -n "$JSON_BODY" ]] || { echo "POST requires -d JSON" >&2; exit 2; }
  printf '%s' "$JSON_BODY" | jq -e . >/dev/null
  curl "${curl_args[@]}" -H 'Content-Type: application/json' --data "$JSON_BODY" "$url" -o "$tmp"
else
  curl "${curl_args[@]}" "$url" -o "$tmp"
fi
jq -e . "$tmp" >/dev/null
mv -f -- "$tmp" "$OUTFILE"
log "Valid JSON response saved to $OUTFILE"