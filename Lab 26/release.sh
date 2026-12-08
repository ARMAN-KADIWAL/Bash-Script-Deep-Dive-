#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR" && pwd)"
VERSION="${1:-1.0.0}"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Version must be semantic x.y.z" >&2; exit 2; }
mkdir -p "$ROOT_DIR/dist"
archive="$ROOT_DIR/dist/bashtool-$VERSION.tar.gz"
tar -czf "$archive" --exclude='./dist' --exclude='./.git' -C "$ROOT_DIR" bin lib tests completions install.sh uninstall.sh README.md Makefile
tar -tzf "$archive" >/dev/null
echo "Created $archive"