#!/usr/bin/env bash
# Chapter 21 lab: a "big" monorepo on a server (big-site.git), a small shared
# library (design-tokens.git), and an app (shop-app) that will use the library.
#
#   bash labs/ch21-big-repos/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND"/big-site.git "$PLAYGROUND"/design-tokens.git \
       "$PLAYGROUND"/shallow "$PLAYGROUND"/partial "$PLAYGROUND"/sparse \
       "$PLAYGROUND"/shop-copy

# A monorepo with four areas and some history.
new_repo big-site-seed
as_person "Alex Kim" "alex@example.com"
for area in docs web mobile server; do
  write "$area/README.md" <<TXT
# $area
TXT
done
commit_at "2026-08-01 09:00:00 +0000" "Create the four areas"
n=1
for area in web server mobile docs web server; do
  echo "change $n" >> "$area/notes.txt"
  commit_at "2026-08-0$((n + 1)) 09:00:00 +0000" "Update $area notes"
  n=$((n + 1))
done
cd "$PLAYGROUND"
git clone --quiet --bare big-site-seed big-site.git
git -C big-site.git config uploadpack.allowFilter true
rm -rf big-site-seed

# A small library of colours and spacing, with two releases.
new_repo design-tokens-seed
as_person "Chen Wei" "chen@example.com"
write colors.css <<'TXT'
:root { --brand: #0057b8; }
TXT
commit_at "2026-09-01 09:00:00 +0000" "Add brand colour"
tag_at "2026-09-01 10:00:00 +0000" v1.0 "Version 1.0"
echo ':root { --accent: #ffd700; }' >> colors.css
commit_at "2026-09-15 09:00:00 +0000" "Add accent colour"
tag_at "2026-09-15 10:00:00 +0000" v1.1 "Version 1.1"
cd "$PLAYGROUND"
git clone --quiet --bare design-tokens-seed design-tokens.git
rm -rf design-tokens-seed

# The app that will use the library as a submodule.
new_repo shop-app
as_person "Alex Kim" "alex@example.com"
write index.html <<'TXT'
<link rel="stylesheet" href="tokens/colors.css">
<h1>Shop</h1>
TXT
commit_at "2026-10-01 09:00:00 +0000" "Add shop page"

done_msg big-site.git design-tokens.git shop-app
