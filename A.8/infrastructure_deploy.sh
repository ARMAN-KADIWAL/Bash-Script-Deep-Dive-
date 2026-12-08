#!/usr/bin/env bash
set -Eeuo pipefail
INSTANCE_NAME=${INSTANCE_NAME:-local-instance}
CONTAINER_NAME=${CONTAINER_NAME:-web-app}
SSH_KEY_PATH=${SSH_KEY_PATH:-"$HOME/.ssh/lab_key"}
INFO_FILE="${TMPDIR:-/tmp}/${INSTANCE_NAME}.info"
command -v curl >/dev/null 2>&1 || { echo "curl is required" >&2; exit 127; }
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
mkdir -p -- "$(dirname -- "$SSH_KEY_PATH")"
if [[ ! -f $SSH_KEY_PATH || ! -f ${SSH_KEY_PATH}.pub ]]; then
  [[ ! -e $SSH_KEY_PATH && ! -e ${SSH_KEY_PATH}.pub ]] || { echo "Incomplete SSH key pair exists at $SSH_KEY_PATH; inspect it before replacing." >&2; exit 1; }
  ssh-keygen -t rsa -b 2048 -f "$SSH_KEY_PATH" -N '' -C "local-infra-lab-$(id -un)"
  chmod 600 "$SSH_KEY_PATH"; chmod 644 "${SSH_KEY_PATH}.pub"
fi
mkdir -p "$HOME/.ssh"; touch "$HOME/.ssh/authorized_keys"; chmod 600 "$HOME/.ssh/authorized_keys"
PUB=$(cat "${SSH_KEY_PATH}.pub")
grep -Fqx -- "$PUB" "$HOME/.ssh/authorized_keys" || printf '%s\n' "$PUB" >> "$HOME/.ssh/authorized_keys"
printf 'Instance: %s\nLaunched: %s\nIP: 127.0.0.1\n' "$INSTANCE_NAME" "$(date -Is)" > "$INFO_FILE"
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  echo "Container already exists: $CONTAINER_NAME" >&2; exit 1
fi
docker pull nginx:alpine
docker run -d --name "$CONTAINER_NAME" -p "${HOST_PORT:-8080}:80" nginx:alpine
for _ in {1..15}; do if curl -fsS "http://127.0.0.1:${HOST_PORT:-8080}/" >/dev/null; then echo "Web service is accessible."; break; fi; sleep 1; done
curl -fsS "http://127.0.0.1:${HOST_PORT:-8080}/" >/dev/null || { echo "Nginx health check failed" >&2; exit 1; }
echo "Local instance marker: $INFO_FILE"