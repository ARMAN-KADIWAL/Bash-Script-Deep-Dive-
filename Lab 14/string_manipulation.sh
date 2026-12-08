#!/usr/bin/env bash
set -Eeuo pipefail

user_input="${1-}"
if [[ -z "$user_input" ]]; then
  read -r -p "Enter a string: " user_input
fi

string_length=${#user_input}
substring=${user_input:2:4}
modified_string=${user_input//abc/xyz}

printf 'You entered: %s\n' "$user_input"
printf 'The length of the string is: %s\n' "$string_length"
printf 'Substring from position 2 to 5 is: %s\n' "$substring"
printf 'Modified string: %s\n' "$modified_string"

sample="abcabc"
printf 'Replace all matches: %s\n' "${sample//abc/xyz}"
printf 'Replace first match: %s\n' "${sample/abc/xyz}"