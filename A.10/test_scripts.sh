#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
find "$ROOT" -type f -name '*.sh' -print0 | while IFS= read -r -d '' script; do bash -n "$script"; done
echo "PASS: all A.10 shell scripts pass bash -n."
if bash "$ROOT/build_and_push.sh" '../bad' >/dev/null 2>&1; then echo "FAIL: invalid build version accepted" >&2; exit 1; fi
if bash "$ROOT/deploy.sh" 'bad version' >/dev/null 2>&1; then echo "FAIL: invalid deploy version accepted" >&2; exit 1; fi
echo "PASS: invalid version inputs rejected before Docker access."