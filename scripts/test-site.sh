#!/bin/bash
#
# Smoke test the built Hugo site.
#
# What this checks (and what it does not):
#   - All expected pages render (file exists in public/).
#   - Translation pairs are wired via hreflang.
#   - Header lang-menu links to the current page's translation, not the
#     home page (regression test for the "switch to EN goes to /en/" bug).
#   - Cookie-banner partial is included on both language homes.
#   - The home page says what the studio does, with the calls to action
#     (mailto only), the offer with its proof, the app tiles and the steps,
#     and shows a collaboration only when it is approved.
#
# It does NOT exercise JavaScript, does NOT hit the live site, and does
# NOT validate HTML beyond grep-level pattern matches. Run from repo root:
#
#   bash scripts/test-site.sh
#
# Exits non-zero on the first failure.

set -euo pipefail

cd "$(dirname "$0")/.."

readonly PUBLIC_DIR="public"
readonly HUGO_BIN="${HUGO_BIN:-hugo}"

PASS=0
FAIL=0

note() { printf '  %s\n' "$*"; }
ok()   { note "ok   $*"; PASS=$((PASS+1)); }
fail() { note "FAIL $*"; FAIL=$((FAIL+1)); }

assert_file_exists() {
  local f="$1"
  if [[ -f "$f" ]]; then ok "$f exists"
  else fail "$f missing"
  fi
}

assert_grep() {
  local file="$1"
  local pattern="$2"
  local description="${3:-$file matches /$pattern/}"
  if [[ ! -f "$file" ]]; then
    fail "$description (file $file missing)"
    return
  fi
  if grep -qE "$pattern" "$file"; then ok "$description"
  else fail "$description"
  fi
}

assert_not_grep() {
  local file="$1"
  local pattern="$2"
  local description="${3:-$file does NOT match /$pattern/}"
  if [[ ! -f "$file" ]]; then
    fail "$description (file $file missing)"
    return
  fi
  if ! grep -qE "$pattern" "$file"; then ok "$description"
  else fail "$description"
  fi
}

echo "==> building site"
"$HUGO_BIN" --gc --minify --quiet

echo "==> expected pages render"
for f in \
  "$PUBLIC_DIR/index.html" \
  "$PUBLIC_DIR/en/index.html" \
  "$PUBLIC_DIR/diensten/index.html" \
  "$PUBLIC_DIR/en/services/index.html" \
  "$PUBLIC_DIR/about/index.html" \
  "$PUBLIC_DIR/en/about/index.html" \
  "$PUBLIC_DIR/posts/index.html" \
  "$PUBLIC_DIR/en/posts/index.html" \
  "$PUBLIC_DIR/nu/index.html" \
  "$PUBLIC_DIR/en/now/index.html" \
  "$PUBLIC_DIR/spreker/index.html" \
  "$PUBLIC_DIR/en/speaker/index.html" \
  "$PUBLIC_DIR/apps/index.html" \
  "$PUBLIC_DIR/en/apps/index.html" \
  "$PUBLIC_DIR/projecten/index.html" \
  "$PUBLIC_DIR/en/projects/index.html" \
  "$PUBLIC_DIR/workshops/index.html" \
  "$PUBLIC_DIR/en/workshops/index.html" \
  "$PUBLIC_DIR/bazibo-pers/index.html" \
  "$PUBLIC_DIR/en/bazibo-press/index.html" \
  "$PUBLIC_DIR/eerder/index.html" \
  "$PUBLIC_DIR/en/earlier/index.html" \
  "$PUBLIC_DIR/code/index.html" \
  "$PUBLIC_DIR/en/code/index.html" \
  "$PUBLIC_DIR/werkwijze/index.html" \
  "$PUBLIC_DIR/en/approach/index.html"
do
  assert_file_exists "$f"
done

echo "==> no stale page at root /services/ or /en/diensten/"
# Regression guard: services.md must not bleed to root, diensten.md must not bleed to /en/.
if [[ -f "$PUBLIC_DIR/services/index.html" ]]; then
  fail "$PUBLIC_DIR/services/index.html should not exist (EN services belongs at /en/services/)"
else
  ok "no stray /services/ at root"
fi
if [[ -f "$PUBLIC_DIR/en/diensten/index.html" ]]; then
  fail "$PUBLIC_DIR/en/diensten/index.html should not exist"
else
  ok "no stray /en/diensten/"
fi

echo "==> hreflang pairs"
assert_grep "$PUBLIC_DIR/diensten/index.html"        'hreflang=en href=https://westerweel.work/en/services/' "diensten -> en/services hreflang"
assert_grep "$PUBLIC_DIR/en/services/index.html"     'hreflang=nl href=https://westerweel.work/diensten/'    "en/services -> diensten hreflang"
assert_grep "$PUBLIC_DIR/about/index.html"           'hreflang=en href=https://westerweel.work/en/about/'    "about -> en/about hreflang"
assert_grep "$PUBLIC_DIR/en/about/index.html"        'hreflang=nl href=https://westerweel.work/about/'       "en/about -> about hreflang"

