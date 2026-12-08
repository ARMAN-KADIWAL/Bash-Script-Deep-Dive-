#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_NAME="$(basename "${BASH_SOURCE[0]}")"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cleanup() {
  local code=$?
  if ((code != 0)); then printf 'Script %s exited with status %d\n' "$SCRIPT_NAME" "$code" >&2; fi
}
on_error() {
  local code=$?
  printf '{"ts":"%s","file":"%s","line":%s,"exit":%s}\n' "$(date -Is)" "${BASH_SOURCE[1]:-${BASH_SOURCE[0]}}" "$LINENO" "$code" >&2
}
trap on_error ERR
trap cleanup EXIT

require() {
  local cmd="${1:?command name required}"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    printf "Error: required command '%s' not found\n" "$cmd" >&2
    return 127
  fi
  printf "Command available: %s\n" "$cmd"
}

with_retry() {
  local max_attempts="${1:-3}" delay="${2:-1}"
  shift 2
  [[ "$max_attempts" =~ ^[1-9][0-9]*$ && "$delay" =~ ^[0-9]+$ ]] || return 2
  local attempt=1
  until "$@"; do
    local rc=$?
    if ((attempt >= max_attempts)); then
      printf 'Command failed after %d attempt(s), status %d\n' "$attempt" "$rc" >&2
      return "$rc"
    fi
    printf 'Attempt %d failed; retrying in %ss\n' "$attempt" "$delay" >&2
    sleep "$delay"
    ((attempt += 1))
  done
}

main() {
  echo "Starting error handling demonstration: $SCRIPT_NAME"
  require bash
  require date
  with_retry 3 1 true
  if command -v timeout >/dev/null 2>&1; then
    timeout 2s bash -c 'printf "Timeout utility available\n"'
  else
    echo "timeout command not installed; optional timeout demo skipped"
  fi
  echo "Error handling demonstration completed"
}
main "$@"