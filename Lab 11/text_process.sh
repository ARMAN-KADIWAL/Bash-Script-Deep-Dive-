#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DATA_FILE="${1:-$SCRIPT_DIR/sample.txt}"
[[ -f "$DATA_FILE" ]] || { echo "Input file not found: $DATA_FILE" >&2; exit 1; }
record_filter='^[[:alpha:]]+ [[:alpha:]]+ [0-9]+ [^[:space:]]+@[^[:space:]]+$'

echo "=== Lab 11: Text Processing with Bash ==="
echo "Input: $DATA_FILE"
echo
echo "Names (first field):"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f1
echo
echo "Ages (third field):"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f3
echo
echo "Email addresses:"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f4
echo
echo "Names sorted alphabetically:"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f1 | sort
echo
echo "Ages sorted numerically (ascending):"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f3 | sort -n
echo
echo "Ages sorted numerically (descending):"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f3 | sort -nr
echo
echo "Duplicate first names:"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f1 | sort | uniq -c | awk '$1 > 1'
echo
echo "Duplicate ages:"
grep -E "$record_filter" "$DATA_FILE" | cut -d' ' -f3 | sort -n | uniq -c | awk '$1 > 1'
echo
echo "Lines mentioning Linux or Bash:"
grep -Ei 'linux|bash' "$DATA_FILE" || true
echo
echo "Top 5 frequent words:"
tr '[:upper:]' '[:lower:]' < "$DATA_FILE" |
  tr -cs '[:alnum:]' '\n' |
  sed '/^$/d' |
  sort | uniq -c | sort -nr | head -5
echo
echo "=== Lab 11 complete ==="