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
  "$PUBLIC_DIR/en/speaker/index.html"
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

echo "==> spreker (NL) and speaker (EN): paired, in the menu, linked from home"
assert_grep "$PUBLIC_DIR/spreker/index.html"    'hreflang=en href=https://westerweel.work/en/speaker/' "spreker -> en/speaker hreflang"
assert_grep "$PUBLIC_DIR/en/speaker/index.html" 'hreflang=nl href=https://westerweel.work/spreker/'    "en/speaker -> spreker hreflang"
assert_grep "$PUBLIC_DIR/index.html"            'id=menu.*href=https://westerweel.work/spreker/'        "NL menu links to /spreker/"
assert_grep "$PUBLIC_DIR/en/index.html"         'id=menu.*href=https://westerweel.work/en/speaker/'     "EN menu links to /en/speaker/"
assert_grep "$PUBLIC_DIR/index.html"            'class=cta-link href=/spreker/'                         "NL home calls to /spreker/"
assert_grep "$PUBLIC_DIR/en/index.html"         'class=cta-link href=/en/services/'                     "EN home calls to /en/services/"
assert_not_grep "$PUBLIC_DIR/index.html"        'SRE engineer'                                          "no 'SRE engineer' on NL home"

echo "==> cookie banner partial included"
assert_grep "$PUBLIC_DIR/index.html"    'cookie-term' "NL home includes cookie banner partial"
assert_grep "$PUBLIC_DIR/en/index.html" 'cookie-term' "EN home includes cookie banner partial"

echo "==> home intro flips per language"
assert_grep    "$PUBLIC_DIR/index.html"    'Ik bouw' "NL home intro is Dutch"
assert_grep    "$PUBLIC_DIR/en/index.html" 'I build' "EN home intro is English"
assert_not_grep "$PUBLIC_DIR/en/index.html" 'Ik bouw' "EN home intro is NOT Dutch"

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
  if sed -E 's#<img class=brand-logo src=https://westerweel\.work/brand/[^>]*>##g' "$f" | grep -qE '<img|<iframe|src=https?://'; then
    fail "nothing loaded from elsewhere on ${f#"$PUBLIC_DIR"/}"
  else ok "nothing loaded from elsewhere on ${f#"$PUBLIC_DIR"/}"
  fi
  assert_not_grep "$f" 'Nines|Zirabo' "only apps that take the code on ${f#"$PUBLIC_DIR"/}"
  assert_not_grep "$f" 'zoals Cortibo|such as Cortibo' "no single app as an example on ${f#"$PUBLIC_DIR"/} (Mark, 24 Dec 2026)"
done
assert_grep "$PUBLIC_DIR/code/index.html"    'Deze code werkt in meerdere apps van ons' "NL lead: several apps"
assert_grep "$PUBLIC_DIR/en/code/index.html" 'This code works in several of our apps' "EN lead: several apps"
for f in "$PUBLIC_DIR/code/index.html" "$PUBLIC_DIR/en/code/index.html"; do
  # Mark, 25 Dec 2026: "Op de /code moet enkel staan welke apps beschikbaar zijn met een bestaande code. Geen nummers noemen."
  assert_not_grep "$f" '€|[0-9] ?euro|toestel|apparat|apparaten|device[^-]|koop|kocht|betal|\bbuy|bought|paying|abonnement|subscription|BZB1' "only which apps, no prices, counts or buying on ${f#"$PUBLIC_DIR"/} (Mark, 25 Dec 2026)"
done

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
  assert_grep "$PUBLIC_DIR/$page" '<img class=brand-logo src=https://westerweel.work/brand/ww-lockup-horizontal-color-dark.svg alt="Westerweel Works"' "$page: logo in the header"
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
