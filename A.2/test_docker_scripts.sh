#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1" in
 info|pull|run|start|rm) exit 0 ;;
 container) [[ $2 == inspect ]] && exit 1 ;;
 inspect) echo false ;;
 ps|image) exit 0 ;;
 *) exit 0 ;;
esac
MOCK
chmod +x "$TMP/docker"
PATH="$TMP:$PATH" bash "$ROOT/pull_nginx.sh" nginx:alpine >/dev/null
PATH="$TMP:$PATH" bash "$ROOT/run_nginx_container.sh" >/dev/null
PATH="$TMP:$PATH" bash "$ROOT/cleanup_nginx.sh" >/dev/null
echo 'PASS: pull, create and cleanup command paths.'