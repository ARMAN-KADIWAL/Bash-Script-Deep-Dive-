#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/docker" <<'MOCK'
#!/usr/bin/env bash
case "$1 $2" in
 'info ') exit 0 ;;
 'image ls')
   if [[ ${3:-} == -q ]]; then printf 'sha256:one\nsha256:two\n'; else printf 'nginx\tlatest\tsha256:one\t20MB\nalpine\t3.20\tsha256:two\t8MB\n'; fi ;;
 'image inspect'|'image rm') exit 0 ;;
 *) exit 0 ;;
esac
MOCK
chmod +x "$TMP/docker"
LIST_OUTPUT=$(PATH="$TMP:$PATH" bash "$ROOT/list_images.sh")
[[ $LIST_OUTPUT == *nginx* ]]
printf 'all\ny\ny\n' | PATH="$TMP:$PATH" bash "$ROOT/remove_images.sh" >/dev/null
echo 'PASS: image listing and interactive selection/removal paths.'