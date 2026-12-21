#!/usr/bin/env bash
# Chapter 23 lab: a small repository with branches, a tag and some reflog
# history, for exploring how Git stores refs and objects.
#
#   bash labs/ch23-refs-packs/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo bird-log
as_person "Alex Kim" "alex@example.com"
write sightings.txt <<'TXT'
robin
TXT
commit_at "2026-12-01 07:00:00 +0000" "Log a robin"
echo "wren" >> sightings.txt
commit_at "2026-12-02 07:00:00 +0000" "Log a wren"
tag_at "2026-12-02 08:00:00 +0000" v1 "First week"
git switch --quiet -c owls
echo "barn owl" >> sightings.txt
commit_at "2026-12-02 22:00:00 +0000" "Log a barn owl"
git switch --quiet main
echo "blackbird" >> sightings.txt
commit_at "2026-12-03 07:00:00 +0000" "Log a blackbird"
echo "heron" >> sightings.txt
commit_at "2026-12-04 07:00:00 +0000" "Log a heron"

done_msg bird-log
