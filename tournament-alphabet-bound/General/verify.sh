#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ "$#" -gt 0 ]; then
  test "$(git -C "$1" rev-parse HEAD)" = 5ed2965256430c3649e86755f9576b54eca72435
  p=$(cd "$1" && lake env printenv LEAN_PATH)
else
  p=$(lake env printenv LEAN_PATH)
fi
export LEAN_PATH="$p"
lean --version
shasum -a 256 Sharp.lean
log=$(lean -DwarningAsError=true Sharp.lean 2>&1) || { echo "$log"; exit 1; }
echo "$log"
for name in sharp upper; do
  echo "$log" | grep -Fxq "'Dice.$name' depends on axioms: [propext, Classical.choice, Quot.sound]"
done
echo 'Both theorem checks passed.'
