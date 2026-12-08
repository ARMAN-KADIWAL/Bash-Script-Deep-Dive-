#!/usr/bin/env bash
set -u
WORKSPACE="$HOME/lab-workspace"
failed=0
check_command() { if command -v "$1" >/dev/null 2>&1; then printf 'OK   command: %s\n' "$1"; else printf 'MISS command: %s\n' "$1"; failed=1; fi; }
check_command ssh
check_command ssh-keygen
check_command docker
check_command git
check_command vim
check_command nano
check_command tree
check_command htop
check_command jq
if command -v systemctl >/dev/null 2>&1; then
  for service in ssh docker; do
    state=$(systemctl is-active "$service" 2>/dev/null || true)
    printf '%-4s service: %s\n' "$([[ $state == active ]] && echo OK || echo CHECK)" "$service ($state)"
    [[ $state == active ]] || failed=1
  done
else
  echo "CHECK systemd is unavailable; service status was not checked."
fi
if [[ -d $WORKSPACE/scripts && -d $WORKSPACE/docker-projects ]]; then echo "OK   workspace: $WORKSPACE"; else echo "MISS workspace: $WORKSPACE"; failed=1; fi
exit "$failed"