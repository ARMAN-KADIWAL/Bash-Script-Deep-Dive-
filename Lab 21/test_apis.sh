#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/api_client.sh" -h >/dev/null
if bash "$SCRIPT_DIR/api_client.sh" -u http://example.com -r test >/dev/null 2>&1; then
  echo "Expected non-HTTPS URL to fail" >&2; exit 1
fi
if bash "$SCRIPT_DIR/api_client.sh" -u https://example.com -r ../private >/dev/null 2>&1; then
  echo "Expected unsafe resource path to fail" >&2; exit 1
fi
echo "Lab 21 CLI validation passed (network requests not run)"