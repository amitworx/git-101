#!/usr/bin/env bash
# Chapter 1 lab: build a finished repository to explore.
# It holds the small "Spice Route" recipe website, written by two people
# over one week. You do not need to understand this script yet.
#
#   bash labs/ch01-why-git/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo spice-route

asha() { as_person "Asha Rao" "asha@example.com"; }
ben()  { as_person "Ben Okafor" "ben@example.com"; }

# 1
asha
cat > README.md <<'TXT'
# Spice Route

Family recipes, written down before anyone forgets them.
TXT
cat > index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Spice Route</title>
</head>
<body>
  <h1>Spice Route</h1>
  <p>Family recipes, written down before anyone forgets them.</p>
</body>
</html>
TXT
commit_at "2026-03-02 09:15:00 +0530" "Add home page and README"

# 2
cat > style.css <<'TXT'
body {
  font-family: Georgia, serif;
  max-width: 40rem;
  margin: 2rem auto;
  color: #3b2a1a;
}
TXT
cat > index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Spice Route</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Spice Route</h1>
  <p>Family recipes, written down before anyone forgets them.</p>
</body>
</html>
TXT
commit_at "2026-03-02 11:40:00 +0530" "Add stylesheet"

# 3
ben
mkdir -p recipes
cat > recipes/dal.md <<'TXT'
# Everyday dal

Serves 4. Cooking time: 25 minuts.

- 1 cup red lentils
- 1 onion, chopped
- 2 tomatoes, chopped
- 1 tsp turmeric
- 1 tsp cumin seeds
- Salt to taste

1. Rinse the lentils and boil them in 3 cups of water.
2. Fry the cumin seeds, then the onion, until golden.
3. Add the tomatoes and turmeric and cook until soft.
4. Stir everything together and simmer for 5 minutes.
TXT
cat > index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Spice Route</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Spice Route</h1>
  <p>Family recipes, written down before anyone forgets them.</p>
  <ul>
    <li><a href="recipes/dal.md">Everyday dal</a></li>
  </ul>
</body>
</html>
TXT
commit_at "2026-03-03 18:05:00 +0100" "Add dal recipe"

# 4
asha
sed -i.bak 's/25 minuts/25 minutes/' recipes/dal.md && rm recipes/dal.md.bak
commit_at "2026-03-04 08:30:00 +0530" "Fix typo in dal cooking time"
git tag v0.1

# 5
ben
cat > recipes/chai.md <<'TXT'
# Masala chai

Serves 2. Cooking time: 10 minutes.

- 1 cup water
- 1 cup milk
- 2 tsp black tea
- 2 cardamom pods, crushed
- 1 small piece of ginger, grated
- Sugar to taste

1. Boil the water with the cardamom and ginger.
2. Add the tea and simmer for 2 minutes.
3. Add the milk and sugar and bring back to the boil.
4. Strain into cups.
TXT
cat > index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Spice Route</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Spice Route</h1>
  <p>Family recipes, written down before anyone forgets them.</p>
  <ul>
    <li><a href="recipes/dal.md">Everyday dal</a></li>
    <li><a href="recipes/chai.md">Masala chai</a></li>
  </ul>
</body>
</html>
TXT
commit_at "2026-03-05 19:20:00 +0100" "Add masala chai recipe"

# 6
asha
cat >> style.css <<'TXT'

ul {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(12rem, 1fr));
  gap: 1rem;
  padding: 0;
  list-style: none;
}
TXT
commit_at "2026-03-06 10:10:00 +0530" "Show recipe list as a grid"

# 7
ben
sed -i.bak 's/^1. Rinse the lentils and boil them in 3 cups of water.$/1. Soak the lentils for 20 minutes, rinse, and boil them in 3 cups of water./' recipes/dal.md && rm recipes/dal.md.bak
commit_at "2026-03-07 09:45:00 +0100" "Add soaking time to dal recipe"

# 8
asha
cat > index.html <<'TXT'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Spice Route</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Spice Route</h1>
  <p>Family recipes, written down before anyone forgets them.</p>
  <ul>
    <li><a href="recipes/dal.md">Everyday dal</a></li>
    <li><a href="recipes/chai.md">Masala chai</a></li>
  </ul>
  <footer>Questions? Write to hello@example.com</footer>
</body>
</html>
TXT
commit_at "2026-03-09 17:00:00 +0530" "Add footer with contact address"

unset GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_AUTHOR_DATE \
      GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL GIT_COMMITTER_DATE
done_msg
