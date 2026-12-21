#!/usr/bin/env bash
# Chapter 22 lab: nothing to build. You create the repository yourself,
# one object at a time. This script only removes an old attempt.
#
#   bash labs/ch22-objects/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/objects"
echo "Ready: create $PLAYGROUND/objects as Chapter 22 describes."
