#!/usr/bin/env bash
set -Eeuo pipefail
tmpdir="$(mktemp -d)"
fifo="$tmpdir/work"
trap 'rm -rf "$tmpdir"' EXIT
mkfifo "$fifo"
exec 9<>"$fifo"
worker_count=3
for ((i=1; i<=worker_count; i++)); do
  (
    while IFS= read -r task <&9; do
      [[ "$task" == STOP ]] && exit 0
      printf 'worker-%d processed %s\n' "$i" "$task"
      sleep 0.1
    done
  ) &
  pids+=("$!")
done
for task in {1..10}; do printf 'task-%02d\n' "$task" >&9; done
for _ in "${pids[@]}"; do printf 'STOP\n' >&9; done
for pid in "${pids[@]}"; do wait "$pid"; done
echo "Worker pool completed"