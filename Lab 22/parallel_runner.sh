#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGETS="$SCRIPT_DIR/targets.txt"
JOBS=5
METHOD=background
usage() { echo "Usage: $0 [--jobs N] [--method background|xargs]"; }
while (($#)); do
  case "$1" in
    --jobs) (($# >= 2)) || exit 2; JOBS=$2; shift ;;
    --method) (($# >= 2)) || exit 2; METHOD=$2; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done
[[ "$JOBS" =~ ^[1-9][0-9]*$ && "$JOBS" -le 32 ]] || { echo "jobs must be 1..32" >&2; exit 2; }
[[ "$METHOD" == background || "$METHOD" == xargs ]] || exit 2
[[ -f "$TARGETS" ]] || exit 1
worker() {
  local item="$1"
  sleep "0.$(( ${#item} % 3 + 1 ))"
  printf '%s,simulated-ok,%s\n' "$item" "$(date -Iseconds)"
}
export -f worker
echo "target,status,timestamp"
if [[ "$METHOD" == xargs ]]; then
  xargs -r -P "$JOBS" -I{} bash -c 'worker "$1"' _ {} < "$TARGETS"
else
  pids=()
  while IFS= read -r item; do
    worker "$item" &
    pids+=("$!")
    if ((${#pids[@]} >= JOBS)); then
      wait "${pids[0]}"
      pids=("${pids[@]:1}")
    fi
  done < "$TARGETS"
  for pid in "${pids[@]}"; do wait "$pid"; done
fi