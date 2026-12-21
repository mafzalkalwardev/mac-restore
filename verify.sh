#!/bin/bash
set -eu
if [[ $# != 2 || $1 != /*.pvm || $2 != /*.pvm || ! -d $1 || ! -d $2 || $1 -ef $2 || ! -s $1/config.pvs ]]; then
  echo 'Supply two distinct absolute .pvm directory paths with the original first.' >&2
  exit 2
fi
echo 'Comparing contents. Keep the VM closed until this finishes.'
diff -qr "$1" "$2"
echo 'File contents match. This does not test bootability, permissions or activation.'
