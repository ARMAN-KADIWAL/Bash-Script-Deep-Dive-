#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
# shellcheck source=docker_functions.sh
source "$SCRIPT_DIR/docker_functions.sh"
IMAGE=${IMAGE:-nginx:alpine}
NAME=${CONTAINER_NAME:-web-server}
AUTO_YES=false
[[ ${1:-} == --yes ]] && AUTO_YES=true
cleanup() { docker_stop "$NAME" || true; }
trap cleanup EXIT

echo "=== Modular Docker Workflow ==="
docker_pull "$IMAGE"
docker_run "$IMAGE" "$NAME" "${HOST_PORT:-8080}:80"
docker_status
if ! $AUTO_YES; then
  read -r -p "Press Enter to stop and remove $NAME (or Ctrl+C to trigger cleanup): " _answer
fi
cleanup
trap - EXIT
echo "Workflow completed."