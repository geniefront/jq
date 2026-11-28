#!/usr/bin/env bash
set -euo pipefail
jq=.workshop/native-src/jq
baseline=.workshop/baseline.json
rule='json_changes($base[0]; [["build"]]) | length == 0'

"$jq" -e --slurpfile base "$baseline" "$rule" .workshop/build-only.json
if "$jq" -e --slurpfile base "$baseline" "$rule" .workshop/candidate.json; then
  printf 'Expected the release gate to reject candidate.json\n' >&2
  exit 1
else
  result=$?
  test "$result" -eq 1
fi
printf 'Release gate verified: metadata-only exits 0, runtime changes exit 1.\n'
