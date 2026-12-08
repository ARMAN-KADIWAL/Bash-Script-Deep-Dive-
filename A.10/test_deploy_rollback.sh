#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/bin" "$TMP/state"
cat > "$TMP/bin/docker" <<'MOCK'
#!/usr/bin/env bash
STATE=${MOCK_STATE:?}
exists() { [[ -f "$STATE/$1" ]]; }
case "$1" in
 info|pull|stop|start) exit 0 ;;
 container) [[ $2 == inspect ]] && exists "$3" ;;
 run) touch "$STATE/webapp-prod" ;;
 rename) mv "$STATE/$2" "$STATE/$3" ;;
 rm) NAME=${@: -1}; rm -f "$STATE/$NAME" ;;
 *) exit 0 ;;
esac
MOCK
cat > "$TMP/bin/curl" <<'MOCK'
#!/usr/bin/env bash
[[ ${MOCK_CURL_FAIL:-0} != 1 ]]
MOCK
cat > "$TMP/bin/sleep" <<'MOCK'
#!/usr/bin/env bash
exit 0
MOCK
chmod +x "$TMP/bin/"*
export PATH="$TMP/bin:$PATH" MOCK_STATE="$TMP/state"
bash "$ROOT/deploy.sh" v1.0 >/dev/null
[[ -f "$TMP/state/webapp-prod" ]]
# A failing health check must restore the previous container automatically.
if MOCK_CURL_FAIL=1 bash "$ROOT/deploy.sh" v1.5 >/dev/null 2>&1; then echo "Expected deployment health check to fail" >&2; exit 1; fi
[[ -f "$TMP/state/webapp-prod" && ! -f "$TMP/state/webapp-prod-backup" ]]
bash "$ROOT/deploy.sh" v2.0 >/dev/null
[[ -f "$TMP/state/webapp-prod" && ! -f "$TMP/state/webapp-prod-backup" ]]
# Simulate a current deployment with a retained backup, then validate manual rollback.
touch "$TMP/state/webapp-prod-backup"
bash "$ROOT/rollback.sh" >/dev/null
[[ -f "$TMP/state/webapp-prod" && ! -f "$TMP/state/webapp-prod-backup" ]]
echo 'PASS: deployment, replacement of current container and manual rollback paths.'