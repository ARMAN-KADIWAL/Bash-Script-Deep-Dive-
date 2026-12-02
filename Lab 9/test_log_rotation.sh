#!/bin/bash
set -euo pipefail
base=$(cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf -- "$work"' EXIT
cd "$work"; touch .lab9-logs
bash "$base/logger.sh" 50 app.log
bash "$base/log_rotate.sh" -d . -s 1 -k 2
[[ -s app.log ]]
for i in {1..3}; do
  head -c 1048576 /dev/zero | tr '\0' A > app.log
  cp app.log expected
  bash "$base/log_rotate.sh" -d . -s 1 -k 2
  [[ ! -s app.log ]]
  for a in app.log-*.gz; do gzip -dc "$a" | cmp expected -; done
done
shopt -s nullglob; files=(app.log-*.gz); ((${#files[@]}==2))
if bash "$base/log_rotate.sh" -d . -s abc -k 2; then exit 1; fi
echo 'Rotation, integrity and retention passed'
