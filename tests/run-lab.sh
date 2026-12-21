#!/usr/bin/env bash
# Run one lab and compare its transcript with the golden file.
#
#   tests/run-lab.sh ch01-why-git            check
#   tests/run-lab.sh ch01-why-git --update   rewrite the golden file
#
# A lab folder holds:
#   setup.sh       builds the practice repository
#   commands.txt   commands shown in the chapter, one per line, run inside it
#                  (a line "# cd <dir>" changes directory, relative to the playground)
#   expected.out   the transcript printed in the book
set -euo pipefail

here="$(cd "$(dirname "$0")/.." && pwd)"
lab="$1"; mode="${2:-check}"
labdir="$here/labs/$lab"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export GIT101_PLAYGROUND="$work/playground"
export GIT_CONFIG_GLOBAL="$here/tests/gitconfig" GIT_CONFIG_NOSYSTEM=1
export GIT_PAGER=cat PAGER=cat LC_ALL=C TZ=UTC
unset GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_AUTHOR_DATE \
      GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL GIT_COMMITTER_DATE

bash "$labdir/setup.sh" >/dev/null

actual="$work/actual.out"
(
  cd "$GIT101_PLAYGROUND"
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      "") continue ;;
      "# cd "*) cd "$GIT101_PLAYGROUND/${line#\# cd }"; continue ;;
      "#"*) continue ;;
    esac
    printf '$ %s\n' "$line"
    eval "$line" 2>&1
    printf '\n'
  done < "$labdir/commands.txt"
) > "$actual"

if [ "$mode" = "--update" ]; then
  cp "$actual" "$labdir/expected.out"
  echo "updated $lab"
elif diff -u "$labdir/expected.out" "$actual"; then
  echo "ok   $lab"
else
  echo "FAIL $lab"
  exit 1
fi
