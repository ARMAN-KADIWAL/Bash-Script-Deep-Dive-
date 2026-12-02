#!/bin/bash
set -Eeuo pipefail
umask 077
SRC_DIRS=() EXCLUDES=() DEST_DIR='' KEEP_COUNT=5 DRY_RUN=false CONFIG_FILE=''
usage() { echo 'Usage: backup.sh -s dir [-s dir] -d dest [-e pattern] [-k count] [-c trusted.conf] [-n]'; }
while getopts ':s:d:e:k:c:nh' opt; do case $opt in c) CONFIG_FILE=$OPTARG;; h) usage; exit 0;; \?|:) usage >&2; exit 2;; esac; done
if [[ -n $CONFIG_FILE ]]; then source "$CONFIG_FILE"; fi
OPTIND=1; cli_src=() cli_ex=()
while getopts ':s:d:e:k:c:nh' opt; do case $opt in s) cli_src+=("$OPTARG");; d) DEST_DIR=$OPTARG;; e) cli_ex+=("$OPTARG");; k) KEEP_COUNT=$OPTARG;; n) DRY_RUN=true;; esac; done
((${#cli_src[@]}==0)) || SRC_DIRS=("${cli_src[@]}")
((${#cli_ex[@]}==0)) || EXCLUDES=("${cli_ex[@]}")
shift "$((OPTIND-1))"
(($#==0 && ${#SRC_DIRS[@]}>0)) && [[ -n $DEST_DIR && $KEEP_COUNT =~ ^[1-9][0-9]{0,5}$ ]] || { usage >&2; exit 2; }
DEST_DIR=$(realpath -m -- "$DEST_DIR")
args=(); for pattern in "${EXCLUDES[@]}"; do args+=(--exclude="$pattern"); done
for src in "${SRC_DIRS[@]}"; do
  [[ -d $src ]] || { echo 'Source missing' >&2; exit 2; }
  src=$(realpath -- "$src")
  [[ $src != / && $DEST_DIR != "$src" && $DEST_DIR != "$src/"* ]] || exit 2
  args+=(-C / "${src#/}")
done
if $DRY_RUN; then printf 'PLAN: tar %q ' "${args[@]}"; printf '\nDestination: %s\n' "$DEST_DIR"; exit 0; fi
mkdir -p -- "$DEST_DIR"
exec 9>"$DEST_DIR/.backup.lock"; flock -x 9
log() { printf '[%s] %s\n' "$(date -u +%FT%TZ)" "$*" | tee -a "$DEST_DIR/backup.log"; }
archive=$(mktemp "$DEST_DIR/.pending.XXXXXXXX")
trap 'rm -f -- "$archive"' EXIT
log 'Starting backup process'
if ! tar -czf "$archive" "${args[@]}" 2>>"$DEST_DIR/backup.err" || ! tar -tzf "$archive" >/dev/null; then log 'Backup operation failed'; exit 1; fi
name="$DEST_DIR/backup-$(date -u +%Y%m%d-%H%M%S)-${archive##*.}.tgz"
mv -T -- "$archive" "$name"
log "Backup process completed successfully: $name"
mapfile -d '' -t files < <(find "$DEST_DIR" -maxdepth 1 -type f -name 'backup-????????-??????-????????.tgz' -printf '%T@ %p\0' | sort -zrn)
for ((i=KEEP_COUNT;i<${#files[@]};i++)); do rm -- "${files[i]#* }"; done
