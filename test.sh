#!/bin/bash
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
a="$tmp/Original VM.pvm"
b="$tmp/Copy VM.pvm"
expect() {
  local wanted=$1 actual=0
  shift
  bash verify.sh "$@" >/dev/null 2>&1 || actual=$?
  [[ $actual == "$wanted" ]] || { echo "Expected $wanted, got $actual"; exit 1; }
  echo "PASS $case_name"
}
mkdir -p "$a/disk.hdd" "$b/disk.hdd"
for dir in "$a" "$b"; do echo config > "$dir/config.pvs"; done
case_name=incomplete; expect 2 "$a" "$b"
for dir in "$a" "$b"; do echo image > "$dir/disk.hdd/data.hds"; done
case_name=match; expect 0 "$a" "$b"
case_name=self; expect 2 "$a" "$a"
case_name=missing; expect 2 "$a" "$tmp/lost.pvm"
case_name=extra; touch "$b/extra"; expect 1 "$a" "$b"
case_name=reverse; expect 1 "$b" "$a"; rm "$b/extra"
case_name=link; ln -s "$a/config.pvs" "$b/link"; expect 2 "$a" "$b"; rm "$b/link"
case_name=changed; echo delta > "$b/disk.hdd/data.hds"; expect 1 "$a" "$b"
case_name=configuration; rm "$b/config.pvs"; expect 2 "$a" "$b"
case_name=usage; expect 2
