#!/usr/bin/env bash
# Usage: scripts/check.sh path/to/file.asm
# Builds the file with nasm+ld, runs it, and diffs stdout against the .expected file.
# For solutions/X.asm the expected file is ../labs/X.expected; otherwise it is X.expected next to the file.
# Files with no .expected file are build-only.
set -euo pipefail
src=$1
dir=$(dirname "$src"); name=$(basename "$src" .asm)
case "$dir" in
  */solutions) exp="$dir/../labs/$name.expected" ;;
  *)           exp="$dir/$name.expected" ;;
esac
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
nasm -felf64 -g -F dwarf "$src" -o "$tmp/$name.o"
ld -o "$tmp/$name" "$tmp/$name.o"
if [[ ! -f $exp ]]; then echo "BUILD OK  $src"; exit 0; fi
set +e
{ timeout 5 "$tmp/$name" </dev/null >"$tmp/out.txt"; } 2>/dev/null
rc=$?
set -e
ok=1
if ! diff -u --label expected --label "your output" "$exp" "$tmp/out.txt"; then ok=0; fi
if (( rc == 124 )); then
  echo "hint: program ran for more than 5 s (infinite loop?)"; ok=0
elif (( rc == 126 )); then
  echo "hint: program could not be executed (is .text still empty?)"; ok=0
elif (( rc > 128 )); then
  echo "hint: program crashed with SIG$(kill -l $((rc - 128))) (missing exit syscall, or bad memory access?)"; ok=0
elif (( rc != 0 )); then
  echo "hint: program exited with status $rc, expected 0"; ok=0
fi
if (( ok )); then echo "PASS      $src"; else echo "FAIL      $src"; exit 1; fi
