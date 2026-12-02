#!/bin/bash
set -Eeuo pipefail
trap 'echo "Error at line $LINENO" >&2' ERR
create_workspace() { WORK=$(mktemp -d "$PWD/work.XXXXXXXX"); mkdir -p "$WORK"/{in,out,tmp/.trash}; echo "Workspace: $WORK"; }
create_sample_files() {
  printf 'This is the first line of file1\n' > "$WORK/in/file1.txt"
  printf 'This is the second line of file1\n' >> "$WORK/in/file1.txt"
  printf 'Configuration settings\nAdditional configuration\n' > "$WORK/in/config.txt"
  for i in {1..10}; do printf 'Log entry %s: %s\n' "$i" "$(date)"; done > "$WORK/in/data.log"
}
read_file_content() { local line n=0; while IFS= read -r line || [[ -n $line ]]; do n=$((n+1)); printf 'Line %s: %s\n' "$n" "$line"; done < "$1"; echo "Total lines read: $n"; }
test_file_properties() { local p=$1; if [[ -L $p ]]; then echo 'Symbolic link'; elif [[ -f $p ]]; then echo 'Regular file'; elif [[ -d $p ]]; then echo 'Directory'; else echo 'Missing'; return 0; fi; for flag in r w x; do if test "-$flag" "$p"; then echo "$flag: yes"; else echo "$flag: no"; fi; done; }
safe_copy() { [[ -f $1 && ! -L $1 && ! -e $2 && ! -L $2 ]] || return 1; cp --no-clobber -T -- "$1" "$2"; cmp -- "$1" "$2"; }
safe_move() { [[ -f $1 && ! -L $1 && ! -e $2 && ! -L $2 ]] || return 1; mv -nT -- "$1" "$2"; [[ ! -e $1 ]]; }
get_file_info() { stat --printf='%n %s bytes %y\n' -- "$1"; }
find_and_analyze_logs() { find "$WORK/in" -type f -name '*.log' -exec stat --printf='%n %s bytes\n' {} +; }
calculate_checksums() { sha256sum -- "$@"; }
compare_files() { cmp -s -- "$1" "$2"; }
safe_delete() { local slot; slot=$(mktemp -d "$WORK/tmp/.trash/item.XXXXXXXX"); safe_move "$1" "$slot/$(basename -- "$1")"; TRASH_FILE="$slot/$(basename -- "$1")"; }
restore_from_trash() { [[ $1 == "$WORK/tmp/.trash/"* ]] || return 1; safe_move "$1" "$2"; }
list_trash() { find "$WORK/tmp/.trash" -type f -print; }
main() {
  create_workspace; create_sample_files; ls -la "$WORK/in"
  read_file_content "$WORK/in/file1.txt"; read_file_content "$WORK/in/config.txt"
  test_file_properties "$WORK/in/file1.txt"; test_file_properties "$WORK/in"; test_file_properties "$WORK/missing"
  safe_copy "$WORK/in/file1.txt" "$WORK/out/copy.txt"
  compare_files "$WORK/in/file1.txt" "$WORK/out/copy.txt"
  safe_move "$WORK/out/copy.txt" "$WORK/out/modified_file.txt"
  get_file_info "$WORK/out/modified_file.txt"; find_and_analyze_logs
  calculate_checksums "$WORK/in/file1.txt" "$WORK/out/modified_file.txt"
  safe_delete "$WORK/out/modified_file.txt"; list_trash
  restore_from_trash "$TRASH_FILE" "$WORK/out/restored.txt"
  compare_files "$WORK/in/file1.txt" "$WORK/out/restored.txt"
  echo 'File operations and restore verified'
}
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then main "$@"; fi