echo "==> header lang-menu links to current-page translation, not home"
# The lang-menu block in the header must contain the translated page URL,
# not the bare language home. Pattern matches "lang-menu" followed by the
# translated path within the same <ul>.
assert_grep "$PUBLIC_DIR/diensten/index.html"    'lang-menu[^<]*<li>[^<]*<a href=[^>]*/en/services/'  "header on /diensten/ links to /en/services/"
assert_grep "$PUBLIC_DIR/en/services/index.html" 'lang-menu[^<]*<li>[^<]*<a href=[^>]*/diensten/'     "header on /en/services/ links to /diensten/"
assert_grep "$PUBLIC_DIR/about/index.html"       'lang-menu[^<]*<li>[^<]*<a href=[^>]*/en/about/'     "header on /about/ links to /en/about/"
assert_grep "$PUBLIC_DIR/en/about/index.html"    'lang-menu[^<]*<li>[^<]*<a href=[^>]*/about/'        "header on /en/about/ links to /about/"

echo "==> spreker (NL) and speaker (EN): paired, linked from home"
assert_grep "$PUBLIC_DIR/spreker/index.html"    'hreflang=en href=https://westerweel.work/en/speaker/' "spreker -> en/speaker hreflang"
assert_grep "$PUBLIC_DIR/en/speaker/index.html" 'hreflang=nl href=https://westerweel.work/spreker/'    "en/speaker -> spreker hreflang"
assert_grep "$PUBLIC_DIR/index.html"            'href=/spreker/'                                        "NL home links to /spreker/"
assert_grep "$PUBLIC_DIR/en/index.html"         'href=/en/speaker/'                                     "EN home links to /en/speaker/"
assert_not_grep "$PUBLIC_DIR/index.html"        'SRE engineer'                                          "no 'SRE engineer' on NL home"

echo "==> cookie banner partial included"
assert_grep "$PUBLIC_DIR/index.html"    'cookie-term' "NL home includes cookie banner partial"
assert_grep "$PUBLIC_DIR/en/index.html" 'cookie-term' "EN home includes cookie banner partial"

echo "==> home: what the studio does, the calls to action, the proof (layouts/index.html, data/home.yml)"
assert_grep     "$PUBLIC_DIR/index.html"    '<h1 id=home-h1>Ik bouw mobiele apps en spellen' "NL home headline is Dutch"
assert_grep     "$PUBLIC_DIR/en/index.html" '<h1 id=home-h1>I build mobile apps and games'   "EN home headline is English"
assert_not_grep "$PUBLIC_DIR/en/index.html" 'Ik bouw'                                        "EN home is NOT Dutch"
for pair in "index.html:" "en/index.html:/en"; do
  f="$PUBLIC_DIR/${pair%%:*}"; pre="${pair##*:}"; name="${pair%%:*}"
  # The primary call to action is the first button of the page and a mailto with a subject.
  if (grep -oE '<a class="?btn[^>]*>' "$f" || true) | head -1 | grep -q 'btn-primary btn-big" href="mailto:mark@westerweel.work?subject='; then ok "$name: the first button is the primary call to action (mailto with a subject)"
  else fail "$name: the first button is not the primary mailto call to action"; fi
  n=$( (grep -o 'btn-primary btn-big" href="mailto:mark@westerweel.work?subject=' "$f" || true) | wc -l)
  if [[ "$n" -ge 3 ]]; then ok "$name: the call to action is repeated ($n times)"; else fail "$name: the call to action appears $n times, expected 3 or more (hero, after the apps, the band)"; fi
  assert_grep "$f" 'class=cta-note>[^<]*mark@westerweel.work' "$name: the address is readable beside the first call to action"
  assert_grep "$f" 'subject=Lantri'   "$name: a Lantri keep-me-posted mailto"
  assert_grep "$f" 'subject=Workshop' "$name: a workshop mailto"
  assert_not_grep "$f" '<form|<input|calendly|cal\.com|typeform' "$name: no form and no scheduling service"
  # The order is the story: the offer, the apps as proof, how it works, then the rest.
  if tr '\n' ' ' < "$f" | grep -qE 'id=aanbod.*id=apps.*id=werkwijze.*id=software.*id=sre.*id=workshops'; then ok "$name: offer, apps, how it works, software, then SRE and workshops"
  else fail "$name: the sections are not in the agreed order"; fi
  n=$( (grep -o '<li class=offer-item>' "$f" || true) | wc -l); if [[ "$n" -eq 4 ]]; then ok "$name: four offer points"; else fail "$name: $n offer points, expected 4"; fi
  n=$( (grep -o '<p class=offer-proof>' "$f" || true) | wc -l); if [[ "$n" -eq 4 ]]; then ok "$name: every offer point names its proof"; else fail "$name: $n proofs, expected 4"; fi
  n=$( (grep -o '<li class=step>' "$f" || true) | wc -l); if [[ "$n" -eq 4 ]]; then ok "$name: four steps"; else fail "$name: $n steps, expected 4"; fi
  assert_grep "$f" 'id=app-bazibo'  "$name: Bazibo tile"
  assert_grep "$f" 'id=app-cortibo' "$name: Cortibo tile"
  assert_grep "$f" 'id=app-nines'   "$name: Nines tile"
  assert_grep "$f" 'href=https://worldofnines.com/' "$name: links worldofnines.com"
  # Who for, price, whose code, what after (Mark's mails of 29 Dec 2026): beside the first call to action and under "How it works".
  assert_grep "$f" 'class=home-who>' "$name: who it is for, in the hero"
  assert_grep "$f" 'class=cta-terms>[^<]*€2[.,]000' "$name: the starting price beside the first call to action"
  assert_grep "$f" '<dl class=terms>' "$name: the terms under how it works"
  n=$( (grep -o '<div class=term>' "$f" || true) | wc -l); if [[ "$n" -eq 4 ]]; then ok "$name: four terms (who, price, code, afterwards)"; else fail "$name: $n terms, expected 4"; fi
  if tr '\n' ' ' < "$f" | grep -qE 'id=werkwijze.*<dl class=terms>.*id=software'; then ok "$name: the terms sit in how it works"; else fail "$name: the terms are not in how it works"; fi
  assert_grep "$f" 'href=https://bazibo.nl/'  "$name: links bazibo.nl"
  assert_grep "$f" 'href=https://cortibo.nl/' "$name: links cortibo.nl"
  assert_grep "$f" "href=$pre/(boekenclub|bookclub)/" "$name: links the book club"
  assert_grep "$f" "href=$pre/workshops/"             "$name: links workshops"
  shots=$(grep -oE '<img( class=app-icon)? src=/apps/[a-z]*/[^ ]*\.webp' "$f" | wc -l)
  if [[ "$shots" -eq 14 ]]; then ok "$name: three icons and eleven screenshots (two in the hero), served from the site"; else fail "$name: $shots app images, expected 14"; fi
  while IFS= read -r img; do
    if [[ -f "$PUBLIC_DIR$img" ]]; then :; else fail "$name: image $img missing"; fi
  done < <(grep -o '/apps/[a-z]*/[^ ">]*\.webp' "$f" | sort -u)
  # Every image has alt text; only the app icons and partner logos (each beside its name) have an empty one.
  if grep -o '<img [^>]*>' "$f" | grep -vE 'class=(app-icon|partner-logo)' | grep -vqE ' alt=("[^"]+"|[^" >]+)'; then fail "$name: an image without alt text"; else ok "$name: every image has alt text"; fi
  assert_not_grep "$f" ' style=' "no inline style on $name (site CSP)"
  # Nothing is loaded from another host: no src, srcset or stylesheet from elsewhere.
  if grep -oE '(src|srcset)="?https?://[^ >"]+' "$f" | grep -vq 'https://westerweel.work/'; then fail "$name loads something from elsewhere"
  elif grep -oE '<link[^>]*rel="?(preload )?stylesheet[^>]*>' "$f" | grep -qE 'href="?https?://' ; then fail "$name loads a stylesheet from elsewhere"
  elif grep -qE '<iframe|<object|<embed' "$f"; then fail "$name embeds something"
  else ok "$name loads nothing from elsewhere"; fi
