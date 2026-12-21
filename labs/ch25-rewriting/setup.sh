#!/usr/bin/env bash
# Chapter 25 lab: a toolbox repository whose history needs work at scale:
# a typo in a message, a debugging commit, an old email address, a large
# file, and a cli/ folder that should become its own project.
# Steps with git filter-repo need it installed: pip install git-filter-repo
#
#   bash labs/ch25-rewriting/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/toolbox-cli" "$PLAYGROUND/toolbox-clean"
new_repo toolbox
as_person "Alex Kim" "alex.kim@oldmail.example"
write cli/main.sh <<'TXT'
echo "toolbox cli"
TXT
write web/index.html <<'TXT'
<h1>Toolbox</h1>
TXT
commit_at "2026-06-01 09:00:00 +0000" "Start teh toolbox"
as_person "Sam Patel" "sam@example.com"
echo 'echo "version 1"' >> cli/main.sh
commit_at "2026-06-02 09:00:00 +0000" "Add a version message to the cli"
perl -e 'print "demo video frame\n" x 20000' > web/demo.mp4
commit_at "2026-06-03 09:00:00 +0000" "Add demo video"
as_person "Alex Kim" "alex.kim@oldmail.example"
echo 'set -x  # DEBUG' >> cli/main.sh
commit_at "2026-06-04 09:00:00 +0000" "Turn on tracing"
echo '<p>Tools for everyone.</p>' >> web/index.html
commit_at "2026-06-05 09:00:00 +0000" "Describe the toolbox"
git rm --quiet web/demo.mp4
commit_at "2026-06-06 09:00:00 +0000" "Remove demo video"
as_person "Alex Kim" "alex@example.com"
write cli/help.sh <<'TXT'
echo "usage: toolbox <command>"
TXT
commit_at "2026-06-07 09:00:00 +0000" "Add help to the cli"

done_msg toolbox
