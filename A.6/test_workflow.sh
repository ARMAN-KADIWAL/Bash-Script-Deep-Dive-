#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1 $2" in
 'info ') exit 0 ;;
 'container inspect') exit 1 ;;
 'pull ') exit 0 ;;
 'run ') exit 0 ;;
 'ps ') exit 0 ;;
 *) exit 0 ;;
esac
MOCK
chmod +x "$TMP/docker"
PATH="$TMP:$PATH" bash "$ROOT/main_workflow.sh" --yes >/dev/null
echo 'PASS: modular workflow with automatic cleanup path.'