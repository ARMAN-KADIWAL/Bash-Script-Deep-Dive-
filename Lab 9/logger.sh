#!/bin/bash
set -euo pipefail
n=${1:-100}; file=${2:-app.log}
[[ $n =~ ^[1-9][0-9]{0,5}$ && $file != */* && $file == *.log && ! -L $file && -f .lab9-logs ]] || exit 2
exec 9>.rotate.lock; flock -x 9
levels=(INFO WARNING ERROR DEBUG CRITICAL NOTICE)
for ((i=1;i<=n;i++)); do printf '[%(%F %T)T] [%s] [Session:%08x] Synthetic application event - Entry #%s\n' -1 "${levels[RANDOM%6]}" "$RANDOM" "$i"; done >> "$file"
printf 'Generated %s entries; bytes=%s\n' "$n" "$(stat -c%s -- "$file")"
