#!/usr/bin/env bash
# Chapter 7 lab: a reading-list site with three commits on main.
#
#   bash labs/ch07-branches/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo bookshelf
as_person "Alex Kim" "alex@example.com"

write books.md <<'TXT'
# Books I have read

- The Hobbit
- Dune
TXT
commit_at "2026-07-01 09:00:00 +0000" "Start reading list"

write books.md <<'TXT'
# Books I have read

- The Hobbit
- Dune
- Middlemarch
TXT
commit_at "2026-07-01 09:05:00 +0000" "Add Middlemarch"

write README.md <<'TXT'
# Bookshelf

A list of books I have read, and what I thought of them.
TXT
commit_at "2026-07-01 09:10:00 +0000" "Add README"
clear_identity
done_msg
