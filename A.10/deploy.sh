#!/usr/bin/env bash
set -Eeuo pipefail
VERSION=${1:-}
[[ $VERSION =~ ^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$ ]] || { echo "Usage: $0 VERSION" >&2; exit 2; }
REGISTRY=${REGISTRY:-localhost:5000}
APP_NAME=${APP_NAME:-webapp}
CONTAINER_NAME=${CONTAINER_NAME:-webapp-prod}
BACKUP_CONTAINER=${BACKUP_CONTAINER:-${CONTAINER_NAME}-backup}
PORT=${PORT:-8080}
HEALTH_URL=${HEALTH_URL:-http://127.0.0.1:${PORT}}
IMAGE="$REGISTRY/$APP_NAME:$VERSION"
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
docker pull "$IMAGE"
if docker container inspect "$BACKUP_CONTAINER" >/dev/null 2>&1; then
  echo "A rollback backup already exists ($BACKUP_CONTAINER). Resolve it before another deployment." >&2
  exit 1
fi
HAD_CURRENT=false
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  HAD_CURRENT=true
  docker rename "$CONTAINER_NAME" "$BACKUP_CONTAINER"
  docker stop "$BACKUP_CONTAINER" >/dev/null || true
fi
rollback_on_failure() {
  local rc=$?
  trap - ERR
  echo "Deployment failed (exit $rc); attempting rollback..." >&2
  docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
  if $HAD_CURRENT && docker container inspect "$BACKUP_CONTAINER" >/dev/null 2>&1; then
    docker rename "$BACKUP_CONTAINER" "$CONTAINER_NAME"
    docker start "$CONTAINER_NAME" >/dev/null || true
  fi
  exit "$rc"
}
trap rollback_on_failure ERR

docker run -d --name "$CONTAINER_NAME" -p "$PORT:80" "$IMAGE" >/dev/null
healthy=false
for _ in {1..30}; do
  if curl -fsS "$HEALTH_URL" >/dev/null 2>&1; then healthy=true; break; fi
  sleep 1
done
$healthy || { echo "Health check failed: $HEALTH_URL" >&2; false; }
if $HAD_CURRENT; then docker rm "$BACKUP_CONTAINER" >/dev/null; fi
trap - ERR
echo "Deployment successful: $IMAGE"
echo "Application URL: $HEALTH_URL"