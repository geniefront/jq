#!/usr/bin/env bash
set -euo pipefail

repo="$(git rev-parse --show-toplevel)"
target="${1:-$repo/.workshop/native-src}"
test -f "$target/Makefile"
cmp "$repo/src/main.c" "$target/src/main.c"
for source in src/builtin.jq tests/jq.test; do
  if ! cmp -s "$repo/$source" "$target/$source"; then
    cp "$repo/$source" "$target/$source"
  fi
done
make -C "$target" -j4
sh "$target/tests/jqtest"
