#!/usr/bin/env bash
set -Eeuo pipefail

APPLY=false
if [[ ${1:-} == "--apply" ]]; then APPLY=true; elif [[ $# -gt 0 ]]; then echo "Usage: $0 [--apply]" >&2; exit 2; fi
PACKAGES=(openssh-server net-tools curl wget docker.io git vim nano tree htop jq)

printf 'Packages planned: %s\n' "${PACKAGES[*]}"
printf 'Workspace: %s\n' "$HOME/lab-workspace/{scripts,docker-projects}"
if ! $APPLY; then
  echo "Preview only. Re-run with --apply (and sudo) to install packages and enable services."
  exit 0
fi
if (( EUID != 0 )); then echo "Run with sudo: sudo $0 --apply" >&2; exit 1; fi
command -v apt-get >/dev/null || { echo "apt-get is required" >&2; exit 1; }
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y "${PACKAGES[@]}"
if command -v systemctl >/dev/null; then
  systemctl enable --now ssh
  systemctl enable --now docker
fi
TARGET_USER=${SUDO_USER:-}
if [[ -n $TARGET_USER && $TARGET_USER != root ]] && id "$TARGET_USER" >/dev/null 2>&1; then
  usermod -aG docker "$TARGET_USER"
  USER_HOME=$(getent passwd "$TARGET_USER" | cut -d: -f6)
  install -d -o "$TARGET_USER" -g "$TARGET_USER" "$USER_HOME/lab-workspace/scripts" "$USER_HOME/lab-workspace/docker-projects"
else
  echo "No non-root invoking user detected; create the workspace as your normal user."
fi
echo "Setup completed. Log out and back in for docker group membership to apply."