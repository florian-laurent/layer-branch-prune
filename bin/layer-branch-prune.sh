#!/usr/bin/env sh
set -eu
count=0
while IFS= read -r ref; do
  [ -n "$ref" ] || continue
  count=$((count + 1))
done
printf '# TYPE pruned_refs_total gauge\n'
printf 'pruned_refs_total %d\n' "$count"