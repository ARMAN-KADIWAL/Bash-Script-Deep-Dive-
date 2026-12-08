#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
DATA_DIR="${HOME}/.local/share/bashtool"
mkdir -p "$BIN_DIR" "$DATA_DIR/lib" "$DATA_DIR/completions"
install -m 0755 "$SCRIPT_DIR/bin/bashtool" "$BIN_DIR/bashtool"
install -m 0644 "$SCRIPT_DIR/lib/common.sh" "$DATA_DIR/lib/common.sh"
install -m 0644 "$SCRIPT_DIR/completions/bashtool" "$DATA_DIR/completions/bashtool"
# The installed executable resolves shared data in this location.
sed -i "s|ROOT_DIR=.*|ROOT_DIR=\"${DATA_DIR}\"|" "$BIN_DIR/bashtool"
echo "Installed bashtool to $BIN_DIR"
echo "Ensure $BIN_DIR is in PATH. To enable completion, source $DATA_DIR/completions/bashtool."