#!/usr/bin/env bash
# Chapter 6 lab: a small weather widget whose history already contains
# files that should never have been committed, plus some untracked clutter.
#
#   bash labs/ch06-tidy/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo weather-widget
as_person "Ben Okafor" "ben@example.com"

write README.md <<'TXT'
# Weather widget

Shows today's forecast on any web page.
TXT
write src/widget.js <<'TXT'
export function render(forecast) {
  return `<p>${forecast.summary}, ${forecast.high} °C</p>`;
}
TXT
write src/api.js <<'TXT'
export async function getForecast(city) {
  const response = await fetch(`/api/forecast?city=${city}`);
  return response.json();
}
TXT
write package.json <<'TXT'
{
  "name": "weather-widget",
  "version": "0.1.0",
  "type": "module"
}
TXT
# Mistakes: dependency folder, an OS junk file and a log were committed.
write node_modules/left-pad/index.js <<'TXT'
module.exports = (s, n) => String(s).padStart(n);
TXT
printf 'junk\n' > .DS_Store
printf 'started server\n' > debug.log
commit_at "2026-06-10 14:00:00 +0100" "Add weather widget"

write src/widget.js <<'TXT'
export function render(forecast) {
  return `<p class="weather">${forecast.summary}, ${forecast.high} °C</p>`;
}
TXT
printf 'started server\nrendered widget\n' > debug.log
commit_at "2026-06-11 09:30:00 +0100" "Add CSS class to widget"
clear_identity

# Untracked clutter that should be ignored.
write build/widget.min.js <<'TXT'
export function render(f){return`<p class="weather">${f.summary}, ${f.high} °C</p>`}
TXT
printf 'WEATHER_API_KEY=not-a-real-key\n' > .env
printf 'remember to add wind speed\n' > notes.tmp
printf 'request failed\n' > error.log
done_msg
