#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/home" "$TMP/bin"
cat > "$TMP/bin/ssh-keygen" <<'MOCK'
#!/usr/bin/env bash
while (($#)); do if [[ $1 == -f ]]; then shift; KEY=$1; fi; shift; done
printf 'private-key\n' > "$KEY"; printf 'ssh-ed25519 AAAATEST deploy-key\n' > "$KEY.pub"
MOCK
cat > "$TMP/bin/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1" in info|pull|run) exit 0;; container) exit 1;; *) exit 0;; esac
MOCK
cat > "$TMP/bin/curl" <<'MOCK'
#!/usr/bin/env bash
exit 0
MOCK
chmod +x "$TMP/bin/"*
HOME="$TMP/home" PATH="$TMP/bin:$PATH" SSH_KEY_PATH="$TMP/home/.ssh/lab_key" TMPDIR="$TMP" bash "$ROOT/infrastructure_deploy.sh" >/dev/null
[[ -f "$TMP/local-instance.info" && -f "$TMP/home/.ssh/authorized_keys" ]]
echo 'PASS: local marker, SSH key preparation and mocked Docker deployment.'