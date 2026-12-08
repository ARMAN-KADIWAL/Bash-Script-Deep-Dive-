#!/usr/bin/env bash
set -Eeuo pipefail
readonly GREEN=$'\033[0;32m'
readonly RED=$'\033[0;31m'
readonly RESET=$'\033[0m'
info() { printf '%sINFO:%s %s\n' "$GREEN" "$RESET" "$*"; }
error() { printf '%sERROR:%s %s\n' "$RED" "$RESET" "$*" >&2; }
create_template() {
  local target="$1" tmp
  [[ ! -e "$target" && ! -L "$target" ]] || { error "Refusing to overwrite: $target"; return 1; }
  tmp="$(mktemp "${target}.XXXXXX")"
  {
    printf '#!/usr/bin/env bash\n'
    printf 'set -Eeuo pipefail\n\n'
    printf 'main() {\n  echo "Hello from %s"\n}\n\nmain "$@"\n' "$(basename "$target")"
  } > "$tmp"
  chmod 755 "$tmp"
  mv -- "$tmp" "$target"
  info "Created template: $target"
}
validate_script() {
  local script="$1"
  [[ -f "$script" && ! -L "$script" ]] || { error "Not a regular script file: $script"; return 1; }
  bash -n "$script"
  info "Syntax OK: $script"
}