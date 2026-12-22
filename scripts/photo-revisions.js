/**
 * Empreinte des photos d'appareils : une photo garde la même adresse d'une
 * version du site à l'autre tant que ses fichiers ne changent pas.
 *
 * Les adresses portent ?v=1. Une photo remplacée sous le même nom reçoit
 * l'empreinte de son nouveau contenu (?v=3fa94c1b) : le navigateur la
 * retélécharge, elle seule.
 *
 * scripts/photo-baseline.json garde l'empreinte de chaque photo à sa première
 * apparition ; celles qui en diffèrent forment la liste des révisions, écrite
 * dans backend/utils/photo-revisions.json (lue par le serveur) et recopiée
 * dans frontend/js/shared/photo-revisions.js. Fichiers versionnés, régénérés
 * par « npm run build » : la CI échoue s'ils sont périmés.
 */
const crypto = require('crypto');
const fs = require('fs');
const path = require('path');

const PHOTOS = path.join(__dirname, '..', 'frontend', 'assets', 'airplanes');
const BASELINE = path.join(__dirname, 'photo-baseline.json');
const REVISIONS = path.join(__dirname, '..', 'backend', 'utils', 'photo-revisions.json');
const CLIENT = path.join(__dirname, '..', 'frontend', 'js', 'shared', 'photo-revisions.js');

// Une photo = l'original et ses déclinaisons (scripts/convert-images.js).
const FOLDERS = ['', 'm800', 'thumbs'];
const PHOTO_EXT = /\.(?:jpe?g|png|webp|avif)$/i;

/** { nom de photo : empreinte de tous ses fichiers }, trié par nom. */
function hashPhotos(root) {
  const hashes = new Map();
  for (const folder of FOLDERS) {
    const dir = path.join(root, folder);
    if (!fs.existsSync(dir)) continue;
    for (const file of fs.readdirSync(dir).filter(f => PHOTO_EXT.test(f)).sort()) {
      const name = file.replace(PHOTO_EXT, '');
      if (!hashes.has(name)) hashes.set(name, crypto.createHash('sha256'));
      hashes.get(name).update(`${folder}/${file}\0`).update(fs.readFileSync(path.join(dir, file)));
    }
  }
  return Object.fromEntries(Array.from(hashes.keys()).sort()
    .map(name => [name, hashes.get(name).digest('hex').slice(0, 8)]));
}

/**
 * Référence complétée des photos nouvelles, débarrassée des photos supprimées,
 * et révisions des photos dont le contenu a changé depuis leur première
 * apparition.
 */
function compare(hashes, baseline) {
  const nextBaseline = {};
  const revisions = {};
  for (const [name, hash] of Object.entries(hashes)) {
    nextBaseline[name] = Object.hasOwn(baseline, name) ? baseline[name] : hash;
    if (nextBaseline[name] !== hash) revisions[name] = hash;
  }
  return { baseline: nextBaseline, revisions };
}

function readJson(file) {
  return fs.existsSync(file) ? JSON.parse(fs.readFileSync(file, 'utf8')) : {};
}

function writeIfChanged(file, text) {
  const current = fs.existsSync(file) ? fs.readFileSync(file, 'utf8').replace(/\r\n/g, '\n') : null;
  if (current !== text) fs.writeFileSync(file, text, 'utf8');
}

function clientSource(revisions) {
  return [
    '/* Généré par scripts/build-js.js (scripts/photo-revisions.js) — ne pas éditer.',
    ' * Photos remplacées sous le même nom : empreinte à placer dans ?v=. */',
    '(function () {',
    '  window.VH = window.VH || {};',
    '  window.VH.shared = window.VH.shared || {};',
    `  window.VH.shared.photoRevisions = ${JSON.stringify(revisions)};`,
    '})();',
    '',
  ].join('\n');
}

function writePhotoRevisions() {
  const { baseline, revisions } = compare(hashPhotos(PHOTOS), readJson(BASELINE));
  writeIfChanged(BASELINE, `${JSON.stringify(baseline, null, 1)}\n`);
  writeIfChanged(REVISIONS, `${JSON.stringify(revisions, null, 2)}\n`);
  writeIfChanged(CLIENT, clientSource(revisions));
  return { photos: Object.keys(baseline).length, revised: Object.keys(revisions).length };
}

module.exports = { hashPhotos, compare, clientSource, writePhotoRevisions };
