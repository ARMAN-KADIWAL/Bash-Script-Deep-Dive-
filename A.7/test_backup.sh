#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/home/docker-automation/webapp-data" "$TMP/bin"
printf '<h1>Backup fixture</h1>\n' > "$TMP/home/docker-automation/webapp-data/index.html"
cat > "$TMP/bin/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1" in
 info) exit 0 ;;
 container) exit 0 ;;
 commit) echo 'mock-image-id' ;;
 save)
   while (($#)); do if [[ $1 == -o ]]; then shift; printf 'mock-image-tar\n' > "$1"; fi; shift; done ;;
 *) exit 0 ;;
esac
MOCK
chmod +x "$TMP/bin/docker"
HOME="$TMP/home" PATH="$TMP/bin:$PATH" BACKUP_DIR="$TMP/backups" PROJECT_DIR="$TMP/home/docker-automation" CONTAINER_NAME=sample-webapp bash "$ROOT/backup-script.sh" >/dev/null
compgen -G "$TMP/backups/sample-webapp-*.tar" >/dev/null
compgen -G "$TMP/backups/sample-webapp-data-*.tar.gz" >/dev/null
echo 'PASS: image archive and bind-mounted data archive are created.'