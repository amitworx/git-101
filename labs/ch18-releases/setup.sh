#!/usr/bin/env bash
# Chapter 18 lab: a small project, metro-map, ready for its first releases,
# with an empty "server" repository, metro-map.git, to publish tags to.
#
#   bash labs/ch18-releases/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/metro-map.git"
git init --quiet --bare -b main "$PLAYGROUND/metro-map.git"

new_repo metro-map
as_person "Alex Kim" "alex@example.com"
git remote add origin "$PLAYGROUND/metro-map.git"

write stations.txt <<'TXT'
Central
TXT
commit_at "2026-09-01 09:00:00 +0000" "feat: list the first station"
echo "Harbour" >> stations.txt
commit_at "2026-09-02 09:00:00 +0000" "feat: add Harbour station"
write README.md <<'TXT'
# metro-map

Stations and timetables for the city metro.
TXT
commit_at "2026-09-03 09:00:00 +0000" "docs: add README"
as_person "Sam Patel" "sam@example.com"
echo "Airport" >> stations.txt
commit_at "2026-09-10 09:00:00 +0000" "feat: add Airport station"
write times.txt <<'TXT'
First train: 05:30
Last train: 23:30
TXT
commit_at "2026-09-12 09:00:00 +0000" "feat: add service times"
as_person "Alex Kim" "alex@example.com"
perl -pi -e 's/23:30/00:30/' times.txt
commit_at "2026-09-20 09:00:00 +0000" "feat: run the last train an hour later"
as_person "Chen Wei" "chen@example.com"
perl -pi -e 's/Harbour/Harbourside/' stations.txt
commit_at "2026-09-25 09:00:00 +0000" "fix: correct the name of Harbourside station"
as_person "Alex Kim" "alex@example.com"
echo "Stadium" >> stations.txt
commit_at "2026-10-01 09:00:00 +0000" "feat: add Stadium station"

done_msg metro-map
