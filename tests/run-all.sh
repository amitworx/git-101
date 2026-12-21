#!/usr/bin/env bash
# Run every lab's transcript check. Pass --update to rewrite all golden files.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
status=0
for dir in "$here"/labs/*/; do
  lab="$(basename "$dir")"
  [ -f "$dir/commands.txt" ] || continue
  bash "$here/tests/run-lab.sh" "$lab" "${1:-check}" || status=1
done
exit $status
