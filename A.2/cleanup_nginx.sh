#!/usr/bin/env bash
set -Eeuo pipefail
NAME=${CONTAINER_NAME:-my-nginx-server}
if ! command -v docker >/dev/null 2>&1; then echo "Docker CLI not found" >&2; exit 127; fi
if docker container inspect "$NAME" >/dev/null 2>&1; then
  docker rm -f "$NAME"
  echo "Removed container: $NAME"
else
  echo "Container not found: $NAME"
fi