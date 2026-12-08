#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
mkdir -p "$LOG_DIR"
PID_FILE="$LOG_DIR/worker.pid"
WORKER="$SCRIPT_DIR/worker.sh"
guard_log() { printf '[%s] PROC: %s\n' "$(date -Iseconds)" "$*" | tee -a "$LOG_DIR/process.log"; }
worker_pid() {
  [[ -f "$PID_FILE" ]] || return 1
  local pid; read -r pid < "$PID_FILE"
  [[ "$pid" =~ ^[0-9]+$ ]] && kill -0 "$pid" 2>/dev/null || return 1
  printf '%s\n' "$pid"
}
start_worker() {
  local pid
  if pid=$(worker_pid); then guard_log "Worker already running: $pid"; return 0; fi
  rm -f "$PID_FILE"
  nohup bash "$WORKER" >> "$LOG_DIR/worker.log" 2>&1 </dev/null &
  pid=$!; printf '%s\n' "$pid" > "$PID_FILE"
  guard_log "Started worker PID $pid"
}
stop_worker() {
  local pid
  if ! pid=$(worker_pid); then rm -f "$PID_FILE"; guard_log "Worker not running"; return 0; fi
  kill -TERM "$pid"
  for _ in {1..30}; do
    if ! kill -0 "$pid" 2>/dev/null; then rm -f "$PID_FILE"; guard_log "Stopped worker"; return 0; fi
    sleep 0.1
  done
  guard_log "Worker still running PID $pid"; return 1
}
worker_status() { local pid; if pid=$(worker_pid); then echo "running ($pid)"; else echo "stopped"; return 1; fi; }
case "${1:-status}" in
  start) start_worker ;;
  stop) stop_worker ;;
  status) worker_status ;;
  *) echo "Usage: $0 {start|stop|status}" >&2; exit 2 ;;
esac