#!/usr/bin/env bash
set -Eeuo pipefail
KEY_PATH=${1:-"$HOME/.ssh/lab_key"}
SSH_DIR=$(dirname -- "$KEY_PATH")
mkdir -p -- "$SSH_DIR"
chmod 700 "$SSH_DIR"
if [[ -e $KEY_PATH || -e ${KEY_PATH}.pub ]]; then
  echo "Key already exists; leaving it unchanged: $KEY_PATH" >&2
  exit 1
fi
ssh-keygen -t rsa -b 4096 -f "$KEY_PATH" -C "bash-docker-lab-$(id -un)"
chmod 600 "$KEY_PATH"
chmod 644 "${KEY_PATH}.pub"
AUTH_KEYS="$SSH_DIR/authorized_keys"
touch "$AUTH_KEYS"
chmod 600 "$AUTH_KEYS"
PUB_KEY=$(cat "${KEY_PATH}.pub")
if ! grep -Fqx -- "$PUB_KEY" "$AUTH_KEYS"; then printf '%s\n' "$PUB_KEY" >> "$AUTH_KEYS"; fi
echo "Created key and added its public key to $AUTH_KEYS"