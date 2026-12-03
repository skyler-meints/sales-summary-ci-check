#!/bin/bash
# summarize.sh: print the total units in each sales file, then the grand total.
# Usage: summarize.sh FILE...
# Exit codes: 0 all files read, 2 no files given, 3 at least one file missing.
set -euo pipefail

if [ "$#" -eq 0 ]; then
  echo "usage: summarize.sh FILE..." >&2
  exit 1
fi

grand=0
missing=0
for f in "$@"; do
  if [ ! -f "$f" ]; then
    echo "missing: $f" >&2
    missing=1
    continue
  fi
  total=$(tail -n +2 "$f" | cut -d, -f3 | awk '{ s += $1 } END { print s + 0 }')
  echo "$f: $total"
  grand=$((grand + total))
done
echo "ALL: $grand"

if [ "$missing" -eq 1 ]; then
  exit 3
fi
