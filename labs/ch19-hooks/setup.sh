#!/usr/bin/env bash
# Chapter 19 lab: a project that keeps its Git hooks in .githooks/ and its
# CI workflow in .github/workflows/. Hooks are not active until you turn them on.
#
#   bash labs/ch19-hooks/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo recipe-box
as_person "Alex Kim" "alex@example.com"

write recipes.sh <<'TXT'
#!/bin/sh
# Print the recipes in the box.
cat recipes/*.txt
TXT
write recipes/pancakes.txt <<'TXT'
Pancakes: flour, milk, eggs.
TXT
write .githooks/pre-commit <<'TXT'
#!/bin/sh
# Refuse to commit added lines that still contain DEBUG.
if git diff --cached -U0 | grep -q '^+.*DEBUG'; then
    echo "pre-commit: remove these DEBUG lines before committing:" >&2
    git diff --cached -U0 | grep '^+.*DEBUG' >&2
    exit 1
fi
TXT
write .githooks/commit-msg <<'TXT'
#!/bin/sh
# Require a Conventional Commits subject, such as "feat: add search".
subject=$(head -n 1 "$1")
types='feat|fix|docs|style|refactor|perf|test|build|ci|chore'
if ! printf '%s\n' "$subject" | grep -Eq "^($types)(\(.+\))?!?: .+"; then
    echo "commit-msg: \"$subject\" is not a Conventional Commits subject." >&2
    echo "commit-msg: for example: feat: add a soup recipe" >&2
    exit 1
fi
TXT
write .github/workflows/ci.yml <<'TXT'
name: CI
on:
  push:
    branches: [main]
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - name: Every recipe has ingredients
        run: grep -L ':' recipes/*.txt | (! grep .)
      - name: The script runs
        run: sh recipes.sh
TXT
chmod +x recipes.sh .githooks/pre-commit .githooks/commit-msg
git add --all
git update-index --chmod=+x recipes.sh .githooks/pre-commit .githooks/commit-msg
commit_at "2026-11-01 09:00:00 +0000" "feat: start the recipe box with hooks and CI"

done_msg recipe-box
