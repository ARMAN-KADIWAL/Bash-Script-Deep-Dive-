#!/usr/bin/env bash
set -Eeuo pipefail
NAME=${REGISTRY_CONTAINER:-local-registry}
DATA_DIR=${REGISTRY_DATA:-"$HOME/cd-lab/registry-data"}
PORT=${REGISTRY_PORT:-5000}
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
mkdir -p -- "$DATA_DIR"
if docker container inspect "$NAME" >/dev/null 2>&1; then
  RUNNING=$(docker inspect -f '{{.State.Running}}' "$NAME")
  if [[ $RUNNING == true ]]; then echo "Registry already running: localhost:$PORT"; exit 0; else docker start "$NAME"; exit 0; fi
fi
docker run -d --restart unless-stopped --name "$NAME" -p "$PORT:5000" -v "$DATA_DIR:/var/lib/registry" registry:2
echo "Local registry: localhost:$PORT"