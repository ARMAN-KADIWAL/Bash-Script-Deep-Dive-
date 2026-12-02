#!/bin/bash
set -euo pipefail
base=$(cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf -- "$work"' EXIT
cd "$work"; mkdir -p sample_data/{documents,config,images} sample_data2
printf 'doc\n' > sample_data/documents/doc.txt
printf 'config\n' > sample_data/config/app.conf
printf 'cache\n' > sample_data/documents/cache.tmp
printf 'custom\n' > sample_data2/data.txt
bash "$base/backup.sh" -c "$base/backup.conf" -n
[[ ! -e backups ]]
for i in 1 2 3; do bash "$base/backup.sh" -c "$base/backup.conf" -k 2; done
shopt -s nullglob; archives=(backups/*.tgz); ((${#archives[@]}==2))
mkdir restored; tar -xzf "${archives[0]}" -C restored
cmp sample_data/documents/doc.txt "restored/${work#/}/sample_data/documents/doc.txt"
[[ ! -e restored/${work#/}/sample_data/documents/cache.tmp ]]
bash "$base/analyze_logs.sh" | grep -F 'Backup process completed successfully: 3'
bash "$base/backup.sh" -c "$base/custom.conf" -s sample_data/documents -d override
[[ $(tar -tzf override/*.tgz) == *doc.txt* ]]
if bash "$base/backup.sh" -s missing -d backups; then exit 1; fi
if bash "$base/backup.sh" -s sample_data -d sample_data/backups; then exit 1; fi
echo 'Backup, restore, exclusions, retention, override and validation passed'
