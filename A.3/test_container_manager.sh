#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1 $2" in
 'info ') exit 0 ;;
 'container inspect') [[ ${MOCK_EXISTS:-false} == true ]] ;;
 'inspect -f') echo "${MOCK_RUNNING:-false}" ;;
 'start ') exit 0 ;;
 'run ') exit 0 ;;
 *) exit 0 ;;
esac
MOCK
chmod +x "$TMP/docker"
PATH="$TMP:$PATH" MOCK_EXISTS=false bash "$ROOT/container_manager.sh" >/dev/null
PATH="$TMP:$PATH" MOCK_EXISTS=true MOCK_RUNNING=false bash "$ROOT/container_manager.sh" >/dev/null
PATH="$TMP:$PATH" MOCK_EXISTS=true MOCK_RUNNING=true bash "$ROOT/container_manager.sh" >/dev/null
echo 'PASS: missing, stopped and running container branches.'