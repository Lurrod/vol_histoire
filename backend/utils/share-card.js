'use strict';

/**
 * Image de partage d'une fiche (1200 × 630, JPEG) : photo plein cadre, nom,
 * pays et année, signature du site, crédit de la photo.
 *
 * buildOverlay est pure (données → SVG transparent) ; renderCard la pose sur
 * la photo avec sharp. Le texte est dessiné en tracés (share-glyphs.json,
 * scripts/build-share-glyphs.py) : le résultat ne dépend pas des polices
 * installées sur le serveur.
 */
const fs = require('fs');
const path = require('path');
const FONTS = require('./share-glyphs.json');

const WIDTH = 1200;
const HEIGHT = 630;
const MARGIN = 56;
const BASELINE = HEIGHT - 44; // ligne du crédit et de la signature
/** Part du surplus de hauteur rognée en haut : plus que la moitié, pour
 * remonter l'appareil au-dessus du texte. */
const CROP_TOP = 0.75;
const TEXT_WIDTH = WIDTH - 2 * MARGIN;

// Palette de la charte (frontend/css/tokens.css).
const GOLD = '#C8A96E';
const PAPER = '#F5F2EC';
const NIGHT = '#0D0D0D';

const NAME_SIZES = [104, 92, 80, 68];
const LOGO_PATH = path.join(__dirname, '../../frontend/assets/logo/vh-lockup-horizontal-gold.svg');

/** À changer quand le dessin change : les réseaux gardent l'image par adresse. */
const DESIGN_VERSION = 1;

/** Remplace une lettre absente de la police par sa lettre de base (ş → s). */
function toDrawable(text, weight) {
  return [...String(text)].map((c) => {
    if (FONTS[weight].glyphs[c]) return c;
    const base = c.normalize('NFD')[0];
    return FONTS[weight].glyphs[base] ? base : c;
  }).join('');
}

/** Le texte est-il entièrement dessinable avec la police ? */
function isDrawable(text, weight) {
  return [...text].every((c) => FONTS[weight].glyphs[c]);
}

function textWidth(text, weight, size) {
  const { unitsPerEm, glyphs, kerning } = FONTS[weight];
  const chars = [...text];
  const units = chars.reduce((sum, c, i) =>
    sum + (glyphs[c] ? glyphs[c][0] : 0) + (kerning[c + chars[i + 1]] || 0), 0);
  return (units * size) / unitsPerEm;
}

/** Tracés d'une ligne ; les lettres absentes de la police sont ignorées. */
function textPaths(text, { weight, size, x, y, fill, opacity = 1 }) {
  const { unitsPerEm, glyphs, kerning } = FONTS[weight];
  const scale = size / unitsPerEm;
  const chars = [...text];
  let cursor = 0;
  const paths = chars.map((c, i) => {
    const glyph = glyphs[c];
    if (!glyph) return '';
    const at = cursor;
    cursor += glyph[0] + (kerning[c + chars[i + 1]] || 0);
    return glyph[1] ? `<path transform="translate(${at} 0)" d="${glyph[1]}"/>` : '';
  }).join('');
  return `<g fill="${fill}" fill-opacity="${opacity}" transform="translate(${x} ${y}) scale(${scale.toFixed(5)} ${(-scale).toFixed(5)})">${paths}</g>`;
}

/** Coupe en deux lignes, à l'espace qui les équilibre le mieux. */
function splitInTwo(text, weight, size) {
  const words = text.split(' ');
  const cuts = words.slice(1).map((_, i) => [words.slice(0, i + 1).join(' '), words.slice(i + 1).join(' ')]);
  const widest = (lines) => Math.max(...lines.map((l) => textWidth(l, weight, size)));
  return cuts.reduce((best, lines) => (!best || widest(lines) < widest(best) ? lines : best), null);
}

/** Nom sur une ligne si possible, sinon sur deux, au plus grand corps qui tient. */
function layoutName(name) {
  const fits = (lines, size) => lines && lines.every((l) => textWidth(l, 700, size) <= TEXT_WIDTH);
  const single = NAME_SIZES.slice(0, 3).find((size) => fits([name], size));
  if (single) return { size: single, lines: [name] };
  const double = NAME_SIZES.slice(1).find((size) => fits(splitInTwo(name, 700, size), size));
  if (double) return { size: double, lines: splitInTwo(name, 700, double) };
  return { size: 60, lines: [truncate(name, 700, 60, TEXT_WIDTH)] };
}

function truncate(text, weight, size, max) {
  if (textWidth(text, weight, size) <= max) return text;
  let out = [...text];
  while (out.length > 1 && textWidth(`${out.join('').trimEnd()}…`, weight, size) > max) out = out.slice(0, -1);
  return `${out.join('').trimEnd()}…`;
}

