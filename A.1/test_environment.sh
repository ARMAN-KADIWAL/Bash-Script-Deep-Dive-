#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/bin" "$TMP/home"
cat > "$TMP/bin/ssh-keygen" <<'MOCK'
#!/usr/bin/env bash
while (($#)); do if [[ $1 == -f ]]; then shift; KEY=$1; fi; shift; done
printf 'private-test-key\n' > "$KEY"
printf 'ssh-ed25519 AAAATEST mock-key\n' > "$KEY.pub"
MOCK
chmod +x "$TMP/bin/ssh-keygen"
HOME="$TMP/home" PATH="$TMP/bin:$PATH" bash "$ROOT/create_lab_key.sh" >/dev/null
[[ -f "$TMP/home/.ssh/lab_key" && -f "$TMP/home/.ssh/authorized_keys" ]]
[[ $(stat -c '%a' "$TMP/home/.ssh/authorized_keys") == 600 ]]
if HOME="$TMP/home" PATH="$TMP/bin:$PATH" bash "$ROOT/create_lab_key.sh" >/dev/null 2>&1; then echo 'Existing key was overwritten' >&2; exit 1; fi
bash "$ROOT/setup_environment.sh" >/dev/null
echo 'PASS: safe SSH key creation, permission check and setup preview.'