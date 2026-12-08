#!/usr/bin/env bash
set -Eeuo pipefail
IMAGE=${1:-nginx:latest}
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
echo "Pulling $IMAGE..."
docker pull "$IMAGE"
echo "Pulled image: $IMAGE"
docker image ls --filter "reference=$IMAGE"