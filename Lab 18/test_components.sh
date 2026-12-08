#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/err_handling.sh" >/dev/null
if bash -c 'source "$1"; require command_that_does_not_exist_12345' _ "$SCRIPT_DIR/err_handling.sh" >/dev/null 2>&1; then
  echo "Missing command test unexpectedly passed" >&2; exit 1
fi
echo "Lab 18 smoke tests passed"