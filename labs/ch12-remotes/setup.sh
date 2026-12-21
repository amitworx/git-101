#!/usr/bin/env bash
# Chapter 12 lab: a "server" repository, shop-site.git, that plays the part
# of GitHub. You will clone it twice, as yourself and as a teammate, and
# push and pull between the clones. Nothing leaves your computer.
#
#   bash labs/ch12-remotes/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/shop-site.git" "$PLAYGROUND/alex" "$PLAYGROUND/sam"
new_repo shop-site-seed
as_person "Sam Patel" "sam@example.com"
write index.html <<'TXT'
<h1>Corner Shop</h1>
<p>Open 8 am to 8 pm.</p>
TXT
commit_at "2026-11-10 09:00:00 +0000" "Add shop home page"
write prices.md <<'TXT'
# Prices

- Bread: 1.20
- Milk: 0.90
TXT
commit_at "2026-11-10 09:30:00 +0000" "Add price list"
clear_identity

cd "$PLAYGROUND"
git clone --quiet --bare shop-site-seed shop-site.git
rm -rf shop-site-seed
echo "Ready: $PLAYGROUND/shop-site.git"
