#!/usr/bin/env bash
set -euo pipefail
glob="${1:-*.lock}"
max_lines="${MAX_LINES:-100}"
for f in $glob; do
  [ -f "$f" ] || continue
  lines=$(wc -l < "$f" | tr -d ' ')
  printf "%s,%s\n" "$f" "$lines"
done | sort | head -n "$max_lines"