done
# Collaborations: shown only when approved (data/partners.yml). No approved entry: nothing rendered.
approved=$( (grep -E '^[[:space:]]*(-[[:space:]]+)?approved:[[:space:]]*(true|yes|on)[[:space:]]*(#.*)?$' data/partners.yml || true) | wc -l)
for f in "$PUBLIC_DIR/index.html" "$PUBLIC_DIR/en/index.html"; do
  shown=$( (grep -o '<li class=partner>' "$f" || true) | wc -l)
  if [[ "$shown" -eq "$approved" ]]; then ok "${f#"$PUBLIC_DIR"/}: $shown collaborations shown, $approved approved"
  else fail "${f#"$PUBLIC_DIR"/}: $shown collaborations shown but $approved approved"; fi
  if [[ "$approved" -eq 0 ]]; then assert_not_grep "$f" 'id=samenwerkingen|home-partners-h' "${f#"$PUBLIC_DIR"/}: no empty collaborations strip"; fi
done
# Today exactly one collaboration is approved and shown: Milo, van Smart Display (Léon Nijkamp's yes, 29 Dec 2026).
if [[ "$approved" -eq 1 ]]; then ok "data/partners.yml: exactly one approved collaboration"; else fail "data/partners.yml: $approved approved, expected 1 (update this test with the partner's written yes)"; fi
assert_grep "$PUBLIC_DIR/index.html"    'class=partner-name>Milo, van Smart Display<' "NL home: the Milo collaboration"
assert_grep "$PUBLIC_DIR/en/index.html" 'class=partner-name>Milo, by Smart Display<'  "EN home: the Milo collaboration"
for pair in "index.html:nl" "en/index.html:en"; do
  f="$PUBLIC_DIR/${pair%%:*}"; l="${pair##*:}"
  assert_grep "$f" 'href=https://www.smartdisplay.nl/ rel=noopener' "${pair%%:*}: links smartdisplay.nl"
  assert_grep "$f" 'class=partner-logo-tile><img class=partner-logo src=/partners/milo[^ ]*\.svg' "${pair%%:*}: Milo logo on its light tile"
  assert_grep "$f" "<blockquote lang=$l><p>Bazibo (&amp;|&) Milo" "${pair%%:*}: Léon's quote in the page's language"
  assert_grep "$f" '<figcaption>Léon Nijkamp, Smart Display' "${pair%%:*}: the quote is attributed"
