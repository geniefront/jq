#!/usr/bin/env bash
set -euo pipefail

repo="$(git rev-parse --show-toplevel)"
target="${1:-$repo/.workshop/native-src}"
sha='34f7186b86743a083a589741b6cea95293524108'
url='https://github.com/jqlang/jq/releases/download/jq-1.8.2/jq-1.8.2.tar.gz'
test "$(git -C "$repo" rev-parse HEAD)" = "$sha"
test ! -e "$target"
mkdir -p "$target"
curl -fL "$url" | tar -xz --strip-components=1 -C "$target"
for source in src/builtin.jq src/main.c tests/jq.test; do
  cmp "$repo/$source" "$target/$source"
done
cd "$target"
CFLAGS="-O0 -g" ./configure --with-oniguruma=builtin --disable-maintainer-mode --disable-shared
make -j4
./jq --version
