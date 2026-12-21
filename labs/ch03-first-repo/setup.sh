#!/usr/bin/env bash
# Chapter 3 lab: a small website that is NOT yet under version control.
# You will turn it into a Git repository yourself.
#
#   bash labs/ch03-first-repo/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

dir="$PLAYGROUND/kitchen-notes"
rm -rf "$dir"
mkdir -p "$dir"
cd "$dir"

cat > README.md <<'TXT'
# Kitchen Notes

My favourite recipes, one page each.
TXT

cat > index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Kitchen Notes</title>
</head>
<body>
  <h1>Kitchen Notes</h1>
  <ul>
    <li><a href="pancakes.html">Weekend pancakes</a></li>
  </ul>
</body>
</html>
TXT

cat > pancakes.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Weekend pancakes</title>
</head>
<body>
  <h1>Weekend pancakes</h1>
  <p>Makes 8. Ready in 20 minutes.</p>
  <ul>
    <li>200 g flour</li>
    <li>2 eggs</li>
    <li>300 ml milk</li>
    <li>1 tbsp sugar</li>
  </ul>
</body>
</html>
TXT
echo "Ready: $dir"
