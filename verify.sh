#!/bin/bash
set -u
usage() { echo 'Usage: bash verify.sh /original/VM.pvm /backup/VM.pvm'; }
stop() { echo "$2" >&2; exit "$1"; }
[[ $# == 1 && $1 == --help ]] && { usage; exit 0; }
[[ $# == 2 ]] || { usage >&2; exit 2; }
for path in "$@"; do
  [[ $path == /*.pvm && -d $path && ! -L $path ]] || stop 2 'Expected absolute paths to two real .pvm directories.'
done
[[ ! $1 -ef $2 ]] || stop 2 'The two paths identify the same directory.'
manifest=$(mktemp) || exit 2
trap 'rm -f "$manifest"' EXIT
for root in "$1" "$2"; do
  find "$root" -print0 > "$manifest" || stop 2 'Cannot enumerate package.'
  disk=no
  while IFS= read -r -d '' item; do
    [[ ! -L $item && ( -d $item || -f $item ) ]] || stop 2 'Links and special files are unsupported.'
    if [[ $item == *.hds && -f $item && -s $item ]]; then disk=yes; fi
  done < "$manifest"
  [[ -f $root/config.pvs && -s $root/config.pvs && $disk == yes ]] || stop 2 'Missing nonempty config.pvs or .hds disk data.'
done
compare_tree() {
  local root=$1 target=$2 item other
  find "$root" -mindepth 1 -print0 > "$manifest" || exit 2
  while IFS= read -r -d '' item; do
    other="$target/${item#"$root"/}"
    if [[ -d $item ]]; then
      [[ -d $other ]] || stop 1 'Directory trees differ.'
    else
      [[ -f $other ]] || stop 1 'File lists differ.'
      if [[ $3 == bytes ]]; then
        [[ ! $item -ef $other ]] || stop 2 'Copies share a file.'
        cmp -s "$item" "$other" || stop "$?" 'File contents differ or cannot be read.'
      fi
    fi
  done < "$manifest"
}
compare_tree "$1" "$2" bytes
compare_tree "$2" "$1" names
echo 'File contents match. Check separate storage and test a restore before erasing.'
