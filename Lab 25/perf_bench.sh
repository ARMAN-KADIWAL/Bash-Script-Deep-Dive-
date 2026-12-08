#!/usr/bin/env bash
set -Eeuo pipefail
LINES="${LINES:-100000}"
[[ "$LINES" =~ ^[1-9][0-9]*$ && "$LINES" -le 1000000 ]] || { echo "LINES must be 1..1000000" >&2; exit 2; }
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
BIG="$TMP_DIR/big.txt"
NUMS="$TMP_DIR/nums.txt"
for ((i=1; i<=LINES; i++)); do
  printf 'This is LINE number %d with MIXED case WORDS and lowercase text\n' "$i"
done > "$BIG"
seq 1 "$LINES" > "$NUMS"

now_ns() { date +%s%N; }
benchmark() {
  local label="$1"; shift
  local start end elapsed
  start=$(now_ns)
  "$@" >/dev/null
  end=$(now_ns)
  elapsed=$((end-start))
  printf '%-30s %.6f seconds\n' "$label" "$(awk -v ns="$elapsed" 'BEGIN {printf "%.6f", ns/1000000000}')"
}
run_tr() { tr '[:upper:]' '[:lower:]' < "$BIG" > /dev/null; }
run_bash_loop() {
  local line
  while IFS= read -r line; do printf '%s\n' "${line,,}"; done < "$BIG" > /dev/null
}
traditional() {
  local n count=0
  while IFS= read -r n; do
    if ((n % 2 == 0 && n % 3 == 0)); then ((count += 1)); fi
  done < "$NUMS"
  printf '%s\n' "$count"
}
comprehension_like() {
  awk '$1 % 2 == 0 && $1 % 3 == 0 {count++} END {print count+0}' "$NUMS"
}
echo "Performance comparison: $LINES lines"
benchmark "tr case conversion" run_tr
benchmark "Bash parameter expansion" run_bash_loop
benchmark "Bash loop filter" traditional
benchmark "awk filter" comprehension_like
echo "Benchmark complete. Temporary data will be removed."