#!/usr/bin/env bash
set -Eeuo pipefail
rm -f -- "${HOME}/.local/bin/bashtool"
rm -rf -- "${HOME}/.local/share/bashtool"
echo "Removed the user-local bashtool installation"