#!/usr/bin/env bash
# Chapter 11 lab: a status page with a release branch and a feature branch.
#
#   bash labs/ch11-juggling/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo status-page
as_person "Ben Okafor" "ben@example.com"

write index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Service status</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Service status</h1>
  <p class="ok">All systems operational.</p>
  <footer>Updated every minute. Contact: suport@example.com</footer>
</body>
</html>
TXT
write style.css <<'TXT'
body { font-family: sans-serif; background: white; color: black; }
.ok { color: green; }
TXT
commit_at "2026-11-02 09:00:00 +0100" "Add status page"
git branch release-1.0

write style.css <<'TXT'
body { font-family: sans-serif; background: white; color: black; }
.ok { color: green; }
.down { color: red; }
TXT
commit_at "2026-11-03 09:00:00 +0100" "Add style for outages"

git switch --quiet -c dark-mode
write style.css <<'TXT'
body { font-family: sans-serif; background: white; color: black; }
.ok { color: green; }
.down { color: red; }

@media (prefers-color-scheme: dark) {
  body { background: #111; }
}
TXT
commit_at "2026-11-04 10:00:00 +0100" "Start dark mode"
clear_identity
done_msg
