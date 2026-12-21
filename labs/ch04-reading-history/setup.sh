#!/usr/bin/env bash
# Chapter 4 lab: a trail-guide website with three authors, a merged
# branch, an unmerged branch, a renamed file and two releases.
#
#   bash labs/ch04-reading-history/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo trail-notes
asha() { as_person "Asha Rao" "asha@example.com"; }
ben()  { as_person "Ben Okafor" "ben@example.com"; }
chen() { as_person "Chen Wei" "chen@example.com"; }

asha
write README.md <<'TXT'
# Trail Notes

Short, honest guides to walks near the city.
TXT
write index.md <<'TXT'
# Trail Notes

- [Riverside loop](trails/riverside.md)
TXT
write trails/riverside.md <<'TXT'
# Riverside loop

Distance: 5 km. Time: 1.5 hours. Difficulty: easy.

Start at the old bridge and follow the river east.
Cross at the weir and return on the north bank.
TXT
commit_at "2026-05-01 09:00:00 +0530" "Add home page and riverside loop"

ben
write trails/ridge.md <<'TXT'
# Ridge walk

Distance: 12 km. Time: 4 hours. Difficulty: hard.

Climb from the car park to the ridge.
Follow the ridge north to the trig point.
Descend through the forest.
TXT
write index.md <<'TXT'
# Trail Notes

- [Riverside loop](trails/riverside.md)
- [Ridge walk](trails/ridge.md)
TXT
commit_at "2026-05-02 18:30:00 +0100" "Add ridge walk"

asha
write trails/riverside.md <<'TXT'
# Riverside loop

Distance: 5 km. Time: 1.5 hours. Difficulty: easy.

Start at the old bridge and follow the river east.
Cross at the weir and return on the north bank.
The path floods after heavy rain.
TXT
commit_at "2026-05-03 08:15:00 +0530" "Warn about flooding on riverside loop"

chen
write CONTRIBUTING.md <<'TXT'
# Contributing

Walk the trail before you write about it.
Give distance, time and difficulty on the first line.
TXT
commit_at "2026-05-04 12:00:00 +0800" "Add contributing guide"

ben
sed -i.bak 's/Time: 4 hours/Time: 5 hours/' trails/ridge.md && rm trails/ridge.md.bak
commit_at "2026-05-05 19:00:00 +0100" "Fix typo in ridge walk time"
tag_at "2026-05-05 19:05:00 +0100" v1.0 "First public version"

# A branch that adds maps, merged later.
chen
git switch --quiet -c add-maps
write trails/maps.md <<'TXT'
# Maps

Every walk links to a printable map.
TXT
commit_at "2026-05-06 10:00:00 +0800" "Add maps page"
write index.md <<'TXT'
# Trail Notes

- [Riverside loop](trails/riverside.md)
- [Ridge walk](trails/ridge.md)

[Maps](trails/maps.md)
TXT
commit_at "2026-05-07 10:30:00 +0800" "Link maps page from home page"

git switch --quiet main
asha
write trails/heath.md <<'TXT'
# Heath circuit

Distance: 7 km. Time: 2 hours. Difficulty: moderate.

Start at the café and head west across the heath.
TXT
write index.md <<'TXT'
# Trail Notes

- [Riverside loop](trails/riverside.md)
- [Ridge walk](trails/ridge.md)
- [Heath circuit](trails/heath.md)
TXT
commit_at "2026-05-07 16:00:00 +0530" "Add heath circuit"

# Merge, resolving the small index.md overlap by hand.
export GIT_AUTHOR_DATE="2026-05-08 09:00:00 +0530" GIT_COMMITTER_DATE="2026-05-08 09:00:00 +0530"
git "${GIT101_SAFE[@]}" merge --quiet --no-ff --no-commit add-maps >/dev/null 2>&1 || true
write index.md <<'TXT'
# Trail Notes

- [Riverside loop](trails/riverside.md)
- [Ridge walk](trails/ridge.md)
- [Heath circuit](trails/heath.md)

[Maps](trails/maps.md)
TXT
git "${GIT101_SAFE[@]}" add index.md
git "${GIT101_SAFE[@]}" commit --quiet -m "Merge branch 'add-maps'"
git branch -d add-maps >/dev/null

ben
git mv trails/ridge.md trails/north-ridge.md
sed -i.bak 's#trails/ridge.md#trails/north-ridge.md#; s#\[Ridge walk\]#[North ridge walk]#' index.md && rm index.md.bak
sed -i.bak 's/^# Ridge walk$/# North ridge walk/' trails/north-ridge.md && rm trails/north-ridge.md.bak
commit_at "2026-05-09 17:45:00 +0100" "Rename ridge walk to north ridge walk"

chen
write trails/heath.md <<'TXT'
# Heath circuit

Distance: 7 km. Time: 2 hours. Difficulty: moderate.

Start at the café and head west across the heath.
Keep dogs on a lead from March to July: ground-nesting birds.
TXT
commit_at "2026-05-10 11:20:00 +0800" "Add dog advice to heath circuit"

asha
sed -i.bak 's/Short, honest guides to walks near the city./Short, honest guides to walks near the city.\
Every route walked by at least two of us./' README.md && rm README.md.bak
commit_at "2026-05-11 09:30:00 +0530" "Say how routes are checked"
tag_at "2026-05-11 09:35:00 +0530" v1.1 "Maps, heath circuit and renamed ridge walk"

# An unmerged branch, still in progress.
ben
git switch --quiet -c winter-routes
write trails/winter.md <<'TXT'
# Winter routes

Which walks are safe when it snows.
TXT
commit_at "2026-05-12 20:00:00 +0100" "Start winter routes page"
write trails/winter.md <<'TXT'
# Winter routes

Which walks are safe when it snows.

- Riverside loop: yes, if not flooded.
- North ridge walk: no.
TXT
commit_at "2026-05-13 20:10:00 +0100" "List winter safety for two walks"
git switch --quiet main

asha
sed -i.bak 's/Cross at the weir/Cross at the weir (not the stepping stones)/' trails/riverside.md && rm trails/riverside.md.bak
commit_at "2026-05-14 07:50:00 +0530" "Clarify where to cross on riverside loop"

clear_identity
done_msg
