#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INTERVAL="${1:-2}"
CHECKS="${2:-5}"
[[ "$INTERVAL" =~ ^[0-9]+([.][0-9]+)?$ && "$CHECKS" =~ ^[1-9][0-9]*$ ]] || {
  echo "Usage: $0 [interval-seconds] [checks]" >&2; exit 2;
}
RUNTIME="$SCRIPT_DIR/.runtime"
mkdir -p "$RUNTIME"
EVENTS="$RUNTIME/process-events.jsonl"
for ((i=1; i<=CHECKS; i++)); do
  if bash "$SCRIPT_DIR/pid_helper.sh" status >/dev/null 2>&1; then
    status=running
  else
    bash "$SCRIPT_DIR/pid_helper.sh" start
    status=restarted
  fi
  printf '{"timestamp":"%s","check":%d,"worker":"%s"}\n' "$(date -Iseconds)" "$i" "$status" >> "$EVENTS"
  ((i == CHECKS)) || sleep "$INTERVAL"
done
echo "Monitor finished. Events: $EVENTS"