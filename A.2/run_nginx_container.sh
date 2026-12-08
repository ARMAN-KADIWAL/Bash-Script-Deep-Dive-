#!/usr/bin/env bash
set -Eeuo pipefail
CONTAINER_NAME=${CONTAINER_NAME:-my-nginx-server}
HOST_PORT=${HOST_PORT:-8080}
IMAGE=${IMAGE:-nginx:latest}
[[ $HOST_PORT =~ ^[0-9]{1,5}$ ]] && (( HOST_PORT >= 1 && HOST_PORT <= 65535 )) || { echo "Invalid HOST_PORT" >&2; exit 2; }
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  RUNNING=$(docker inspect -f '{{.State.Running}}' "$CONTAINER_NAME")
  if [[ $RUNNING == true ]]; then echo "$CONTAINER_NAME is already running"; else docker start "$CONTAINER_NAME"; fi
else
  docker run -d --name "$CONTAINER_NAME" -p "$HOST_PORT:80" "$IMAGE"
fi
echo "Nginx container: $CONTAINER_NAME"
echo "URL: http://localhost:$HOST_PORT"
docker ps --filter "name=^/${CONTAINER_NAME}$"