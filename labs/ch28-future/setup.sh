#!/usr/bin/env bash
# Chapter 28 lab: nothing to build. You create a repository in the format
# Git 3.0 is expected to use by default. This script only removes an old attempt.
#
#   bash labs/ch28-future/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/future" "$PLAYGROUND/future-copy"
echo "Ready: create $PLAYGROUND/future as Chapter 28 describes."
