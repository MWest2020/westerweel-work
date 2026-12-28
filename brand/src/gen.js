// Westerweel Works logo set: SVG generator.
//
// Mark: four ink tiles laid as a W, with a fifth coral tile still being placed
// (redrawn as vector from the chosen exploration "agy 3", 23 Dec 2026).
// Wordmark: "westerweel" in Fraunces 600, "works" in IBM Plex Mono 500
// (the typography of concept 5, "Woordmerk"). Text is outlined: no font needed to use the files.
//
// Only needed to regenerate brand/svg. Usage:
//   npm i --prefix /tmp/ww-brand opentype.js @fontsource/fraunces@5.0.8 @fontsource/ibm-plex-mono@5.0.8
//   NODE_PATH=/tmp/ww-brand/node_modules NODE_MODULES=/tmp/ww-brand/node_modules node brand/src/gen.js
const o = require('opentype.js');
const fs = require('fs');
const path = require('path');
const OUT = process.env.OUT || path.join(__dirname, '..', 'svg');
const CURSOR = process.env.CURSOR === '1'; // rejected variant, kept for comparison only
fs.mkdirSync(OUT, { recursive: true });

const NM = process.env.NODE_MODULES || path.join(process.cwd(), 'node_modules');
const F = (pkg, file) => {
  const b = fs.readFileSync(path.join(NM, '@fontsource', pkg, 'files', file));
  return o.parse(b.buffer.slice(b.byteOffset, b.byteOffset + b.length));
};
const fraunces = F('fraunces', 'fraunces-latin-600-normal.woff');
const mono = F('ibm-plex-mono', 'ibm-plex-mono-latin-500-normal.woff');

const P = {
  ink: '#1C2B4A', coral: '#E9705B', sea: '#2A756C', seaLight: '#5FB3A6', paper: '#F5F0E6',
  black: '#000000', white: '#FFFFFF',
};
const SCHEMES = {
  color: { tile: P.ink, acc: P.coral, text: P.ink, sub: P.sea },
  'color-dark': { tile: P.paper, acc: P.coral, text: P.paper, sub: P.seaLight },
  mono: { tile: P.ink, acc: P.ink, text: P.ink, sub: P.ink },
  'mono-reversed': { tile: P.paper, acc: P.paper, text: P.paper, sub: P.paper },
  black: { tile: P.black, acc: P.black, text: P.black, sub: P.black },
  white: { tile: P.white, acc: P.white, text: P.white, sub: P.white },
};

const n = (v) => +v.toFixed(2);

// ---------- Mark, in a 140 x 75 box ----------
// Measured from the source render: tile centres 25 apart on both axes, side 31.3, radius 4.8;
// the loose tile is a touch larger (32.5), turned 17 degrees and lifted up and to the right.
const MW = 140, MH = 75;
function mark(c, { small = false } = {}) {
  // `small` is the optical variant for 16-32 px: the tiles touch, so the W is one solid shape.
  const s = small ? 35.4 : 31.3, r = small ? 3 : 4.8;
  const x0 = 20.2, y0 = 29.8;
  const tile = (x, y, side, rad, fill, rot) =>
    `<rect x="${n(x - side / 2)}" y="${n(y - side / 2)}" width="${n(side)}" height="${n(side)}" rx="${rad}" fill="${fill}" transform="rotate(${rot} ${n(x)} ${n(y)})"/>`;
  return [
    tile(x0, y0, s, r, c.tile, 45),
    tile(x0 + 25, y0 + 25, s, r, c.tile, 45),
    tile(x0 + 50, y0, s, r, c.tile, 45),
    tile(x0 + 75, y0 + 25, s, r, c.tile, 45),
    tile(x0 + 100.5, y0 - 10.3, small ? 34 : 32.5, small ? 4 : 5, c.acc, 17),
  ].join('');
}

// ---------- Wordmark ----------
function txt(font, s, size, x, y, tracking = 0) {
  let cx = x, d = '';
  const glyphs = font.stringToGlyphs(s);
  glyphs.forEach((g, i) => {
    d += g.getPath(cx, y, size).toPathData(2);
    let adv = g.advanceWidth * size / font.unitsPerEm;
    if (i < glyphs.length - 1) adv += font.getKerningValue(g, glyphs[i + 1]) * size / font.unitsPerEm;
    cx += adv + tracking * size / 1000;
  });
  return { d, w: cx - x - tracking * size / 1000 };
}
// Returns paths with the baseline at y and the left edge of the "w" at x.
function wordmark(c, size, x, y) {
  const a = txt(fraunces, 'westerweel', size, x, y, -10);
  const bx = x + a.w + size * 0.3;
  const b = txt(mono, 'works', size * 0.86, bx, y, 0);
  let w = bx + b.w - x - size * 0.03;
  let body = `<path d="${a.d}" fill="${c.text}"/><path d="${b.d}" fill="${c.sub}"/>`;
  if (CURSOR) {
    body += `<rect x="${n(bx + b.w + size * 0.1)}" y="${n(y - size * 0.156)}" width="${n(size * 0.53)}" height="${n(size * 0.156)}" rx="${n(size * 0.023)}" fill="${c.acc}"/>`;
    w += size * 0.63;
  }
  return { body, w };
}
// Fraunces 600 metrics used for alignment (fractions of the font size)
const XH = 0.49, ASC = 0.74, DESC = 0.02;

