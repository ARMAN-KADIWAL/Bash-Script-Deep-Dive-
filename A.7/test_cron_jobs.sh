#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
printf '0 1 * * * /usr/local/bin/unrelated-job\n' > "$TMP/crontab"
cat > "$TMP/crontab".bin <<'MOCK'
#!/usr/bin/env bash
FILE=${MOCK_CRONTAB_FILE:?}
case ${1:-} in
 -l) cat "$FILE" ;;
 *) cp "$1" "$FILE" ;;
esac
MOCK
chmod +x "$TMP/crontab".bin
mkdir -p "$TMP/bin"; mv "$TMP/crontab".bin "$TMP/bin/crontab"
PATH="$TMP/bin:$PATH" MOCK_CRONTAB_FILE="$TMP/crontab" SCRIPT_DIR_OVERRIDE="$ROOT" bash "$ROOT/cron_jobs.sh" install >/dev/null
grep -q 'unrelated-job' "$TMP/crontab"; grep -q 'BEGIN BASH-DOCKER-LAB JOBS' "$TMP/crontab"
PATH="$TMP/bin:$PATH" MOCK_CRONTAB_FILE="$TMP/crontab" SCRIPT_DIR_OVERRIDE="$ROOT" bash "$ROOT/cron_jobs.sh" uninstall >/dev/null
grep -q 'unrelated-job' "$TMP/crontab"; ! grep -q 'BASH-DOCKER-LAB JOBS' "$TMP/crontab"
echo 'PASS: cron install/uninstall preserves unrelated entries.'