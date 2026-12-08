#!/usr/bin/env bash
set -Eeuo pipefail
NAME=${CONTAINER_NAME:-sample-webapp}
LOG_FILE=${HEALTH_LOG:-"$HOME/docker-backups/health-check.log"}
RESTART=false
[[ ${1:-} == --restart ]] && RESTART=true
[[ $# -le 1 ]] || { echo "Usage: $0 [--restart]" >&2; exit 2; }
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
mkdir -p -- "$(dirname -- "$LOG_FILE")"
log() { printf '[%s] %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG_FILE"; }
if ! docker container inspect "$NAME" >/dev/null 2>&1; then log "ERROR: container not found: $NAME"; exit 1; fi
STATE=$(docker inspect -f '{{.State.Status}}' "$NAME")
if [[ $STATE == running ]]; then
  log "$NAME is running - OK"
else
  log "$NAME state is $STATE"
  if $RESTART; then docker start "$NAME"; log "$NAME restarted"; else log "No restart requested; pass --restart to attempt recovery"; exit 1; fi
fi