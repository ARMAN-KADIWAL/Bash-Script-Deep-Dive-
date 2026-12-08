#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
RUNTIME="$SCRIPT_DIR/.runtime"
PID_FILE="$RUNTIME/worker.pid"
LOG_FILE="$RUNTIME/worker.log"
WORKER="$SCRIPT_DIR/worker.sh"
mkdir -p "$RUNTIME"

worker_pid() {
  [[ -f "$PID_FILE" ]] || return 1
  local pid
  read -r pid < "$PID_FILE"
  [[ "$pid" =~ ^[0-9]+$ ]] || return 1
  kill -0 "$pid" 2>/dev/null || return 1
  printf '%s\n' "$pid"
}

case "${1:-}" in
  start)
    if pid=$(worker_pid); then echo "Worker already running: $pid"; exit 0; fi
    rm -f -- "$PID_FILE"
    nohup bash "$WORKER" "WorkerProcess" 1 1000 >> "$LOG_FILE" 2>&1 </dev/null &
    pid=$!
    printf '%s\n' "$pid" > "$PID_FILE"
    sleep 0.2
    if kill -0 "$pid" 2>/dev/null; then echo "Worker started: $pid"; else rm -f "$PID_FILE"; echo "Worker failed to start" >&2; exit 1; fi
    ;;
  stop)
    if ! pid=$(worker_pid); then rm -f -- "$PID_FILE"; echo "Worker is not running"; exit 0; fi
    kill -TERM "$pid"
    for _ in {1..30}; do
      kill -0 "$pid" 2>/dev/null || { rm -f -- "$PID_FILE"; echo "Worker stopped"; exit 0; }
      sleep 0.1
    done
    echo "Worker did not stop within 3 seconds; PID $pid remains" >&2
    exit 1
    ;;
  status)
    if pid=$(worker_pid); then echo "Worker running: $pid"; else echo "Worker stopped"; exit 1; fi
    ;;
  *)
    echo "Usage: $0 {start|stop|status}" >&2
    exit 2
    ;;
esac