done
assert_not_grep "$PUBLIC_DIR/index.html" 'class=partner-translated' "NL home: the original quote is not marked as translated"
assert_grep     "$PUBLIC_DIR/en/index.html" 'class=partner-translated>\(translated\)' "EN home: the translated quote is marked"
for svg in "$PUBLIC_DIR"/partners/*.svg; do
  assert_not_grep "$svg" '<style|style=|<script' "${svg#"$PUBLIC_DIR"/}: no inline style or script (CSP)"
done
# The filter itself: a build with one approved and one unapproved entry shows only the first.
fx=$(mktemp -d)
mkdir -p "$fx/data" && cp data/*.yml data/*.json "$fx/data/"
printf 'partners:\n  - name: "Fixture Shown"\n    approved: true\n  - name: { nl: "Fixture Hidden", en: "Fixture Hidden EN" }\n    quote: { nl: "Fixture Hidden Quote", by: "Fixture Hidden Person" }\n    approved: false\n  - name: "Fixture Unmarked"\n' > "$fx/data/partners.yml"
if HUGO_DATADIR="$fx/data" "$HUGO_BIN" --quiet --minify -d "$fx/out" >/dev/null 2>&1; then
  if [[ $( (grep -o '<li class=partner>' "$fx/out/index.html" || true) | wc -l) -eq 1 ]] && grep -q 'Fixture Shown' "$fx/out/index.html" \
     && ! grep -qE 'Fixture Hidden|Fixture Unmarked' "$fx/out/index.html" "$fx/out/en/index.html"; then ok "collaborations: exactly the one approved fixture entry is rendered, no unapproved name (NL, EN)"
  else fail "collaborations: the approved filter does not hold"; fi
else fail "collaborations: the fixture build failed"; fi
rm -rf "$fx"
# Menu: apps first.
assert_grep "$PUBLIC_DIR/index.html"    'id=menu.*href=https://westerweel.work/apps/.*href=https://westerweel.work/diensten/.*href=https://westerweel.work/workshops/'          "NL menu: apps, sre, workshops"
assert_grep "$PUBLIC_DIR/en/index.html" 'id=menu.*href=https://westerweel.work/en/apps/.*href=https://westerweel.work/en/services/.*href=https://westerweel.work/en/workshops/' "EN menu: apps, sre, workshops"

echo "==> /apps/ (NL) and /en/apps/ (EN)"
assert_grep "$PUBLIC_DIR/apps/index.html"    'hreflang=en href=https://westerweel.work/en/apps/' "apps -> en/apps hreflang"
assert_grep "$PUBLIC_DIR/en/apps/index.html" 'hreflang=nl href=https://westerweel.work/apps/'    "en/apps -> apps hreflang"
for f in "$PUBLIC_DIR/apps/index.html" "$PUBLIC_DIR/en/apps/index.html"; do
  assert_grep "$f" 'id=app-bazibo'  "Bazibo card on ${f#"$PUBLIC_DIR"/}"
  assert_grep "$f" 'id=app-cortibo' "Cortibo card on ${f#"$PUBLIC_DIR"/}"
  assert_grep "$f" 'id=app-nines'   "Nines card on ${f#"$PUBLIC_DIR"/}"
  assert_grep "$f" '€2[.,]000' "the starting price on ${f#"$PUBLIC_DIR"/}"
  assert_not_grep "$f" ' style=' "no inline style on ${f#"$PUBLIC_DIR"/} (site CSP)"
done
echo "==> /code/: only apps that accept a Bazibo code"
# Nines takes BZB1. codes on worldofnines.com since 30 Dec 2026 (MWest2020/nines, release flag baziboCode; Mark's
# mail of 29 Dec 2026, 23:56: "Ja live"); its store apps only from version 1.1.0, so the card links the website only
# until 1.1.0 is live on Google Play and the App Store.
for f in "$PUBLIC_DIR/code/index.html" "$PUBLIC_DIR/en/code/index.html"; do
  assert_grep     "$f" 'id=app-bazibo'  "${f#"$PUBLIC_DIR"/}: Bazibo"
  assert_grep     "$f" 'id=app-cortibo' "${f#"$PUBLIC_DIR"/}: Cortibo"
  assert_grep     "$f" 'id=app-nines'   "${f#"$PUBLIC_DIR"/}: Nines (it takes a Bazibo code on worldofnines.com)"
  assert_grep     "$f" 'href=https://worldofnines.com/' "${f#"$PUBLIC_DIR"/}: Nines links worldofnines.com"
  assert_not_grep "$f" 'work\.westerweel\.nines|id6847529410' "${f#"$PUBLIC_DIR"/}: no Nines store link before store version 1.1.0 is live"
done
echo "==> the old text is kept: /eerder/ and /en/earlier/, linked from About"
assert_grep "$PUBLIC_DIR/eerder/index.html"    'hreflang=en href=https://westerweel.work/en/earlier/' "eerder -> en/earlier hreflang"
assert_grep "$PUBLIC_DIR/en/earlier/index.html" 'hreflang=nl href=https://westerweel.work/eerder/'    "en/earlier -> eerder hreflang"
assert_grep "$PUBLIC_DIR/about/index.html"     'href=/eerder/'    "About links the archive"
assert_grep "$PUBLIC_DIR/en/about/index.html"  'href=/en/earlier/' "EN About links the archive"
assert_grep "$PUBLIC_DIR/eerder/index.html"     'Soevereine platforms' "the old services text is on /eerder/"
assert_grep "$PUBLIC_DIR/en/earlier/index.html" 'Sovereign platforms'  "the old services text is on /en/earlier/"
assert_grep "$PUBLIC_DIR/eerder/index.html"     'Bazibo — spelletjes zonder reclame' "the old Bazibo project text is on /eerder/"

echo "==> fonts come from the site itself"
for f in fonts/fraunces-latin-600-normal.woff2 fonts/ibm-plex-mono-latin-500-normal.woff2 fonts/Fraunces-OFL.txt fonts/IBM-Plex-Mono-OFL.txt; do
  assert_file_exists "$PUBLIC_DIR/$f"
done
css=$(ls "$PUBLIC_DIR"/assets/css/stylesheet.*.css | head -1)
assert_grep     "$css" 'url\("?/fonts/fraunces-latin-600-normal.woff2' "stylesheet loads Fraunces from /fonts/"
assert_not_grep "$css" 'url\("?https?://'                             "stylesheet loads nothing from elsewhere"
assert_not_grep "$css" '@import'                                      "stylesheet imports nothing"

echo "==> only public projects are named; Lantri without a link to its site"
# Mark, 28 Dec 2026: only what is public now. The names that must not appear are
# not written in this public repository: they are read from a file outside it
# (one name per line, a regular expression each). Without the file the check is skipped.
PRIVATE_NAMES_FILE="${PRIVATE_NAMES_FILE:-$HOME/.config/westerweel-work/private-names.txt}"
if [[ -s "$PRIVATE_NAMES_FILE" ]]; then
  hits=$(grep -rliE -f "$PRIVATE_NAMES_FILE" content data/home.yml data/partners.yml layouts hugo.toml i18n 2>/dev/null || true)
  if [[ -z "$hits" ]]; then ok "no name from the private list in content, data, layouts or config"
  else fail "a name from the private list appears in: $(echo $hits)"; fi
else
  note "skip the private-names check (no $PRIVATE_NAMES_FILE)"
fi
# Lantri's own site is login only: never a link to a host with its name.
if grep -rqiE 'https?://[a-z0-9.-]*lantri' content data/home.yml layouts; then fail "a link to a Lantri host"; else ok "no link to a Lantri host"; fi
for f in "$PUBLIC_DIR/index.html" "$PUBLIC_DIR/en/index.html" "$PUBLIC_DIR/projecten/index.html" "$PUBLIC_DIR/en/projects/index.html"; do
  assert_grep "$f" 'Lantri' "Lantri named on ${f#"$PUBLIC_DIR"/}"
done
# The Lantri text says nothing about how it is built inside (Mark's rule for Lantri).
lantri_words='\bAI\b|taalmodel|language model|\bLLM\b|\bmodel(s|len)?\b|machine learning'
for f in content/nl/projecten.md content/en/projects.md; do
  block=$(awk '/^## Lantri/{on=1;next} /^## /{on=0} on' "$f")
  if [[ $(echo "$block" | wc -w) -lt 40 ]]; then fail "$f: no Lantri section found to check"
  elif echo "$block" | grep -qiE "$lantri_words"; then fail "$f: the Lantri section names what it must not"
  else ok "$f: the Lantri section stays within its rule"; fi
done
block=$(grep -A6 'name: "Lantri"' data/home.yml || true)
if [[ $(echo "$block" | grep -c 'name: "Lantri"') -ne 2 ]]; then fail "data/home.yml: expected a Lantri tile in both languages"
elif echo "$block" | grep -qiE "$lantri_words"; then fail "data/home.yml: the Lantri tile names what it must not"
else ok "data/home.yml: the Lantri tile stays within its rule"; fi

echo "==> boekenclub (NL) and bookclub (EN)"
assert_file_exists "$PUBLIC_DIR/boekenclub/index.html"
assert_file_exists "$PUBLIC_DIR/boekenclub/becoming-sre/index.html"
for deck in "$PUBLIC_DIR"/boekenclub/*/index.html "$PUBLIC_DIR"/en/bookclub/*/index.html; do
  [[ "$deck" == */assets/* ]] && continue
  bc_slides=$(grep -o 'class="slide' "$deck" | wc -l)
  if [[ "$bc_slides" -ge 7 && "$bc_slides" -le 9 ]]; then ok "$deck has $bc_slides slides (7-9)"
  else fail "$deck has $bc_slides slides, expected 7-9"; fi
  assert_not_grep "$deck" 'TODO' "no TODO left on $deck"
  assert_not_grep "$deck" 'style=' "no inline style on $deck (site CSP)"
  pdf=$(grep -o 'class=dl href=[^ >]*\|class="dl" href="[^"]*' "$deck" | sed -E 's/.*href="?//' | head -1)
  if [[ -n "$pdf" && -f "$PUBLIC_DIR$pdf" ]]; then ok "$deck offers its PDF ($pdf)"; else fail "$deck has no downloadable PDF"; fi
done
assert_grep "$PUBLIC_DIR/boekenclub/index.html" 'href="?/boekenclub/becoming-sre/' "boekenclub index links to the becoming-sre deck"
assert_grep "$PUBLIC_DIR/en/bookclub/index.html" 'href="?/en/bookclub/becoming-sre/' "bookclub index links to the English deck"
assert_grep "$PUBLIC_DIR/boekenclub/index.html" 'hreflang=en href=https://westerweel.work/en/bookclub/' "boekenclub -> en/bookclub hreflang"
assert_not_grep "$PUBLIC_DIR/index.xml" 'boekenclub/becoming-sre' "books stay out of the site RSS feed"

echo "==> /code/ (NL) and /en/code/ (EN): one code for all our apps"
assert_file_exists "$PUBLIC_DIR/code/index.html"
assert_file_exists "$PUBLIC_DIR/en/code/index.html"
assert_grep "$PUBLIC_DIR/code/index.html"    'hreflang=en href=https://westerweel.work/en/code/' "code -> en/code hreflang"
assert_grep "$PUBLIC_DIR/en/code/index.html" 'hreflang=nl href=https://westerweel.work/code/'    "en/code -> code hreflang"
for f in "$PUBLIC_DIR/code/index.html" "$PUBLIC_DIR/en/code/index.html"; do
  assert_grep "$f" 'id=app-bazibo' "Bazibo card on ${f#"$PUBLIC_DIR"/}"
  assert_grep "$f" 'id=app-cortibo' "Cortibo card on ${f#"$PUBLIC_DIR"/}"
  assert_grep "$f" 'hallo@bazibo.nl' "support address on ${f#"$PUBLIC_DIR"/}"
  assert_not_grep "$f" 'style=' "no inline style on ${f#"$PUBLIC_DIR"/} (site CSP)"
  # The site's own logo in the header is the one image allowed here.
  if sed -E 's#<img class=brand-logo src=/brand/[^>]*>##g' "$f" | grep -qE '<img|<iframe|src=https?://'; then
    fail "nothing loaded from elsewhere on ${f#"$PUBLIC_DIR"/}"
  else ok "nothing loaded from elsewhere on ${f#"$PUBLIC_DIR"/}"
  fi
  assert_not_grep "$f" 'Zirabo' "only apps that take the code, by their current names, on ${f#"$PUBLIC_DIR"/}"
  assert_not_grep "$f" 'zoals Cortibo|such as Cortibo' "no single app as an example on ${f#"$PUBLIC_DIR"/} (Mark, 24 Dec 2026)"
done
assert_grep "$PUBLIC_DIR/code/index.html"    'Deze code werkt in meerdere apps van ons' "NL lead: several apps"
assert_grep "$PUBLIC_DIR/en/code/index.html" 'This code works in several of our apps' "EN lead: several apps"
for f in "$PUBLIC_DIR/code/index.html" "$PUBLIC_DIR/en/code/index.html"; do
  # Mark, 25 Dec 2026: "Op de /code moet enkel staan welke apps beschikbaar zijn met een bestaande code. Geen nummers noemen."
  assert_not_grep "$f" '€|[0-9] ?euro|toestel|apparat|apparaten|device[^-]|koop|kocht|betal|\bbuy|bought|paying|abonnement|subscription|BZB1' "only which apps, no prices, counts or buying on ${f#"$PUBLIC_DIR"/} (Mark, 25 Dec 2026)"
done

echo "==> /werkwijze/ (NL) and /en/approach/ (EN): paired, linked from home and services, in the sitemap"
assert_grep "$PUBLIC_DIR/werkwijze/index.html"   'hreflang=en href=https://westerweel.work/en/approach/' "werkwijze -> en/approach hreflang"
assert_grep "$PUBLIC_DIR/en/approach/index.html" 'hreflang=nl href=https://westerweel.work/werkwijze/'   "en/approach -> werkwijze hreflang"
assert_grep "$PUBLIC_DIR/index.html"             'href=/werkwijze/'     "NL home links to /werkwijze/"
assert_grep "$PUBLIC_DIR/en/index.html"          'href=/en/approach/'   "EN home links to /en/approach/"
assert_grep "$PUBLIC_DIR/diensten/index.html"    'href=/werkwijze/'     "diensten links to /werkwijze/"
assert_grep "$PUBLIC_DIR/en/services/index.html" 'href=/en/approach/'   "services links to /en/approach/"
assert_grep "$PUBLIC_DIR/nl/sitemap.xml"         '<loc>https://westerweel.work/werkwijze/</loc>'   "NL sitemap lists /werkwijze/"
assert_grep "$PUBLIC_DIR/en/sitemap.xml"         '<loc>https://westerweel.work/en/approach/</loc>' "EN sitemap lists /en/approach/"
for f in "$PUBLIC_DIR/werkwijze/index.html" "$PUBLIC_DIR/en/approach/index.html"; do
  assert_grep     "$f" '€2[.,]000' "the starting price on ${f#"$PUBLIC_DIR"/}"
  # Only the package prices Mark approved (chat, 1 Jan 2027), all excl. VAT.
  amounts=$( (grep -oE '€[0-9]+([.,][0-9]{3})*(–[0-9]+([.,][0-9]{3})*)?' "$f" || true) | tr -d '.,' | sort -u | tr '\n' ' ')
  want=$(printf '%s\n' '€1250–2500' '€1750–2750' '€2000' '€2000–7500' '€4500–15000' '€95–130' | sort -u | tr '\n' ' ')
  if [[ "$amounts" == "$want" ]]; then ok "the approved prices on ${f#"$PUBLIC_DIR"/}"
  else fail "prices on ${f#"$PUBLIC_DIR"/}: $amounts"; fi
  assert_grep     "$f" 'excl\. (btw|VAT)' "prices excl. VAT on ${f#"$PUBLIC_DIR"/}"
  assert_not_grep "$f" '[Ll]akken|[Rr]edact' "no 'lakken' or 'redact' on ${f#"$PUBLIC_DIR"/}"
  assert_not_grep "$f" ' style=' "no inline style on ${f#"$PUBLIC_DIR"/} (site CSP)"
done

for f in index.html en/index.html apps/index.html en/apps/index.html diensten/index.html en/services/index.html werkwijze/index.html en/approach/index.html; do
  assert_not_grep "$PUBLIC_DIR/$f" '[Gg]een vaste prijs|[Nn]o fixed price|[Tt]here is no fixed' "no 'no fixed price' on $f"
done

# No payment or contract terms anywhere on the site (Mark, mail, 1 Jan 2027).
# -z: a phrase wrapped over two lines still matches.
terms=$(grep -rlziP '50\s*%\s+(vooraf|upfront|bij\s+oplevering|on\s+delivery)|vaste\s+prijs\s+per\s+pakket|fixed\s+price\s+per\s+package' "$PUBLIC_DIR" || true)
if [[ -z "$terms" ]]; then ok "no payment terms anywhere on the site"
else fail "payment terms on the site: $terms"
fi

echo "==> every content file declares translationKey"
missing_tk_count=0
while IFS= read -r -d '' f; do
  if ! grep -qE '^translationKey:[[:space:]]*"[^"]+"' "$f"; then
    fail "$f missing or empty translationKey"
    missing_tk_count=$((missing_tk_count + 1))
  fi
done < <(find content -name '*.md' -print0)
if [[ "$missing_tk_count" -eq 0 ]]; then
  ok "all content files declare translationKey"
fi

echo "==> NL/EN translationKey parity"
# Every translationKey in NL must exist in EN, and vice versa. If a post
# is added in one language and not the other, this fails — keeping the
# bilingual content invariant honest.
extract_keys() {
  local dir="$1"
  find "$dir" -name '*.md' -exec grep -hE '^translationKey:' {} + 2>/dev/null || true
}
nl_keys=$(extract_keys content/nl | sed -E 's/translationKey:[[:space:]]*"([^"]+)".*/\1/' | sort -u)
en_keys=$(extract_keys content/en | sed -E 's/translationKey:[[:space:]]*"([^"]+)".*/\1/' | sort -u)
missing_in_en=$(comm -23 <(echo "$nl_keys") <(echo "$en_keys"))
missing_in_nl=$(comm -13 <(echo "$nl_keys") <(echo "$en_keys"))
if [[ -z "$missing_in_en" && -z "$missing_in_nl" ]]; then
  ok "NL/EN translationKey sets match"
