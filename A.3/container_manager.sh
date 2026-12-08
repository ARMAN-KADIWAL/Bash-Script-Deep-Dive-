#!/usr/bin/env bash
set -Eeuo pipefail
NAME=${CONTAINER_NAME:-test-nginx}
PORT=${HOST_PORT:-8080}
IMAGE=${IMAGE:-nginx:latest}
[[ $PORT =~ ^[0-9]{1,5}$ ]] && (( PORT >= 1 && PORT <= 65535 )) || { echo "Invalid HOST_PORT" >&2; exit 2; }
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
if docker container inspect "$NAME" >/dev/null 2>&1; then
  RUNNING=$(docker inspect -f '{{.State.Running}}' "$NAME")
  if [[ $RUNNING == true ]]; then
    echo "Container $NAME is already running. No action needed."
  else
    echo "Container $NAME exists but is stopped. Starting it..."
    docker start "$NAME"
  fi
else
  echo "Container $NAME does not exist. Creating it..."
  docker run -d --name "$NAME" -p "$PORT:80" "$IMAGE"
fi
echo "Current status: $(docker inspect -f '{{.State.Status}}' "$NAME")"