#!/bin/sh
set -eu
cd "$(dirname "$0")"
lib="${1:-$PWD/mathlib}"
test "$(git -C "$lib" rev-parse HEAD)" = 5ed2965256430c3649e86755f9576b54eca72435
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
p=$(cd "$lib" && lake env printenv LEAN_PATH)
export LEAN_PATH="$out:$p"
lean --version
for name in Weyl Corrected Mixed; do
  echo "Checking $name"
  lean -o "$out/$name.olean" "$name.lean" > "$out/$name.log" 2>&1 || { cat "$out/$name.log"; exit 1; }
  grep 'depends on axioms' "$out/$name.log"
  if grep -q 'sorryAx' "$out/$name.log"; then exit 1; fi
done
sh check-findings.sh ../06-*
python3 chamber.py
