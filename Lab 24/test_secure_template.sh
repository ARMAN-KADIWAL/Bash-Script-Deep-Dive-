#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/secure_template.sh" -h >/dev/null
bash "$SCRIPT_DIR/secure_template.sh" -n >/dev/null
cfg="$(mktemp)"
trap 'rm -f "$cfg"' EXIT
chmod 600 "$cfg"
printf 'REGION=lab\n' > "$cfg"
bash "$SCRIPT_DIR/secure_template.sh" -c "$cfg" -n >/dev/null
printf 'API_TOKEN=not-to-be-logged\n' >> "$cfg"
bash "$SCRIPT_DIR/secure_template.sh" -c "$cfg" -n >/dev/null
echo "Lab 24 smoke tests passed"