else
  if [[ -n "$missing_in_en" ]]; then
    while IFS= read -r k; do fail "translationKey '$k' in NL, missing in EN"; done <<< "$missing_in_en"
  fi
  if [[ -n "$missing_in_nl" ]]; then
    while IFS= read -r k; do fail "translationKey '$k' in EN, missing in NL"; done <<< "$missing_in_nl"
  fi
fi

echo "==> SEO basics"
# meta author tag filled site-wide (was empty before params.Author was set)
for f in \
  "$PUBLIC_DIR/index.html" \
  "$PUBLIC_DIR/en/index.html" \
  "$PUBLIC_DIR/diensten/index.html" \
  "$PUBLIC_DIR/about/index.html"
do
  assert_grep "$f" 'name=author content="Mark Westerweel"' "meta author filled on ${f#"$PUBLIC_DIR"/}"
done

# Full Person JSON-LD (with sameAs) only on home + both about pages
assert_grep "$PUBLIC_DIR/index.html"           '"sameAs":\["https://github.com/MWest2020","https://www.linkedin.com/in/mark-westerweel/"\]' "Person schema on NL home"
assert_grep "$PUBLIC_DIR/en/index.html"        '"sameAs":\["https://github.com/MWest2020","https://www.linkedin.com/in/mark-westerweel/"\]' "Person schema on EN home"
assert_grep "$PUBLIC_DIR/about/index.html"     '"sameAs":\["https://github.com/MWest2020","https://www.linkedin.com/in/mark-westerweel/"\]' "Person schema on NL about"
assert_grep "$PUBLIC_DIR/en/about/index.html"  '"sameAs":\["https://github.com/MWest2020","https://www.linkedin.com/in/mark-westerweel/"\]' "Person schema on EN about"

