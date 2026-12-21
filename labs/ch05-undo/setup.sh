#!/usr/bin/env bash
# Chapter 5 lab: a camping-trip planner with a short, clean history.
# You will make mistakes in it on purpose, then undo them.
#
#   bash labs/ch05-undo/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo camp-trip
as_person "Alex Kim" "alex@example.com"

write packing.md <<'TXT'
# Packing list

- Tent
- Sleeping bag
- Stove
TXT
write plan.md <<'TXT'
# Plan

Friday: drive to the lake, pitch the tent.
Saturday: walk to the waterfall.
Sunday: pack up and drive home.
TXT
commit_at "2026-06-01 09:00:00 +0000" "Add packing list and plan"

write packing.md <<'TXT'
# Packing list

- Tent
- Sleeping bag
- Stove
- Head torch
TXT
commit_at "2026-06-01 09:10:00 +0000" "Pack a head torch"

write food.md <<'TXT'
# Food

- Porridge oats
- Pasta
- Chocolate
TXT
commit_at "2026-06-01 09:20:00 +0000" "Add food list"

clear_identity
done_msg
