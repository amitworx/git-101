#!/usr/bin/env bash
# Chapter 26 lab: two throwaway SSH keys (Alex's and Mallory's) in keys/,
# and a payments repository whose commits you will sign and check.
# The keys are created fresh on your computer and are for this lab only.
#
#   bash labs/ch26-security/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/keys" "$PLAYGROUND/payments-copy"
mkdir -p "$PLAYGROUND/keys"
ssh-keygen -q -t ed25519 -N "" -C "alex@example.com" -f "$PLAYGROUND/keys/alex"
ssh-keygen -q -t ed25519 -N "" -C "mallory@example.com" -f "$PLAYGROUND/keys/mallory"
printf 'alex@example.com namespaces="git" %s\n' "$(cat "$PLAYGROUND/keys/alex.pub")" \
  > "$PLAYGROUND/keys/allowed_signers"

new_repo payments
as_person "Alex Kim" "alex@example.com"
write pay.sh <<'TXT'
echo "Paying $1 to $2"
TXT
write .githooks/post-checkout <<'TXT'
#!/bin/sh
echo "post-checkout hook ran"
TXT
git add --all
git update-index --chmod=+x .githooks/post-checkout
commit_at "2026-12-01 09:00:00 +0000" "Add payment script"

done_msg payments keys
