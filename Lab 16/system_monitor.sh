#!/usr/bin/env bash
set -Eeuo pipefail
echo "=== Process Monitor ==="
printf 'Timestamp: %s\n' "$(date -Iseconds)"
echo
ps -eo pid,ppid,ni,stat,comm --sort=-%cpu | head -15
echo
printf 'Total processes: '
ps -e --no-headers | wc -l