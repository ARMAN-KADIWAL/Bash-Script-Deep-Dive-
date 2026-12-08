#!/usr/bin/env bash
set -Eeuo pipefail
command -v docker >/dev/null 2>&1 || { echo "Docker CLI not found" >&2; exit 127; }
docker info >/dev/null 2>&1 || { echo "Docker daemon unavailable or access denied" >&2; exit 1; }
mapfile -t IMAGE_IDS < <(docker image ls -q --no-trunc | awk '!seen[$0]++')
if ((${#IMAGE_IDS[@]} == 0)); then echo "No Docker images found."; exit 0; fi
printf 'Docker images available for removal:\n'
for i in "${!IMAGE_IDS[@]}"; do printf '%2d) %s\n' "$((i+1))" "${IMAGE_IDS[$i]}"; done
while true; do
  read -r -p "Select image number, 'all', or 'q' to quit: " choice
  case $choice in
    q|Q) echo "No more images selected."; exit 0 ;;
    all|ALL) selected=("${IMAGE_IDS[@]}"); break ;;
    ''|*[!0-9]*) echo "Enter a listed number, all, or q." ;;
    *)
      if (( choice >= 1 && choice <= ${#IMAGE_IDS[@]} )); then selected=("${IMAGE_IDS[$((choice-1))]}"); break; else echo "Selection out of range."; fi
      ;;
  esac
done
for image_id in "${selected[@]}"; do
  if docker image inspect "$image_id" >/dev/null 2>&1; then
    read -r -p "Remove image $image_id? (y/N): " confirm
    case $confirm in y|Y) docker image rm "$image_id" || echo "Docker could not remove $image_id (possibly in use)." ;; *) echo "Skipped $image_id" ;; esac
  else echo "Image no longer exists: $image_id"; fi
done
echo "Image selection process completed."