const svg = (w, h, body, title, bg) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${n(w)} ${n(h)}" width="${n(w)}" height="${n(h)}" role="img" aria-label="${title}"><title>${title}</title>${bg ? `<rect width="${n(w)}" height="${n(h)}"${bg.rx ? ` rx="${bg.rx}"` : ''} fill="${bg.fill}"/>` : ''}${body}</svg>\n`;
const write = (name, s) => fs.writeFileSync(path.join(OUT, name), s);
const at = (x, y, k, inner) => `<g transform="translate(${n(x)} ${n(y)}) scale(${n(k)})">${inner}</g>`;

for (const [kind, c] of Object.entries(SCHEMES)) {
  const sfx = kind === 'color' ? '' : `-${kind}`;

  // Mark only (tight box; clear space is the user's job, see README)
  write(`ww-mark${sfx}.svg`, svg(MW, MH, mark(c), 'Westerweel Works'));

  // Wordmark only
  {
    const size = 64, wm = wordmark(c, size, 0, size * ASC);
    write(`ww-wordmark${sfx}.svg`, svg(wm.w, size * (ASC + DESC) + 1, wm.body, 'westerweel works'));
  }

  // Horizontal lockup: mark, then the wordmark; the x-height is centred on the mark.
  {
    const size = 64, k = 1.15, mh = MH * k;
    const base = mh / 2 + XH * size / 2;
    const gap = 26;
    const wm = wordmark(c, size, MW * k + gap, base);
    write(`ww-lockup-horizontal${sfx}.svg`, svg(MW * k + gap + wm.w, mh, at(0, 0, k, mark(c)) + wm.body, 'Westerweel Works'));
  }

  // Stacked lockup: the whole mark centred above the wordmark, as in the source.
  {
    const size = 44, k = 1.5;
    const wm0 = wordmark(c, size, 0, 0);
    const W = Math.max(wm0.w, MW * k);
    const wx = (W - wm0.w) / 2;
    const mx = (W - MW * k) / 2;
    const top = MH * k, base = top + 22 + size * ASC;
    const wm = wordmark(c, size, wx, base);
    const total = Math.max(W, mx + MW * k);
    write(`ww-lockup-stacked${sfx}.svg`, svg(total, base + size * DESC + 1, at(mx, 0, k, mark(c)) + wm.body, 'Westerweel Works'));
  }
}

// ---------- Icons (square, own background, so they work on light and dark tabs) ----------
// App-style icon: rounded square, ink ground, paper tiles, coral tile.
function icon({ size = 512, rx = 0, small = false, c = { tile: P.paper, acc: P.coral }, bg = P.ink, pad = 0.11, dy = 0.012 }) {
  const k = size * (1 - 2 * pad) / MW;
  const x = size * pad, y = (size - MH * k) / 2 + size * dy;
  return svg(size, size, at(x, y, k, mark(c, { small })), 'Westerweel Works', { fill: bg, rx });
}
write('ww-icon.svg', icon({ size: 512, rx: 112 }));
write('ww-icon-square.svg', icon({ size: 512, rx: 0, pad: 0.17 })); // full bleed: apple-touch, maskable, avatars (circle safe)
write('ww-icon-mono.svg', icon({ size: 512, rx: 112, c: { tile: P.paper, acc: P.paper } }));
write('ww-icon-light.svg', icon({ size: 512, rx: 112, c: { tile: P.ink, acc: P.coral }, bg: P.paper }));
// Favicon: optical small-size drawing, less padding.
write('favicon.svg', icon({ size: 64, rx: 10, small: true, pad: 0.07, dy: 0 }));
// Safari pinned tab: one colour, no ground.
write('safari-pinned-tab.svg', svg(MW, MW, at(0, (MW - MH) / 2, 1, mark(SCHEMES.black, { small: true })), 'Westerweel Works'));

console.log('ok', fs.readdirSync(OUT).length, 'files', CURSOR ? '(cursor variant)' : '');
