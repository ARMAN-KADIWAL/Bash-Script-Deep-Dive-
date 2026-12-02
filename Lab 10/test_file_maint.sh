#!/bin/bash
set -euo pipefail
base=$(cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf -- "$work"' EXIT
cd "$work"; mkdir source
printf 'data\n' > source/a.txt; cp source/a.txt source/b.txt
touch -d '2 days ago' source/b.txt
printf 'old\n' > source/old.log; touch -d '40 days ago' source/old.log
printf 'unique\n' > 'source/with,quote".txt'
bash "$base/file_maint.sh" -s source -o out -e txt -t 30 -n
[[ ! -e out && $(find source -type f | wc -l) == 4 ]]
bash "$base/file_maint.sh" -s source -o out -e txt -t 30
cmp "out/txt/${work#/}/source/a.txt" "out/duplicates/${work#/}/source/b.txt"
mkdir restored; tar -xzf out/archive.tgz -C restored
cmp source/old.log "restored/${work#/}/source/old.log"
python3 - <<'PY'
import csv
rows = list(csv.DictReader(open('out/report.csv')))
assert sorted(r['action'] for r in rows) == ['ARCHIVED', 'DUPLICATE', 'ORGANIZED', 'ORGANIZED']
assert any('with,quote".txt' in r['path'] for r in rows)
PY
if bash "$base/file_maint.sh" -s source -o source/output; then exit 1; fi
if bash "$base/file_maint.sh" -s source -o out; then exit 1; fi
echo 'Dry run, deduplication, organization, archive restore and CSV passed'
