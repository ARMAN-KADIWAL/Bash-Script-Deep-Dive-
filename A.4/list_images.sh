#!/usr/bin/env bash
set -Eeuo pipefail
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
printf '%-5s %-30s %-18s %-14s %s\n' "NO." "REPOSITORY" "TAG" "IMAGE ID" "SIZE"
printf '%s\n' "$(printf '%0.s-' {1..92})"
count=0
while IFS=$'\t' read -r repo tag image_id size; do
  [[ -n ${image_id:-} ]] || continue
  ((count+=1))
  printf '%-5s %-30.30s %-18.18s %-14s %s\n' "$count" "$repo" "$tag" "$image_id" "$size"
done < <(docker image ls --no-trunc --format '{{.Repository}}\t{{.Tag}}\t{{.ID}}\t{{.Size}}')
echo "Total image rows: $count"