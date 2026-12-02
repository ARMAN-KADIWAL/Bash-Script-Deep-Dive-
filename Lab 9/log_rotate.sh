#!/bin/bash
set -euo pipefail
umask 077
dir='' size='' keep=''
usage() { echo 'Usage: log_rotate.sh -d marked-lab-directory -s MiB -k keep-per-log'; }
while getopts ':d:s:k:h' opt; do case $opt in d) dir=$OPTARG;; s) size=$OPTARG;; k) keep=$OPTARG;; h) usage; exit 0;; *) usage >&2; exit 2;; esac; done
[[ -d $dir && $size =~ ^[1-9][0-9]{0,5}$ && $keep =~ ^[1-9][0-9]{0,5}$ ]] || exit 2
cd -- "$dir"; [[ -f .lab9-logs && ! -L .lab9-logs && -O . && $(pwd -P) != / && $(pwd -P) != /var/log ]] || exit 2
exec 9>.rotate.lock; flock -x 9
shopt -s nullglob
for file in *.log; do
  [[ -f $file && ! -L $file && $(stat -c%h -- "$file") == 1 ]] || continue
  bytes=$(stat -c%s -- "$file")
  if ((bytes >= size*1024*1024)); then
    archive=$(mktemp "./.${file}.XXXXXXXX")
    if gzip -c -- "$file" > "$archive" && gzip -t "$archive" && gzip -dc "$archive" | cmp -s -- "$file" -; then
      name="${file}-$(date -u +%Y%m%d-%H%M%S)-${archive##*.}.gz"
      mv -T -- "$archive" "$name"; : > "$file"
      echo "Rotated: $file -> $name"
    else rm -f -- "$archive"; exit 1; fi
  fi
  archives=("$file"-????????-??????-????????.gz)
  if ((${#archives[@]}>keep)); then
    mapfile -d '' -t sorted < <(for a in "${archives[@]}"; do [[ -f $a && ! -L $a ]] && printf '%s %s\0' "$(stat -c%y -- "$a")" "$a"; done | sort -zr)
    for ((i=keep;i<${#sorted[@]};i++)); do rm -- "${sorted[i]#* * * }"; done
  fi
done
printf '%-35s %12s\n' File Bytes
for file in *.log *.gz; do [[ -f $file && ! -L $file ]] && printf '%-35s %12s\n' "$file" "$(stat -c%s -- "$file")"; done
