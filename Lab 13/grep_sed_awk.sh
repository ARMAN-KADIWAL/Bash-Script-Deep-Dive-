#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG="$SCRIPT_DIR/logs.txt"
OUT="$SCRIPT_DIR/errors_cleaned.txt"
[[ -f "$LOG" ]] || { echo "Missing logs.txt. Run generate_logs.sh first." >&2; exit 1; }

grep 'ERROR' "$LOG" |
  sed -E 's/[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}/DATE_REMOVED/' |
  awk '
    BEGIN { print "=== ERROR ANALYSIS REPORT ==="; print "Module Error Counts:" }
    {
      split($0, parts, /[\[\]]/)
      module = parts[2]
      if (module ~ /^[A-Z_]+$/) {
        count[module]++
        total++
      }
      print
    }
    END {
      print "--- Counts ---"
      for (module in count) printf "%-15s %d\n", module, count[module]
      printf "Total ERROR entries: %d\n", total
    }
  ' > "$OUT"
cat "$OUT"
echo "Saved report to $OUT"