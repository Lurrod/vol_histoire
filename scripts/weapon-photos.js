#!/usr/bin/env node
/* Photos des armes : recadre les originaux retenus et écrit leurs déclinaisons.
 *
 *   node scripts/weapon-photos.js [--only <texte>] [--force] [--purge]
 *
 * Lit .lots/armes/photos/choix.json (hors git) :
 *   { "<slug>": { arme, credit, licence, source, original, crop: [g, h, d, b] } }
 *   crop : cadre gardé, en fractions de l'image (absent : image entière).
 * Écrit dans frontend/assets/weapons/ :
 *   <slug>.jpg et .avif      page de l'arme, 1 280 px au plus
 *   <slug>-640.avif et .webp liste des armes
 * et tools/lots/armement/photos.json (empreinte, auteur, licence, source), lu
 * par tools/lots/armement_build.py. Une arme absente du choix perd sa photo ;
 * au-delà de PURGE_MAX armes, le script s'arrête sans --purge (choix incomplet ?).
 */
'use strict';

const crypto = require('crypto');
const fs = require('fs');
const os = require('os');
const path = require('path');

const ROOT = path.join(__dirname, '..');
const WORK = path.join(ROOT, '.lots', 'armes', 'photos');
const OUT = path.join(ROOT, 'frontend', 'assets', 'weapons');
const INDEX = path.join(ROOT, 'tools', 'lots', 'armement', 'photos.json');
const MAX_WIDTH = 1280;
const MAX_HEIGHT = 1000;
const CARD_WIDTH = 640;
const PURGE_MAX = 5;
const SUFFIXES = ['.jpg', '.avif', '-640.avif', '-640.webp'];

/** Cadre en pixels ; null si l'image est gardée entière. */
function cropBox(crop, width, height) {
  if (!crop) return null;
  const [x0, y0, x1, y1] = crop.map((v) => Math.min(1, Math.max(0, v)));
  const box = {
    left: Math.round(x0 * width), top: Math.round(y0 * height),
    width: Math.round((x1 - x0) * width), height: Math.round((y1 - y0) * height),
  };
  if (box.width < 1 || box.height < 1) throw new Error(`cadre vide : ${crop}`);
  box.width = Math.min(box.width, width - box.left);
  box.height = Math.min(box.height, height - box.top);
  return box;
}

async function encode(slug, choice) {
  const sharp = require('sharp'); // ici : les tests chargent ce module sans les dépendances de la racine
  // rotate() : l'orientation de l'appareil photo d'abord, le cadre ensuite.
  const upright = await sharp(path.join(WORK, 'originaux', choice.original)).rotate().toBuffer({ resolveWithObject: true });
  const box = cropBox(choice.crop, upright.info.width, upright.info.height);
  const base = box ? await sharp(upright.data).extract(box).toBuffer() : upright.data;
  const full = () => sharp(base).flatten({ background: '#ffffff' }).toColourspace('srgb')
    .resize({ width: MAX_WIDTH, height: MAX_HEIGHT, fit: 'inside', withoutEnlargement: true });
  const card = () => full().resize({ width: CARD_WIDTH, withoutEnlargement: true });
  const [jpg, avif, cardAvif, cardWebp] = await Promise.all([
    full().jpeg({ quality: 82, mozjpeg: true }).toBuffer(),
    full().avif({ quality: 55, effort: 4 }).toBuffer(),
    card().avif({ quality: 52, effort: 4 }).toBuffer(),
    card().webp({ quality: 76, effort: 5 }).toBuffer(),
  ]);
  const files = [jpg, avif, cardAvif, cardWebp];
  files.forEach((data, i) => fs.writeFileSync(path.join(OUT, slug + SUFFIXES[i]), data));
  const { width, height } = await sharp(jpg).metadata();
  return { width, height };
}

/** Empreinte des quatre fichiers publiés : l'adresse change dès que l'un d'eux change. */
function revision(dir, slug) {
  const hash = crypto.createHash('sha256');
  SUFFIXES.forEach((s) => hash.update(fs.readFileSync(path.join(dir, slug + s))));
  return hash.digest('hex').slice(0, 8);
}

/** Armes de l'index qui perdraient leur photo avec ce choix. */
function lostWeapons(known, choices) {
  const kept = new Set(Object.values(choices).map((c) => c.arme));
  return Object.keys(known).filter((name) => !kept.has(name));
}

/** Entrée d'index d'une arme ; hors du filtre, l'ancienne reste telle quelle (image ET auteur). */
async function entry(slug, choice, old, { only, force }) {
  const key = crypto.createHash('sha256').update(JSON.stringify([choice.source, choice.crop || null])).digest('hex').slice(0, 8);
  if (!slug.includes(only)) return old;
  const fresh = !force && old && old.key === key && SUFFIXES.every((s) => fs.existsSync(path.join(OUT, slug + s)));
  const { width, height } = fresh ? old : await encode(slug, choice);
  const { licence, source } = choice;
  return { rev: revision(OUT, slug), key, width, height, credit: choice.credit || null, licence, source };
}

async function main() {
  const args = process.argv.slice(2);
  const only = args.includes('--only') ? args[args.indexOf('--only') + 1] : '';
  const choices = JSON.parse(fs.readFileSync(path.join(WORK, 'choix.json'), 'utf8'));
  const known = fs.existsSync(INDEX) ? JSON.parse(fs.readFileSync(INDEX, 'utf8')) : {};
  const lost = lostWeapons(known, choices);
  if (lost.length > PURGE_MAX && !args.includes('--purge')) {
    throw new Error(`${lost.length} armes perdraient leur photo (${lost.slice(0, 5).join(', ')}…) : relancer avec --purge si c'est voulu`);
  }
  fs.mkdirSync(OUT, { recursive: true });

  const index = {};
  const queue = Object.keys(choices).sort();
  const work = async () => {
    for (let slug = queue.shift(); slug; slug = queue.shift()) {
      const name = choices[slug].arme;
      const made = await entry(slug, choices[slug], known[name], { only, force: args.includes('--force') });
      if (made) index[name] = made;
    }
  };
  await Promise.all(Array.from({ length: Math.max(1, Math.min(4, os.cpus().length - 2)) }, work));

  const wanted = new Set(Object.keys(choices).flatMap((slug) => SUFFIXES.map((s) => slug + s)));
  fs.readdirSync(OUT).filter((f) => !wanted.has(f)).forEach((f) => fs.unlinkSync(path.join(OUT, f)));
  const sorted = Object.fromEntries(Object.keys(index).sort().map((k) => [k, index[k]]));
  fs.writeFileSync(INDEX, `${JSON.stringify(sorted, null, 1)}\n`);
  const weight = fs.readdirSync(OUT).reduce((n, f) => n + fs.statSync(path.join(OUT, f)).size, 0);
  console.log(`${Object.keys(sorted).length} photos, ${(weight / 1048576).toFixed(1)} Mo`);
}

if (require.main === module) {
  main().catch((err) => { console.error(err); process.exit(1); });
}

module.exports = { cropBox, revision, lostWeapons, entry };
