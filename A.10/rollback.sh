#!/usr/bin/env bash
set -Eeuo pipefail
CONTAINER_NAME=${CONTAINER_NAME:-webapp-prod}
BACKUP_CONTAINER=${BACKUP_CONTAINER:-${CONTAINER_NAME}-backup}
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
if ! docker container inspect "$BACKUP_CONTAINER" >/dev/null 2>&1; then echo "No rollback backup container found: $BACKUP_CONTAINER" >&2; exit 1; fi
docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
docker rename "$BACKUP_CONTAINER" "$CONTAINER_NAME"
docker start "$CONTAINER_NAME"
echo "Rollback completed. Application should be available at http://localhost:${PORT:-8080}"