#!/usr/bin/env bash
# Chapter 9 lab: a party planner where four branches clash with main.
#   vegan-menu     changes the same line as main         (simple conflict)
#   new-times      changes the same lines as main        (several hunks)
#   drop-invite    deletes a file that main edited       (modify/delete)
#   new-banner     changes a binary file main changed    (binary conflict)
#
#   bash labs/ch09-conflicts/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo party-planner
as_person "Asha Rao" "asha@example.com"

write menu.md <<'TXT'
# Menu

Starter: samosas
Main: lamb curry
Dessert: mango kulfi
TXT
write schedule.md <<'TXT'
# Schedule

18:00 Guests arrive
19:00 Dinner
20:30 Speeches
21:00 Music
23:00 Close
TXT
write invite.txt <<'TXT'
You are invited to Ben's 40th birthday party.
Saturday 12 September, from 6 pm.
TXT
printf 'BANNER\000\001\002 blue\n' > banner.bin
commit_at "2026-09-01 10:00:00 +0530" "Plan Ben's party"

# Branches, all from the first commit.
git switch --quiet -c vegan-menu
as_person "Chen Wei" "chen@example.com"
sed -i.bak 's/^Main: lamb curry$/Main: chickpea curry/' menu.md && rm menu.md.bak
commit_at "2026-09-02 09:00:00 +0800" "Make the main course vegan"

git switch --quiet main
git switch --quiet -c new-times
as_person "Ben Okafor" "ben@example.com"
write schedule.md <<'TXT'
# Schedule

18:30 Guests arrive
19:00 Dinner
20:30 Speeches (short ones)
21:00 Music
00:00 Close
TXT
commit_at "2026-09-02 19:00:00 +0100" "Start later and finish at midnight"

git switch --quiet main
git switch --quiet -c drop-invite
as_person "Chen Wei" "chen@example.com"
git rm --quiet invite.txt
commit_at "2026-09-02 09:30:00 +0800" "Remove paper invite: we are using email"

git switch --quiet main
git switch --quiet -c new-banner
printf 'BANNER\000\001\002 gold\n' > banner.bin
commit_at "2026-09-02 09:40:00 +0800" "Make the banner gold"

# Meanwhile, on main.
git switch --quiet main
as_person "Asha Rao" "asha@example.com"
sed -i.bak 's/^Main: lamb curry$/Main: chicken curry/' menu.md && rm menu.md.bak
write schedule.md <<'TXT'
# Schedule

18:00 Guests arrive
19:30 Dinner
20:30 Speeches
21:00 Music
23:30 Close
TXT
sed -i.bak 's/from 6 pm\./from 6 pm. No gifts, please./' invite.txt && rm invite.txt.bak
printf 'BANNER\000\001\002 red\n' > banner.bin
commit_at "2026-09-03 08:00:00 +0530" "Switch to chicken, adjust times, no gifts, red banner"

clear_identity
done_msg
