#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/docker" <<'MOCK'
#!/usr/bin/env bash
case "${1:-}" in
  info) exit 0 ;;
  run) echo "mock Docker: image not found" >&2; exit 125 ;;
  pull) exit 0 ;;
  *) exit 0 ;;
esac
MOCK
chmod +x "$TMP/docker"
PATH="$TMP:$PATH" bash "$ROOT/docker_resilient.sh" >"$TMP/out" 2>&1 && { echo "Expected resilient demo to fail" >&2; exit 1; }
grep -q 'ERROR: command failed' "$TMP/out"
echo "PASS: Docker failure was caught and reported."