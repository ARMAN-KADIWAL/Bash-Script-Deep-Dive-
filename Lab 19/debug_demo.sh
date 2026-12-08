#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
if [[ "${1:-}" == "--debug" ]]; then
  exec 3>>"$SCRIPT_DIR/trace.log"
  export BASH_XTRACEFD=3
  PS4='+${BASH_SOURCE##*/}:${LINENO}:${FUNCNAME[0]:-main}: '
  set -x
fi
process_input() {
  local user_input="${1:-}" search_term="${2:-}"
  [[ "$user_input" == "test data" ]] && echo "Found exact match"
  [[ "$search_term" == *important* ]] && echo "Contains important keyword"
  local file
  for file in $user_input; do printf 'Processing: %s\n' "$file"; done
}
validate_number() {
  local num="${1:-}"
  [[ "$num" =~ ^-?[0-9]+$ ]] || { echo "Invalid integer: $num" >&2; return 2; }
  if ((num > 10)); then echo "Number is greater than 10"; else echo "Number is 10 or less"; fi
}
main() {
  echo "Starting debug demonstration"
  process_input "test data" "very important info"
  process_input "file1.txt file2.txt file3.txt" "normal"
  validate_number 5
  validate_number 15
  echo "Debug demonstration complete"
}
main