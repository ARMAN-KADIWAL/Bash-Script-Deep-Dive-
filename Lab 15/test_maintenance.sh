#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/maintenance.sh" --help >/dev/null
bash "$SCRIPT_DIR/maintenance.sh" --dry-run -t "$SCRIPT_DIR/tmp-demo-test" >/dev/null
if bash "$SCRIPT_DIR/maintenance.sh" --days invalid >/dev/null 2>&1; then
  echo "Expected invalid day value to fail" >&2
  exit 1
fi
rm -rf -- "$SCRIPT_DIR/tmp-demo-test"
echo "Lab 15 smoke tests passed"