/**
 * Crédit de la photo. Un auteur écrit dans un alphabet absent de la police
 * n'est pas dessiné à moitié : la carte renvoie alors à la fiche, qui le cite.
 */
function creditLine({ credit, licence, lang }) {
  const author = String(credit || '').replace(/<[^>]*>/g, ' ').replace(/\s+/g, ' ').trim();
  const terms = String(licence || '').trim();
  if (!author && !terms) return '';
  const label = lang === 'en' ? 'Photo: ' : 'Photo\u00a0: ';
  const elsewhere = lang === 'en' ? 'author named on the page' : 'auteur cité sur la fiche';
  const drawn = toDrawable(author, 500);
  const who = isDrawable(drawn, 500) ? drawn : elsewhere;
  return label + [who, terms].filter(Boolean).join(' / ');
}

/**
 * Calque SVG transparent posé sur la photo.
 * @param {{ name: string, country?: string, year?: number|null, credit?: string,
 *   licence?: string, lang?: 'fr'|'en' }} card
 */
function buildOverlay(card) {
  const { size, lines } = layoutName(toDrawable(card.name, 700));
  const credit = truncate(creditLine(card), 500, 22, TEXT_WIDTH - 330);
  const facts = toDrawable([card.country, card.year].filter(Boolean).join('  ·  '), 500);
  const factsY = BASELINE - 52;
  const lastLineY = factsY - (facts ? 56 : 0);
  const nameSvg = lines.map((line, i) => textPaths(line, {
    weight: 700, size, x: MARGIN, y: Math.round(lastLineY - (lines.length - 1 - i) * size * 0.98), fill: PAPER,
  })).join('');
  // Le voile monte jusqu'au-dessus du nom : lisible aussi sur un ciel clair.
  const top = Math.max(0, lastLineY - lines.length * size - 90) / HEIGHT;
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${WIDTH}" height="${HEIGHT}" viewBox="0 0 ${WIDTH} ${HEIGHT}">`
    + `<defs><linearGradient id="v" x1="0" y1="0" x2="0" y2="1"><stop offset="${top.toFixed(3)}" stop-color="${NIGHT}" stop-opacity="0"/><stop offset="${((top + 0.8) / 2 + 0.05).toFixed(3)}" stop-color="${NIGHT}" stop-opacity="0.56"/><stop offset="0.88" stop-color="${NIGHT}" stop-opacity="0.9"/></linearGradient></defs>`
    + `<rect width="${WIDTH}" height="${HEIGHT}" fill="url(#v)"/>`
    + nameSvg
    + (facts ? textPaths(facts, { weight: 500, size: 40, x: MARGIN, y: factsY, fill: GOLD }) : '')
    + (credit ? textPaths(credit, { weight: 500, size: 22, x: MARGIN, y: BASELINE, fill: PAPER, opacity: 0.72 }) : '')
    + '</svg>';
}

// Chargé à la première image seulement : sans sharp (installation partielle),
// le site démarre et la route renvoie la photo brute.
function loadSharp() {
  const sharp = require('sharp');
  sharp.cache(false);
  sharp.concurrency(1); // un serveur partagé : pas tous les cœurs pour une image
  return sharp;
}

/** Photo ramenée à 1200 × 630 (proportions gardées, surplus rogné). */
async function cropPhoto(sharp, photoPath) {
  const { width, height } = await sharp(photoPath).metadata();
  const scale = Math.max(WIDTH / width, HEIGHT / height);
  const size = { width: Math.ceil(width * scale), height: Math.ceil(height * scale) };
  return sharp(photoPath).resize({ ...size, fit: 'fill' }).extract({
    left: Math.floor((size.width - WIDTH) / 2),
    top: Math.floor((size.height - HEIGHT) * CROP_TOP),
    width: WIDTH,
    height: HEIGHT,
  });
}

/**
 * @param {string} photoPath fichier de la photo
 * @param {object} card voir buildOverlay
 * @returns {Promise<Buffer>} JPEG
 */
async function renderCard(photoPath, card) {
  const sharp = loadSharp();
  const logo = await sharp(await fs.promises.readFile(LOGO_PATH), { density: 144 }).resize({ width: 290 }).png().toBuffer();
  const { height } = await sharp(logo).metadata();
  const photo = await cropPhoto(sharp, photoPath);
  return photo
    .composite([
      { input: Buffer.from(buildOverlay(card)) },
      { input: logo, left: WIDTH - MARGIN - 290 + 8, top: BASELINE - height + 18 },
    ])
    .jpeg({ quality: 84, mozjpeg: true })
    .toBuffer();
}

module.exports = {
  WIDTH, HEIGHT, DESIGN_VERSION, buildOverlay, renderCard, layoutName, creditLine, textWidth, truncate, isDrawable,
};
