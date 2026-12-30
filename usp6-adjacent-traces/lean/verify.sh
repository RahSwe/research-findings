#!/bin/sh
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
export LEAN_PATH="$out"
lean --version
for module in Moments Rates Stability Optimal Bridge
do
  echo "Checking $module"
  lean -DwarningAsError=true -o "$out/$module.olean" "$module.lean" > "$out/$module.log" 2>&1 || { cat "$out/$module.log"; exit 1; }
  cat "$out/$module.log"
  if grep -q sorryAx "$out/$module.log"; then exit 1; fi
done
echo "Five Lean modules passed"
sh check-findings.sh ../0[1-5]-*
