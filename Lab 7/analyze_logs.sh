#!/bin/bash
set -euo pipefail
dir=${1:-backups}
for phrase in 'Starting backup process' 'Backup process completed successfully' 'Backup operation failed'; do
  count=0; if [[ -f $dir/backup.log ]]; then count=$(awk -v p="$phrase" 'index($0,p){n++} END{print n+0}' "$dir/backup.log"); fi
  printf '%s: %s\n' "$phrase" "$count"
done
if [[ -d $dir ]]; then du -sh -- "$dir"; find "$dir" -maxdepth 1 -name 'backup-*.tgz' -type f -print; fi
if [[ -f $dir/backup.err ]]; then tail -n 5 -- "$dir/backup.err"; fi
