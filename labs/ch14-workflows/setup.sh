#!/usr/bin/env bash
# Chapter 14 lab: three small repositories showing the history each team
# workflow produces. Explore them with git log --oneline --graph --all.
#
#   bash labs/ch14-workflows/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

t=0
tick() { t=$((t + 1)); printf '2026-11-%02d 09:00:00 +0000' "$t"; }
change() { printf '%s\n' "$2" >> "$1"; }

# 1. Trunk-based development: tiny commits straight to main, a release tag,
#    and a short-lived branch merged within a day.
new_repo trunk-based
as_person "Asha Rao" "asha@example.com"
change app.txt "login page"; commit_at "$(tick)" "Add login page"
change app.txt "remember me (behind flag)"; commit_at "$(tick)" "Add remember-me, hidden behind a feature flag"
as_person "Ben Okafor" "ben@example.com"
change app.txt "password rules"; commit_at "$(tick)" "Enforce password rules"
tag_at "$(tick)" v1.4.0 "Release 1.4.0"
git switch --quiet -c fix-typo
change app.txt "typo fixed"; commit_at "$(tick)" "Fix typo on login page"
git switch --quiet main
merge_at "$(tick)" fix-typo "Merge pull request #41 from fix-typo"
git branch -d fix-typo >/dev/null
as_person "Asha Rao" "asha@example.com"
change app.txt "remember me on by default"; commit_at "$(tick)" "Turn on remember-me flag for everyone"
tag_at "$(tick)" v1.5.0 "Release 1.5.0"

# 2. GitHub flow: every change is a branch and a pull request into main.
t=0
new_repo github-flow
as_person "Asha Rao" "asha@example.com"
change app.txt "start"; commit_at "$(tick)" "Initial version"
for pr in "42 search Add search box" "43 dark-mode Add dark mode" "44 fix-footer Fix footer links"; do
  set -- $pr; num=$1; br=$2; shift 2; msg="$*"
  git switch --quiet -c "$br"
  change app.txt "$msg"; commit_at "$(tick)" "$msg"
  change app.txt "$msg (tests)"; commit_at "$(tick)" "Test: $msg"
  git switch --quiet main
  merge_at "$(tick)" "$br" "Merge pull request #$num from $br"
  git branch -d "$br" >/dev/null
done

# 3. Git flow: develop, feature branches, a release branch and a hotfix.
t=0
new_repo git-flow
as_person "Chen Wei" "chen@example.com"
change app.txt "1.0"; commit_at "$(tick)" "Version 1.0"
tag_at "$(tick)" v1.0 "Release 1.0"
git switch --quiet -c develop
git switch --quiet -c feature/reports
change app.txt "reports"; commit_at "$(tick)" "Add reports"
git switch --quiet develop
merge_at "$(tick)" feature/reports "Merge branch 'feature/reports' into develop"
git branch -d feature/reports >/dev/null
git switch --quiet -c release/1.1
change version.txt "1.1"; commit_at "$(tick)" "Bump version to 1.1"
git switch --quiet main
merge_at "$(tick)" release/1.1 "Merge branch 'release/1.1'"
tag_at "$(tick)" v1.1 "Release 1.1"
git switch --quiet develop
merge_at "$(tick)" release/1.1 "Merge branch 'release/1.1' into develop"
git branch -d release/1.1 >/dev/null
git switch --quiet main
git switch --quiet -c hotfix/1.1.1
change app.txt "crash fixed"; commit_at "$(tick)" "Fix crash on empty report"
git switch --quiet main
merge_at "$(tick)" hotfix/1.1.1 "Merge branch 'hotfix/1.1.1'"
tag_at "$(tick)" v1.1.1 "Release 1.1.1"
git switch --quiet develop
merge_at "$(tick)" hotfix/1.1.1 "Merge branch 'hotfix/1.1.1' into develop"
git branch -d hotfix/1.1.1 >/dev/null

clear_identity
echo "Ready: $PLAYGROUND/trunk-based, github-flow, git-flow"
