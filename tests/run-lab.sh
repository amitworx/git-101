#!/usr/bin/env bash
# Run one lab and compare its transcript with the golden file.
#
#   tests/run-lab.sh ch01-why-git            check
#   tests/run-lab.sh ch01-why-git --update   rewrite the golden file
#
# A lab folder holds:
#   setup.sh       builds the practice repository (optional)
#   commands.txt   the commands shown in the chapter, one per line
#   expected.out   the transcript printed in the book
#
# Lines in commands.txt:
#   git log            run, and print "$ git log" plus its output
#   # cd <dir>         change directory, relative to the playground
#   # date <when>      use this date for commits made by later commands
#   #! <command>       run silently (stands in for "edit the file in your editor")
#   # anything else    a comment
set -euo pipefail

here="$(cd "$(dirname "$0")/.." && pwd)"
lab="$1"; mode="${2:-check}"
labdir="$here/labs/$lab"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/home"
cp "$here/tests/gitconfig" "$work/home/.gitconfig"
# Tools installed with "pip install --user" live under the real home folder;
# keep Python pointed there after HOME changes (git filter-repo, Chapter 25).
if [ -z "${PYTHONUSERBASE:-}" ]; then
  for py in python3 python; do
    if base="$("$py" -m site --user-base 2>/dev/null)" && [ -n "$base" ]; then
      export PYTHONUSERBASE="$base"; break
    fi
  done
fi
export HOME="$work/home"
export GIT101_PLAYGROUND="$work/playground"
export GIT_CONFIG_GLOBAL="$HOME/.gitconfig" GIT_CONFIG_NOSYSTEM=1
export GIT_PAGER=cat PAGER=cat LC_ALL=C TZ=UTC GIT_EDITOR=true EDITOR=true
unset GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL
export GIT_AUTHOR_DATE="2026-04-01 10:00:00 +0000" GIT_COMMITTER_DATE="2026-04-01 10:00:00 +0000"
mkdir -p "$GIT101_PLAYGROUND"

if [ -f "$labdir/setup.sh" ]; then
  (bash "$labdir/setup.sh" >/dev/null)
fi

actual="$work/actual.out"
(
  cd "$GIT101_PLAYGROUND"
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      "") continue ;;
      "# cd "*) cd "$GIT101_PLAYGROUND/${line#\# cd }"; continue ;;
      "# date "*) export GIT_AUTHOR_DATE="${line#\# date }" GIT_COMMITTER_DATE="${line#\# date }"; continue ;;
      "#! "*)
        if ! eval "${line#\#! }" >"$work/silent.log" 2>&1; then
          { echo "silent step failed in $lab: ${line#\#! }"; cat "$work/silent.log"; } >&2
          exit 1
        fi
        continue ;;
      "#"*) continue ;;
    esac
    printf '$ %s\n' "$line"
    eval "$line" 2>&1 || true
    printf '\n'
  done < "$labdir/commands.txt"
) > "$actual" || { echo "FAIL $lab (a step stopped the run)"; exit 1; }

# Show progress lines the way a terminal does: only the text after the last
# carriage return survives.
perl -pi -e 's/^.*\r(?=[^\r\n])//' "$actual"

# Hide the temporary paths so the transcript is the same on every machine.
# The same folder can also appear under another name: /private/var/... on
# macOS, or a long or short Windows path on CI runners. The mktemp folder
# name is unique, so mask any path that ends in it.
GIT101_TMPNAME="$(basename "$work")" perl -pi -e '
  my $b = quotemeta $ENV{GIT101_TMPNAME};
  s{(?<![A-Za-z0-9_])(?:[A-Za-z]:)?[A-Za-z0-9_~./\\-]*[/\\]$b[/\\]playground}{~/git-101/playground}g;
  s{(?<![A-Za-z0-9_])(?:[A-Za-z]:)?[A-Za-z0-9_~./\\-]*[/\\]$b[/\\]home}{~}g;
' "$actual"
paths=("$work")
if command -v cygpath >/dev/null 2>&1; then paths+=("$(cygpath -m "$work")"); fi
for w in "${paths[@]}"; do
  sed -i.bak -e "s#$w/playground#~/git-101/playground#g" -e "s#$w/home#~#g" "$actual" && rm -f "$actual.bak"
done

if [ "$mode" = "--update" ]; then
  cp "$actual" "$labdir/expected.out"
  echo "updated $lab"
elif diff -u "$labdir/expected.out" "$actual"; then
  echo "ok   $lab"
else
  echo "FAIL $lab"
  exit 1
fi
