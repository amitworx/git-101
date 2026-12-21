#!/usr/bin/env bash
# Chapter 20 lab: a fruit stand's repository, for trying aliases,
# conditional configuration, a diff driver and a merge driver.
#
#   bash labs/ch20-customising/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo fruit-stand
as_person "Alex Kim" "alex@example.com"

write shopping.list <<'TXT'
apples
bananas
pears
TXT
write CHANGELOG.md <<'TXT'
# Changelog

## Unreleased

- Sell apples
TXT
commit_at "2026-11-01 09:00:00 +0000" "Open the fruit stand"

write shopping.list <<'TXT'
pears
apples
cherries
bananas
TXT
commit_at "2026-11-02 09:00:00 +0000" "Add cherries to the shopping list"

git switch --quiet -c add-mango
echo "- Sell mangoes" >> CHANGELOG.md
commit_at "2026-11-03 09:00:00 +0000" "Note mangoes in the changelog"

git switch --quiet main
git switch --quiet -c add-kiwi
as_person "Sam Patel" "sam@example.com"
echo "- Sell kiwis" >> CHANGELOG.md
commit_at "2026-11-03 10:00:00 +0000" "Note kiwis in the changelog"

git switch --quiet main
done_msg fruit-stand
