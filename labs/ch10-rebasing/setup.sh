#!/usr/bin/env bash
# Chapter 10 lab: a team handbook.
#   onboarding    a messy feature branch, behind main
#   tone          a branch that will conflict when rebased
#   api-docs-1/2  two stacked branches
#
#   bash labs/ch10-rebasing/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo handbook
as_person "Asha Rao" "asha@example.com"

write README.md <<'TXT'
# Team handbook

How we work.
TXT
commit_at "2026-10-01 09:00:00 +0530" "Add handbook README"
write holidays.md <<'TXT'
# Holidays

Everyone gets 25 days a year.
Book them in the team calendar.
TXT
commit_at "2026-10-01 09:30:00 +0530" "Add holidays page"

# A messy feature branch.
as_person "Alex Kim" "alex@example.com"
git switch --quiet -c onboarding
write onboarding.md <<'TXT'
# Onboarding

Welcome! Your first week is about meting people.
TXT
commit_at "2026-10-02 10:00:00 +0000" "Add onbording page"
write scratch.txt <<'TXT'
things to ask Asha about
TXT
commit_at "2026-10-02 10:20:00 +0000" "wip"
write checklist.md <<'TXT'
# First-week checklist

- [ ] Get a laptop
- [ ] Meet your buddy
TXT
commit_at "2026-10-02 11:00:00 +0000" "Add first-week checklist"
write onboarding.md <<'TXT'
# Onboarding

Welcome! Your first week is about meeting people.
TXT
commit_at "2026-10-02 11:10:00 +0000" "Fix typo in onboarding page"

# A branch that will conflict.
git switch --quiet main
git switch --quiet -c tone
sed -i.bak 's/Everyone gets 25 days a year./Everyone gets twenty-five days of holiday a year./' holidays.md && rm holidays.md.bak
commit_at "2026-10-02 12:00:00 +0000" "Write numbers in words"

# Two stacked branches.
git switch --quiet main
git switch --quiet -c api-docs-1
write api.md <<'TXT'
# API

Our public API is described here.
TXT
commit_at "2026-10-02 13:00:00 +0000" "Add API page"
git switch --quiet -c api-docs-2
write api.md <<'TXT'
# API

Our public API is described here.

## Authentication

Send your token in the Authorization header.
TXT
commit_at "2026-10-02 13:30:00 +0000" "Document API authentication"

# Main moves on.
git switch --quiet main
as_person "Asha Rao" "asha@example.com"
write expenses.md <<'TXT'
# Expenses

Claim expenses within 30 days.
TXT
commit_at "2026-10-03 09:00:00 +0530" "Add expenses page"
sed -i.bak 's/Everyone gets 25 days a year./Everyone gets 28 days a year./' holidays.md && rm holidays.md.bak
commit_at "2026-10-03 09:15:00 +0530" "Increase holidays to 28 days"

clear_identity
done_msg
