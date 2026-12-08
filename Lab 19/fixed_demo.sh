#!/usr/bin/env bash
set -Eeuo pipefail
process_input() {
  local user_input="$1" search_term="$2"
  if [[ "$user_input" == "test data" ]]; then echo "Found exact match"; fi
  if [[ "$search_term" == *important* ]]; then echo "Contains important keyword"; fi
  read -r -a files <<< "$user_input"
  printf 'Processing: %s\n' "${files[@]}"
}
validate_number() {
  local num="$1"
  [[ "$num" =~ ^-?[0-9]+$ ]] || { echo "Please provide an integer" >&2; return 2; }
  if ((num > 10)); then echo "Number is greater than 10"; else echo "Number is 10 or less"; fi
}
process_input "test data" "very important info"
process_input "file1.txt file2.txt" "normal"
validate_number 5
validate_number 15