# Person schema must NOT leak onto service/post pages (they have their own BlogPosting/Person)
assert_not_grep "$PUBLIC_DIR/diensten/index.html"  '"sameAs":\[' "full Person schema NOT on diensten"
assert_not_grep "$PUBLIC_DIR/en/services/index.html" '"sameAs":\[' "full Person schema NOT on en/services"

echo "==> /nu/ overview (generated from data/status.json by ratatoskr)"
assert_grep "$PUBLIC_DIR/nu/index.html"     'hreflang=en href=https://westerweel.work/en/now/' "nu -> en/now hreflang"
assert_grep "$PUBLIC_DIR/en/now/index.html" 'hreflang=nl href=https://westerweel.work/nu/'     "en/now -> nu hreflang"
assert_grep "$PUBLIC_DIR/nu/index.html"     '<time datetime=[0-9]{4}-[0-9]{2}-[0-9]{2}T'     "nu shows the generation time"
assert_grep "$PUBLIC_DIR/nu/index.html"     'Nog te doen in deze fase'                       "nu shows the gap per project"
assert_grep "$PUBLIC_DIR/en/now/index.html" 'Still to do in this phase'                      "en/now shows the gap per project"
assert_grep "$PUBLIC_DIR/nu/index.html"     '<progress value=[0-9]+ max=[0-9]+'              "nu shows progress toward done"
assert_not_grep "$PUBLIC_DIR/nu/index.html" 'Wacht op Mark'                                  "nu carries no questions to Mark (they go by mail)"
assert_not_grep "$PUBLIC_DIR/nu/index.html" 'class="now[^"]*"[^>]* style='                   "nu has no inline styles (CSP)"

