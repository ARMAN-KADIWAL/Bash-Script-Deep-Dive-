#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DATA="$SCRIPT_DIR/data.csv"
[[ -f "$DATA" ]] || { echo "Missing data.csv" >&2; exit 1; }

echo "=== Lab 12: Field-Oriented Processing with awk ==="
echo "Name and score:"
awk -F',' 'NR == 1 {print $1 "," $3; next} {print $1 "," $3}' "$DATA"
echo
echo "Average score:"
awk -F',' 'NR > 1 {sum += $3; count++} END {if (count) printf "Average Score: %.2f\n", sum/count; else print "No data"}' "$DATA"
echo
echo "Scores above 80:"
awk -F',' 'NR == 1 {print; next} $3 > 80 {print $0 " <- HIGH SCORE"}' "$DATA"
echo
echo "Formatted report:"
awk -F',' 'BEGIN {printf "%-12s %-6s %-6s\n", "Name", "Age", "Score"; print "---------------------------"}
NR > 1 {printf "%-12s %-6s %-6s\n", $1, $2, $3}' "$DATA"
echo
echo "Performance categories:"
awk -F',' 'NR > 1 {category = ($3 >= 90 ? "Excellent" : ($3 >= 80 ? "Good" : "Needs work")); printf "%-12s %3d %s\n", $1, $3, category}' "$DATA"
echo "=== Lab 12 complete ==="