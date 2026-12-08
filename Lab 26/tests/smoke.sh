#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TOOL="$ROOT_DIR/bin/bashtool"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
"$TOOL" --help >/dev/null
"$TOOL" --version | grep -q '1.0.0'
"$TOOL" template "$tmp/new_script.sh" >/dev/null
"$TOOL" validate "$tmp/new_script.sh" >/dev/null
if "$TOOL" template "$tmp/new_script.sh" >/dev/null 2>&1; then
  echo "Expected overwrite refusal" >&2; exit 1
fi
echo "Lab 26 smoke tests passed"