# Sitemap layout: /sitemap.xml is the index, real URLs live in per-language
# sub-sitemaps because Hugo splits them when the site has multiple languages.
if [[ -f "$PUBLIC_DIR/sitemap.xml" ]]; then ok "sitemap.xml (index) exists"; else fail "sitemap.xml missing"; fi
assert_grep "$PUBLIC_DIR/sitemap.xml" 'https://westerweel.work/nl/sitemap.xml' "sitemap index references NL sub-sitemap"
assert_grep "$PUBLIC_DIR/sitemap.xml" 'https://westerweel.work/en/sitemap.xml' "sitemap index references EN sub-sitemap"
# Each key page must be in its language's sub-sitemap.
assert_grep "$PUBLIC_DIR/nl/sitemap.xml" 'https://westerweel.work/about/'       "NL sub-sitemap lists /about/"
assert_grep "$PUBLIC_DIR/nl/sitemap.xml" 'https://westerweel.work/diensten/'    "NL sub-sitemap lists /diensten/"
assert_grep "$PUBLIC_DIR/en/sitemap.xml" 'https://westerweel.work/en/about/'    "EN sub-sitemap lists /en/about/"
assert_grep "$PUBLIC_DIR/en/sitemap.xml" 'https://westerweel.work/en/services/' "EN sub-sitemap lists /en/services/"

