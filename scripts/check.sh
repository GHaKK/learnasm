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
timeout 5 "$tmp/$name" </dev/null >"$tmp/out.txt" || true
if diff -u "$exp" "$tmp/out.txt"; then echo "PASS      $src"; else echo "FAIL      $src"; exit 1; fi
