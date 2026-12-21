#!/usr/bin/env bash
# Chapter 8 lab: a garden planner with three branches waiting to be merged.
#   add-herbs       is directly ahead of main      (fast-forward)
#   add-tomatoes    diverged from main             (three-way merge)
#   water-schedule  diverged from main             (squash merge)
#
#   bash labs/ch08-merging/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo garden-planner
as_person "Chen Wei" "chen@example.com"

write plan.md <<'TXT'
# Garden plan

## Beds

- Bed 1: lettuce
- Bed 2: carrots
TXT
commit_at "2026-08-01 08:00:00 +0800" "Start garden plan"

write README.md <<'TXT'
# Garden planner

What grows where, and when to water it.
TXT
commit_at "2026-08-01 08:10:00 +0800" "Add README"

write README.md <<'TXT'
# Garden planner

What grows where, and when to water it.
Kept by Chen and Asha.
TXT
commit_at "2026-08-01 08:20:00 +0800" "Name the gardeners"

git switch --quiet -c add-herbs
write herbs.md <<'TXT'
# Herbs

- Basil, by the kitchen door
- Mint, in a pot (it spreads)
TXT
commit_at "2026-08-02 09:00:00 +0800" "Add herb list"

git switch --quiet main
git switch --quiet -c add-tomatoes
write tomatoes.md <<'TXT'
# Tomatoes

Plant out after the last frost. Stake them early.
TXT
commit_at "2026-08-02 10:00:00 +0800" "Add tomato notes"
write plan.md <<'TXT'
# Garden plan

## Beds

- Bed 1: lettuce
- Bed 2: carrots
- Bed 3: tomatoes
TXT
commit_at "2026-08-02 10:30:00 +0800" "Give tomatoes bed 3"

git switch --quiet main
git switch --quiet -c water-schedule
write water.md <<'TXT'
# Watering

Water in the morning.
TXT
commit_at "2026-08-03 07:00:00 +0800" "Start watering notes"
write water.md <<'TXT'
# Watering

Water in the morning.
Twice a day in a heatwave.
TXT
commit_at "2026-08-03 07:05:00 +0800" "wip"
write water.md <<'TXT'
# Watering

Water in the morning, at the roots, not the leaves.
Twice a day in a heatwave.
TXT
commit_at "2026-08-03 07:20:00 +0800" "fix"

git switch --quiet main
clear_identity
done_msg
