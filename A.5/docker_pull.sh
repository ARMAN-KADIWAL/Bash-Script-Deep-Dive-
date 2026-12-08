#!/usr/bin/env bash
set -Eeuo pipefail
read -r -p "Enter Docker image name (for example nginx:alpine): " IMAGE_NAME
if [[ -z $IMAGE_NAME || ! $IMAGE_NAME =~ ^[a-zA-Z0-9][a-zA-Z0-9._:/-]*$ ]]; then echo "Invalid or empty image reference." >&2; exit 2; fi
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
echo "Pulling $IMAGE_NAME..."
docker pull "$IMAGE_NAME"
echo "Successfully pulled $IMAGE_NAME"