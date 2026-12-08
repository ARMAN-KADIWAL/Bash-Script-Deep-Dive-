#!/usr/bin/env bash
set -Eeuo pipefail
SSH_KEY_PATH=${SSH_KEY_PATH:-"$HOME/.ssh/lab_key"}
REMOTE_HOST=${REMOTE_HOST:-127.0.0.1}
REMOTE_USER=${REMOTE_USER:-$(id -un)}
REMOTE_CONTAINER=${REMOTE_CONTAINER:-remote-app}
[[ $REMOTE_CONTAINER =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || { echo "Invalid remote container name" >&2; exit 2; }
command -v ssh >/dev/null 2>&1 || { echo "ssh client not found" >&2; exit 127; }
[[ -f $SSH_KEY_PATH ]] || { echo "SSH key not found: $SSH_KEY_PATH" >&2; exit 1; }
ssh -i "$SSH_KEY_PATH" -o BatchMode=yes -o ConnectTimeout=5 "$REMOTE_USER@$REMOTE_HOST" "docker info >/dev/null && docker ps --format 'table {{.Names}}\t{{.Status}}'"
echo "Remote Docker status command completed for $REMOTE_USER@$REMOTE_HOST"
if [[ ${1:-} == --deploy ]]; then
  ssh -i "$SSH_KEY_PATH" -o BatchMode=yes -o ConnectTimeout=5 "$REMOTE_USER@$REMOTE_HOST" "docker pull httpd:alpine && (docker container inspect '$REMOTE_CONTAINER' >/dev/null 2>&1 || docker run -d --name '$REMOTE_CONTAINER' -p 8081:80 httpd:alpine)"
fi