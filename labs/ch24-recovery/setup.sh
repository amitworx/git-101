#!/usr/bin/env bash
# Chapter 24 lab: a novel with a server copy (novel.git), your clone (novel)
# with an unmerged branch and a stash, and a teammate's commit on the server
# that you have not fetched yet. Ready for some disasters.
#
#   bash labs/ch24-recovery/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/novel.git" "$PLAYGROUND/sam-novel"
new_repo novel-seed
as_person "Alex Kim" "alex@example.com"
write chapter1.md <<'TXT'
# Chapter 1

It was a dark and stormy night.
TXT
commit_at "2026-11-01 09:00:00 +0000" "Draft chapter 1"
write chapter2.md <<'TXT'
# Chapter 2

The storm passed by mornign.
TXT
commit_at "2026-11-02 09:00:00 +0000" "Draft chapter 2"
write chapter3.md <<'TXT'
# Chapter 3

Nobody saw the boat leave.
TXT
commit_at "2026-11-03 09:00:00 +0000" "Draft chapter 3"
clear_identity
cd "$PLAYGROUND"
git clone --quiet --bare novel-seed novel.git
rm -rf novel-seed novel
git clone --quiet novel.git novel

cd "$PLAYGROUND/novel"
as_person "Alex Kim" "alex@example.com"
git switch --quiet -c plot-twist
echo "The captain was the thief." >> chapter3.md
commit_at "2026-11-04 09:00:00 +0000" "Reveal the thief"
echo "Nobody believed it." >> chapter3.md
commit_at "2026-11-04 10:00:00 +0000" "Add the crew's reaction"
git switch --quiet main
perl -pi -e 's/dark and stormy/cold and silent/' chapter1.md
GIT_COMMITTER_DATE="2026-11-05 09:00:00 +0000" GIT_AUTHOR_DATE="2026-11-05 09:00:00 +0000" \
  git stash push --quiet -m "Rewrite the opening line"

# Sam fixes a typo and pushes it.
cd "$PLAYGROUND"
git clone --quiet novel.git sam-novel
cd sam-novel
as_person "Sam Patel" "sam@example.com"
perl -pi -e 's/mornign/morning/' chapter2.md
commit_at "2026-11-06 09:00:00 +0000" "Fix typo in chapter 2"
git push --quiet origin main
cd "$PLAYGROUND"
rm -rf sam-novel

done_msg novel novel.git
