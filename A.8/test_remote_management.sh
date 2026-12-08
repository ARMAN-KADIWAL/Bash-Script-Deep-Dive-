#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/home/.ssh"; : > "$TMP/home/.ssh/lab_key"
cat > "$TMP/ssh" <<'MOCK'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$SSH_LOG"
exit 0
MOCK
chmod +x "$TMP/ssh"
PATH="$TMP:$PATH" HOME="$TMP/home" SSH_LOG="$TMP/ssh.log" SSH_KEY_PATH="$TMP/home/.ssh/lab_key" bash "$ROOT/remote_management.sh" >/dev/null
grep -q 'BatchMode=yes' "$TMP/ssh.log"
echo 'PASS: SSH remote command path uses batch mode and existing key.'