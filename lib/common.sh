# Shared helpers for the Git 101 lab scripts.
# Source this file; do not run it directly.
#
# Every lab builds its practice repository with fixed names, emails and
# dates, so the commit hashes you get match the ones printed in the book.

set -euo pipefail

# Where practice repositories are created (override with GIT101_PLAYGROUND).
GIT101_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLAYGROUND="${GIT101_PLAYGROUND:-$GIT101_ROOT/playground}"

# Settings that keep the build identical whatever your own Git config says.
GIT101_SAFE=(-c commit.gpgsign=false -c tag.gpgsign=false
             -c core.autocrlf=false -c core.hooksPath=/dev/null)

# new_repo NAME: create an empty repo in the playground and cd into it.
new_repo() {
  local dir="$PLAYGROUND/$1"
  if [ -e "$dir" ]; then
    echo "Removing old copy of $dir"
    rm -rf "$dir"
  fi
  mkdir -p "$dir"
  cd "$dir"
  git -c init.defaultBranch=main init --quiet
  git config core.autocrlf false
  git config commit.gpgsign false
}

# as_person "Name" "email": set who the next commits are written by.
as_person() {
  export GIT_AUTHOR_NAME="$1" GIT_AUTHOR_EMAIL="$2"
  export GIT_COMMITTER_NAME="$1" GIT_COMMITTER_EMAIL="$2"
}

# commit_at "2026-03-02 09:15 +0530" "message": stage everything, commit at that time.
commit_at() {
  export GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1"
  git "${GIT101_SAFE[@]}" add --all
  git "${GIT101_SAFE[@]}" commit --quiet -m "$2"
}

# done_msg: tell the reader where their repo is.
done_msg() {
  echo "Ready: $(pwd)"
}

# merge_at "2026-05-01 10:00 +0000" BRANCH "message": merge BRANCH into the
# current branch with a merge commit at that time.
merge_at() {
  export GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1"
  git "${GIT101_SAFE[@]}" merge --quiet --no-ff -m "$3" "$2"
}

# tag_at "2026-05-01 10:00 +0000" NAME "message": annotated tag at that time.
tag_at() {
  export GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1"
  git "${GIT101_SAFE[@]}" tag -a "$2" -m "$3"
}

# write FILE: write stdin to FILE, creating folders as needed.
write() {
  mkdir -p "$(dirname "$1")"
  cat > "$1"
}

# clear_identity: forget the fixed author and dates.
clear_identity() {
  unset GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_AUTHOR_DATE \
        GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL GIT_COMMITTER_DATE
}