# robots.txt allows everything (Hugo generates "Disallow:" with empty value
# which is the canonical "allow all" in the robots.txt spec) and points at
# the sitemap.
assert_grep    "$PUBLIC_DIR/robots.txt" 'Sitemap: https://westerweel.work/sitemap.xml' "robots.txt points at sitemap"
assert_grep    "$PUBLIC_DIR/robots.txt" '^Disallow:[[:space:]]*$'                     "robots.txt disallows nothing"
assert_not_grep "$PUBLIC_DIR/robots.txt" '^Disallow:[[:space:]]*/'                    "robots.txt does NOT disallow everything"

# Stale names: a renamed project must not come back on the standing pages
# (data/renames.yml, shared with ratatoskr's orchestrator/site_freshness.py).
# Blog posts keep the name of their day. A mention right after a "formerly"
# marker (eerder, voorheen, formerly, previously, ex-) is allowed.
while IFS= read -r old; do
  [[ -z "$old" ]] && continue
  hits=$(perl -ne 'BEGIN{$o=shift} while(/(?<![\w-])\Q$o\E(?!\w)/gi){ my $pre=substr($_,0,$-[0]); next if $pre =~ /(eerder|voorheen|formerly|previously|ex-)\W{0,3}$/i; print "$ARGV:$. " } close ARGV if eof' "$old" content/nl/*.md content/en/*.md || true)
  if [[ -z "$hits" ]]; then ok "no stale name '$old' on the standing pages"
  else fail "stale name '$old' (data/renames.yml): $hits"
  fi
done < <(sed -n 's/^[[:space:]]*-[[:space:]]*old:[[:space:]]*//p' data/renames.yml | tr -d '"')

echo "==> Logo and favicons (brand/)"
for f in favicon.ico favicon.svg favicon-16x16.png favicon-32x32.png apple-touch-icon.png safari-pinned-tab.svg \
         brand/ww-lockup-horizontal-color-dark.svg brand/ww-mark-color-dark.svg; do
  assert_file_exists "$PUBLIC_DIR/$f"
done
for page in index.html en/index.html nu/index.html en/now/index.html; do
  assert_grep "$PUBLIC_DIR/$page" '<img class=brand-logo src=/brand/ww-lockup-horizontal-color-dark.svg alt="Westerweel Works"' "$page: logo in the header"
  assert_grep "$PUBLIC_DIR/$page" '<link rel=icon type=image/svg\+xml href=https://westerweel.work/favicon.svg>' "$page: svg favicon linked"
done
for f in static/favicon.svg static/safari-pinned-tab.svg static/brand/*.svg; do
  assert_not_grep "$f" '<style|style=|<script' "$f has no inline style or script (CSP)"
done
for pair in favicon/favicon.ico:favicon.ico favicon/favicon.svg:favicon.svg favicon/favicon-16x16.png:favicon-16x16.png \
            favicon/favicon-32x32.png:favicon-32x32.png favicon/apple-touch-icon.png:apple-touch-icon.png \
            favicon/safari-pinned-tab.svg:safari-pinned-tab.svg \
            svg/ww-lockup-horizontal-color-dark.svg:brand/ww-lockup-horizontal-color-dark.svg \
            svg/ww-mark-color-dark.svg:brand/ww-mark-color-dark.svg; do
  if cmp -s "brand/${pair%%:*}" "static/${pair##*:}"; then ok "static/${pair##*:} equals its master in brand/"
  else fail "static/${pair##*:} differs from brand/${pair%%:*}"
  fi
done

echo
echo "==> $PASS passed, $FAIL failed"
[[ "$FAIL" -eq 0 ]]
