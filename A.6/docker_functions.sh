#!/usr/bin/env bash
# Source this file; it intentionally performs no Docker actions on load.
docker_require() {
  command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; return 127; }
  docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; return 1; }
}
docker_pull() {
  local image=${1:-}
  [[ -n $image ]] || { echo "Usage: docker_pull IMAGE" >&2; return 2; }
  docker_require || return
  docker pull "$image"
}
docker_run() {
  local image=${1:-} name=${2:-} port=${3:-}
  [[ -n $image && -n $name ]] || { echo "Usage: docker_run IMAGE NAME [HOST:CONTAINER]" >&2; return 2; }
  docker_require || return
  if docker container inspect "$name" >/dev/null 2>&1; then echo "Container already exists: $name" >&2; return 1; fi
  if [[ -n $port ]]; then docker run -d --name "$name" -p "$port" "$image"; else docker run -d --name "$name" "$image"; fi
}
docker_stop() {
  local name=${1:-}
  [[ -n $name ]] || { echo "Usage: docker_stop NAME" >&2; return 2; }
  docker_require || return
  if docker container inspect "$name" >/dev/null 2>&1; then docker rm -f "$name"; else echo "Container not found: $name"; fi
}
docker_status() {
  docker_require || return
  docker ps --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
}