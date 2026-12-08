#!/usr/bin/env bash
set -Eeuo pipefail
CONTAINER_NAME=${CONTAINER_NAME:-sample-webapp}
BACKUP_DIR=${BACKUP_DIR:-"$HOME/docker-backups"}
PROJECT_DIR=${PROJECT_DIR:-"$HOME/docker-automation"}
KEEP=${KEEP_BACKUPS:-5}
[[ $KEEP =~ ^[1-9][0-9]*$ ]] || { echo "KEEP_BACKUPS must be a positive integer" >&2; exit 2; }
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1 || { echo "Container does not exist: $CONTAINER_NAME" >&2; exit 1; }
mkdir -p -- "$BACKUP_DIR"
STAMP=$(date +%Y%m%d_%H%M%S)
TAG="${CONTAINER_NAME}-backup:${STAMP}"
IMAGE_TMP="$BACKUP_DIR/.${CONTAINER_NAME}-${STAMP}.tar.tmp"
DATA_TMP="$BACKUP_DIR/.${CONTAINER_NAME}-data-${STAMP}.tar.gz.tmp"
cleanup_tmp() { rm -f -- "$IMAGE_TMP" "$DATA_TMP"; }
trap cleanup_tmp EXIT
LOG_FILE="$BACKUP_DIR/backup.log"
log() { printf '[%s] %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG_FILE"; }
log "Starting backup for $CONTAINER_NAME"
docker commit "$CONTAINER_NAME" "$TAG" >/dev/null
docker save "$TAG" -o "$IMAGE_TMP"
test -s "$IMAGE_TMP"
mv -- "$IMAGE_TMP" "$BACKUP_DIR/${CONTAINER_NAME}-${STAMP}.tar"
if [[ -d $PROJECT_DIR/webapp-data ]]; then
  tar -czf "$DATA_TMP" -C "$PROJECT_DIR" webapp-data
  test -s "$DATA_TMP"
  mv -- "$DATA_TMP" "$BACKUP_DIR/${CONTAINER_NAME}-data-${STAMP}.tar.gz"
fi
# Retain only the newest KEEP archives created with the exact container-specific names.
mapfile -t old_images < <(find "$BACKUP_DIR" -maxdepth 1 -type f -name "${CONTAINER_NAME}-*.tar" -printf '%T@ %p\n' | sort -nr | awk -v keep="$KEEP" 'NR>keep {sub(/^[^ ]+ /, ""); print}')
for file in "${old_images[@]}"; do rm -f -- "$file"; done
mapfile -t old_data < <(find "$BACKUP_DIR" -maxdepth 1 -type f -name "${CONTAINER_NAME}-data-*.tar.gz" -printf '%T@ %p\n' | sort -nr | awk -v keep="$KEEP" 'NR>keep {sub(/^[^ ]+ /, ""); print}')
for file in "${old_data[@]}"; do rm -f -- "$file"; done
log "Backup completed: $TAG"
echo "Image archive: $BACKUP_DIR/${CONTAINER_NAME}-${STAMP}.tar"