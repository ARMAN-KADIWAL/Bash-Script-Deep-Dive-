#!/usr/bin/env bash
set -Eeuo pipefail
handle_error() {
  local status=$1 line=$2 command=${BASH_COMMAND:-unknown}
  printf 'ERROR: command failed at line %s (exit %s): %s\n' "$line" "$status" "$command" >&2
  exit "$status"
}
trap 'handle_error $? $LINENO' ERR
command -v docker >/dev/null 2>&1 || { echo "ERROR: Docker is not installed" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "ERROR: Docker service unavailable or access denied" >&2; exit 1; }
echo "Attempting an intentionally missing image without pulling from a registry..."
docker run --pull=never --rm bash-docker-lab-image-that-does-not-exist:demo
echo "This message is reached only if Docker unexpectedly succeeds."