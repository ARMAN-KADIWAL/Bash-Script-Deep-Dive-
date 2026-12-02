#!/bin/bash
set -euo pipefail
umask 077
sources=() out='' days='' extensions='' dry=false
usage() { echo 'Usage: file_maint.sh -s dir [-s dir] -o new-output [-t days] [-e "txt pdf"] [-n]'; }
while getopts ':s:o:t:e:nh' opt; do case $opt in s) sources+=("$OPTARG");; o) out=$OPTARG;; t) days=$OPTARG;; e) extensions=$OPTARG;; n) dry=true;; h) usage; exit 0;; *) usage >&2; exit 2;; esac; done
((${#sources[@]}>0)) && [[ -n $out && ! -e $out && ! -L $out ]] || exit 2
[[ -z $days || $days =~ ^[0-9]{1,5}$ ]] || exit 2
read -ra exts <<< "$extensions"; for ext in "${exts[@]}"; do [[ $ext =~ ^[a-zA-Z0-9]+$ ]] || exit 2; done
out=$(realpath -m -- "$out"); declare -A seen=() selected=(); files=()
for src in "${sources[@]}"; do
  [[ -d $src ]] || exit 2; src=$(realpath -- "$src")
  [[ $src != / && $out != "$src" && $out != "$src/"* && $src != "$out/"* ]] || exit 2
  while IFS= read -r -d '' p; do [[ ${selected[$p]+yes} ]] || { selected[$p]=1; files+=("$p"); }; done < <(find "$src" -type f -print0 | sort -z)
done
if ! $dry; then mkdir -p -- "$out"; printf 'path,action,size,mtime,hash\n' > "$out/report.csv"; fi
report() { local p=$1 action=$2 hash=$3; printf '%s: %s\n' "$action" "$p"; if ! $dry; then printf '"%s",%s,%s,%s,%s\n' "${p//\"/\"\"}" "$action" "$(stat -c%s -- "$p")" "$(stat -c%Y -- "$p")" "$hash" >> "$out/report.csv"; printf '%s %s\n' "$action" "$p" >> "$out/toolkit.log"; fi; }
relocate() { local p=$1 group=$2; if ! $dry; then local dest="$out/$group/${p#/}"; mkdir -p -- "$(dirname -- "$dest")"; [[ ! -e $dest && ! -L $dest ]] || exit 1; mv -nT -- "$p" "$dest"; [[ ! -e $p ]]; fi; }
archive_files=()
for p in "${files[@]}"; do
  [[ -f $p && ! -L $p ]] || exit 1
  hash=$(sha256sum < "$p"); hash=${hash%% *}
  if [[ ! ${seen[$hash]+yes} || $p -nt ${seen[$hash]} ]]; then seen[$hash]=$p; fi
done
for p in "${files[@]}"; do
  hash=$(sha256sum < "$p"); hash=${hash%% *}
  if [[ ${seen[$hash]} != "$p" ]] && cmp -s -- "$p" "${seen[$hash]}"; then report "$p" DUPLICATE "$hash"; relocate "$p" duplicates; fi
done
for p in "${files[@]}"; do
  [[ -f $p && ! -L $p ]] || continue
  hash=$(sha256sum < "$p"); hash=${hash%% *}
  if [[ ${seen[$hash]} != "$p" ]] && $dry && cmp -s -- "$p" "${seen[$hash]}"; then continue; fi
  ext=${p##*.}; handled=false
  for wanted in "${exts[@]}"; do if [[ $ext == "$wanted" ]]; then report "$p" ORGANIZED "$hash"; relocate "$p" "$ext"; handled=true; break; fi; done
  $handled && continue
  if [[ -n $days && -n $(find "$p" -maxdepth 0 -mtime "+$((10#$days))" -print) ]]; then report "$p" ARCHIVED "$hash"; archive_files+=("${p#/}"); fi
done
if ! $dry && ((${#archive_files[@]}>0)); then
  printf '%s\0' "${archive_files[@]}" | tar -C / -czf "$out/archive.tgz" --null -T -
  tar -tzf "$out/archive.tgz" >/dev/null
  # Retain archived originals for recovery; no permanent deletion.
fi
echo 'File maintenance complete'
