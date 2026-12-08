#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/robust_template.sh" -h >/dev/null
bash "$SCRIPT_DIR/robust_template.sh" -n >/dev/null
cfg="$(mktemp)"
trap 'rm -f "$cfg"' EXIT
printf 'REGION=local\n' > "$cfg"
bash "$SCRIPT_DIR/robust_template.sh" -c "$cfg" -n >/dev/null
printf 'not-a-valid-record\n' > "$cfg"
if bash "$SCRIPT_DIR/robust_template.sh" -c "$cfg" -n >/dev/null 2>&1; then
  echo "Invalid config unexpectedly passed" >&2; exit 1
fi
echo "Lab 20 smoke tests passed"