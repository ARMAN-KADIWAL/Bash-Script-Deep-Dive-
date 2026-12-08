#!/usr/bin/env bash
set -Eeuo pipefail
command -v docker >/dev/null 2>&1 || { echo "ERROR: Docker is not installed" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "ERROR: Docker service unavailable or access denied" >&2; exit 1; }
IMAGE=${1:-hello-world}
echo "Pulling image: $IMAGE"
docker pull "$IMAGE"
echo "Running image: $IMAGE"
docker run --rm "$IMAGE"
echo "Docker example completed successfully."