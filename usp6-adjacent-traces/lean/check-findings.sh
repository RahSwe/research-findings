#!/bin/sh
# Called after the corresponding shared modules are available on LEAN_PATH.
set -eu
cd "$(dirname "$0")"
for folder in "$@"; do
  echo "Checking ${folder##*/}/Proof.lean"
  report=$(lean -DwarningAsError=true "$folder/Proof.lean" 2>&1) || { echo "$report"; exit 1; }
  echo "$report"
  case "$report" in *sorryAx*) exit 1 ;; esac
done
