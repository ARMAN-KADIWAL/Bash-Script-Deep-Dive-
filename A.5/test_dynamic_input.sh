#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1" in info|pull|run|ps) exit 0;; container) exit 1;; *) exit 0;; esac
MOCK
chmod +x "$TMP/docker"
printf 'nginx:alpine\n' | PATH="$TMP:$PATH" bash "$ROOT/docker_pull.sh" >/dev/null
printf 'nginx:alpine\nn\n' | PATH="$TMP:$PATH" bash "$ROOT/docker_manager.sh" >/dev/null
if printf '\n' | PATH="$TMP:$PATH" bash "$ROOT/docker_pull.sh" >/dev/null 2>&1; then echo 'Empty input was accepted' >&2; exit 1; fi
echo 'PASS: valid image input, optional run choice and empty-input rejection.'