#!/usr/bin/env bash
set -Eeuo pipefail
for name in web-app remote-app; do
  if docker container inspect "$name" >/dev/null 2>&1; then docker rm -f "$name"; else echo "No container to remove: $name"; fi
done
rm -f -- "${TMPDIR:-/tmp}/local-instance.info"
echo "Lab containers and marker cleaned up. SSH keys were retained."