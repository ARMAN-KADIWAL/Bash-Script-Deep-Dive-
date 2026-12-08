#!/usr/bin/env bash
set -Eeuo pipefail
value="test data"
if [[ "$value" == "test data" ]]; then
  echo "Quoted comparison matched"
fi
number=15
if ((number > 10)); then
  echo "$number is greater than 10"
fi