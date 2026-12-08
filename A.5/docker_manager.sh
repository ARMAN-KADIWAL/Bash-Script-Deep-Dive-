#!/usr/bin/env bash
set -Eeuo pipefail
valid_ref() { [[ $1 =~ ^[a-zA-Z0-9][a-zA-Z0-9._:/-]*$ ]]; }
read -r -p "Enter Docker image name: " IMAGE_NAME
if [[ -z $IMAGE_NAME ]] || ! valid_ref "$IMAGE_NAME"; then echo "Error: enter a valid non-empty image reference." >&2; exit 2; fi
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
CONTAINER_BASE=${IMAGE_NAME##*/}; CONTAINER_BASE=${CONTAINER_BASE%%:*}; CONTAINER_BASE=$(printf '%s' "$CONTAINER_BASE" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9_.-]+/-/g; s/^[.-]+//; s/[.-]+$//')
[[ -n $CONTAINER_BASE ]] || CONTAINER_BASE=container
CONTAINER_NAME="${CONTAINER_BASE}-$(date +%s)"
echo "Pulling image: $IMAGE_NAME"
docker pull "$IMAGE_NAME"
read -r -p "Run this image as a detached container? (y/N): " RUN_CHOICE
case $RUN_CHOICE in
  y|Y)
    if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then echo "Container name already exists: $CONTAINER_NAME" >&2; exit 1; fi
    docker run -d --name "$CONTAINER_NAME" "$IMAGE_NAME"
    echo "Container started: $CONTAINER_NAME"
    docker ps --filter "name=^/${CONTAINER_NAME}$"
    ;;
  *) echo "Image pulled; no container was started." ;;
esac