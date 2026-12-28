# Westerweel Works: logo

Chosen by Mark on 28 December 2026: the tile mark (exploration "agy 3" of 23 December) with the
typography of the wordmark concept. The mark was redrawn as vector from the raster exploration;
the text is outlined, so no font is needed to use the files.

The mark: four tiles laid as a W, and a fifth, coral tile that is still being placed.
The wordmark: `westerweel` in Fraunces 600, `works` in IBM Plex Mono 500, all lower case.

## Files

| Folder | What |
|---|---|
| `svg/` | The masters. `ww-mark` (mark only), `ww-wordmark`, `ww-lockup-horizontal`, `ww-lockup-stacked`, `ww-icon` (app-style square). |
| `png/` | The same, rendered: lockups 240 px high (stacked 480), mark 512 px high, icons 512 px. Transparent ground. |
| `favicon/` | `favicon.svg`, `favicon.ico` (16, 32, 48), `favicon-16x16.png`, `favicon-32x32.png`, `apple-touch-icon.png` (180), `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `safari-pinned-tab.svg`. |
| `src/gen.js` | Generates `svg/`. Only needed to change the drawing; the command is at the top of the file. |

Variants, as a suffix on the file name:

| Suffix | Use on | Colours |
|---|---|---|
| (none) | light ground | ink tiles and name, coral tile, sea-green `works` |
| `-color-dark` | dark ground | paper tiles and name, coral tile, light sea-green `works` |
| `-mono` | light ground, one colour | all ink |
| `-mono-reversed` | dark ground, one colour | all paper |
| `-black`, `-white` | print, stamps, engraving, a coloured ground | pure black, pure white |

Icons: `ww-icon` (ink ground, rounded), `ww-icon-square` (full bleed, safe inside a circle: avatars,
apple-touch, maskable), `ww-icon-light` (paper ground), `ww-icon-mono`.

## Colours

| Name | Hex | Where |
|---|---|---|
| Ink | `#1C2B4A` | tiles and name on light; ground of the icon |
| Coral | `#E9705B` | the fifth tile, nothing else |
| Sea | `#2A756C` | `works` on light |
| Sea light | `#5FB3A6` | `works` on dark |
| Paper | `#F5F0E6` | tiles and name on dark; a warm light ground |

Contrast (WCAG): ink on paper 12.4, sea on paper 4.8, sea on white 5.4, sea light on ink 5.7,
coral on ink 4.6. Coral on paper is 2.7: it is an accent in the mark, never a colour for text.
Where colour is not available or the ground is busy, use a mono variant.

## Clear space

Keep one tile free on every side: the width of one of the four tiles, corner to corner
(29% of the width of the mark). Nothing else comes inside that space: no text, no edge, no other logo.

## Minimum size

| | Screen | Print |
|---|---|---|
| Mark only | 24 px wide | 8 mm |
| Horizontal lockup | 160 px wide | 40 mm |
| Stacked lockup | 110 px wide | 28 mm |
| Icon | 16 px, and then `favicon/` | n/a |

Below 32 px always take the files in `favicon/`: there the four tiles touch, so the W is one solid
shape with the coral tile beside it. At 16 px it reads as a W with a coral dot, not as five tiles.
Do not scale `ww-mark.svg` down that far.

## Do not

- Recolour, add a shadow, outline or gradient, or turn the tiles.
- Move or drop the coral tile, or give another tile the coral.
- Set the name in another typeface, or in capitals.
- Put the colour version on a photo or a mid-tone ground: use `-white` or `-black`.

## On the site

`static/` holds copies of what the site serves: the favicon files in the root and
`static/brand/ww-lockup-horizontal-color-dark.svg` and `ww-mark-color-dark.svg` for the header
(`layouts/_partials/header.html`). After regenerating, copy those again; the smoke test fails if they differ.

## Not yet done

A trademark check (BOIP, EUIPO) before the logo goes on anything that is sold.
