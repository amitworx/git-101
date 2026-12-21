#!/usr/bin/env bash
# Chapter 27 lab: a weather app, ready for two coding assistants to work on
# it in parallel, each in its own worktree.
#
#   bash labs/ch27-modern-tools/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

rm -rf "$PLAYGROUND/weather-search" "$PLAYGROUND/weather-units"
new_repo weather-app
as_person "Alex Kim" "alex@example.com"
write app.js <<'TXT'
export function forecast(city) {
  return `Sunny in ${city}`;
}
TXT
write README.md <<'TXT'
# weather-app

Shows the forecast for a city.
TXT
commit_at "2026-12-10 09:00:00 +0000" "Show a forecast for one city"

done_msg weather-app
