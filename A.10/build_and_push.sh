#!/usr/bin/env bash
set -Eeuo pipefail
VERSION=${1:-}
[[ $VERSION =~ ^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$ ]] || { echo "Usage: $0 VERSION (letters, digits, dot, underscore and hyphen)" >&2; exit 2; }
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
REGISTRY=${REGISTRY:-localhost:5000}
IMAGE="$REGISTRY/webapp:$VERSION"
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
docker build -t "$IMAGE" "$SCRIPT_DIR/webapp"
docker push "$IMAGE"
echo "Built and pushed: $IMAGE"