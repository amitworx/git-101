#!/usr/bin/env bash
# Chapter 17 lab: a small temperature library with a bug hidden in its history,
# a whitespace-only reformat, and a file that was moved.
#
#   bash labs/ch17-finding/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

# A test that works at every commit, wherever convert.sh lives.
write "$PLAYGROUND/check-temps.sh" <<'TXT'
#!/usr/bin/env bash
# Exit 0 if 100 C converts to 212 F, and 1 if it does not.
file=convert.sh
[ -f lib/convert.sh ] && file=lib/convert.sh
source "$file"
[ "$(c_to_f 100)" = 212 ]
TXT
chmod +x "$PLAYGROUND/check-temps.sh"

new_repo temperature
as_person "Alex Kim" "alex@example.com"
write convert.sh <<'TXT'
# Temperature conversions, in whole degrees.

c_to_f() {
  echo $(( $1 * 9 / 5 + 32 ))
}
TXT
write README.md <<'TXT'
# temperature

Shell functions for converting temperatures.
TXT
commit_at "2026-10-01 09:00:00 +0000" "Add Celsius to Fahrenheit conversion"

cat >> convert.sh <<'TXT'

f_to_c() {
  echo $(( ($1 - 32) * 5 / 9 ))
}
TXT
commit_at "2026-10-02 09:00:00 +0000" "Add Fahrenheit to Celsius conversion"

perl -0pi -e 's/(# Temperature conversions, in whole degrees.\n)/$1\nMAX_TEMP=1000  # refuse anything hotter\n/' convert.sh
commit_at "2026-10-03 09:00:00 +0000" "Add a MAX_TEMP limit"
tag_at "2026-10-03 09:30:00 +0000" v1.0 "Version 1.0"

as_person "Sam Patel" "sam@example.com"
cat >> convert.sh <<'TXT'

k_to_c() {
  echo $(( $1 - 273 ))
}
TXT
commit_at "2026-10-05 09:00:00 +0000" "Add Kelvin to Celsius conversion"

as_person "Chen Wei" "chen@example.com"
cat >> README.md <<'TXT'

Usage: source convert.sh, then call c_to_f 100.
TXT
commit_at "2026-10-06 09:00:00 +0000" "Show usage in README"

as_person "Sam Patel" "sam@example.com"
perl -0pi -e 's/c_to_f\(\) \{\n  echo \$\(\( \$1 \* 9 \/ 5 \+ 32 \)\)/c_to_f() {\n  local c=\$1\n  echo \$(( c * 9 \/ 5 + 23 ))/' convert.sh
commit_at "2026-10-07 09:00:00 +0000" "Use a named variable in c_to_f"

as_person "Alex Kim" "alex@example.com"
perl -0pi -e 's/\nMAX_TEMP=1000  # refuse anything hotter\n//' convert.sh
commit_at "2026-10-08 09:00:00 +0000" "Drop the unused MAX_TEMP limit"

as_person "Chen Wei" "chen@example.com"
perl -pi -e 's/^  /    /' convert.sh
commit_at "2026-10-09 09:00:00 +0000" "Reformat with four-space indentation"

as_person "Alex Kim" "alex@example.com"
mkdir lib
git mv convert.sh lib/convert.sh
perl -pi -e 's/source convert.sh/source lib\/convert.sh/' README.md
commit_at "2026-10-10 09:00:00 +0000" "Move convert.sh into lib/"

as_person "Sam Patel" "sam@example.com"
cat >> lib/convert.sh <<'TXT'

c_to_k() {
    echo $(( $1 + 273 ))
}
TXT
commit_at "2026-10-12 09:00:00 +0000" "Add Celsius to Kelvin conversion"

done_msg temperature
