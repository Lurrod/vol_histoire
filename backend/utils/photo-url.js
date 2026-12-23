'use strict';

/**
 * Adresses des photos d'appareils : ?v= vaut 1, ou l'empreinte du contenu pour
 * une photo remplacée sous le même nom. Une photo inchangée garde donc son
 * adresse, et le cache d'un an, d'une version du site à l'autre.
 *
 * Même règle que frontend/js/shared/picture.js : deux adresses différentes
 * feraient télécharger la photo deux fois. photo-revisions.json est généré
 * par « npm run build » (scripts/photo-revisions.js).
 */
const REVISIONS = require('./photo-revisions.json');

const LOCAL_IMAGE_RE = /^\/assets\/airplanes\/([^/?#]+)\.(jpe?g|png)$/i;

function photoRevision(name, revisions = REVISIONS) {
  return Object.hasOwn(revisions, name) ? revisions[name] : '1';
}

/**
 * Adresses des déclinaisons d'une photo locale, ou null (photo distante,
 * absente, ou adresse qui porte déjà des paramètres).
 * @returns {{ avif: string, avifMedium: string, webp: string, img: string,
 *   thumbAvif: string, thumbWebp: string }|null}
 */
function photoSources(url, revisions = REVISIONS) {
  const match = LOCAL_IMAGE_RE.exec(url || '');
  if (!match) return null;
  const name = match[1];
  const v = `?v=${photoRevision(name, revisions)}`;
  const dir = '/assets/airplanes';
  return {
    avif: `${dir}/${name}.avif${v}`,
    avifMedium: `${dir}/m800/${name}.avif${v}`,
    webp: `${dir}/${name}.webp${v}`,
    img: `${url}${v}`,
    thumbAvif: `${dir}/thumbs/${name}.avif${v}`,
    thumbWebp: `${dir}/thumbs/${name}.webp${v}`,
  };
}

/**
 * Déclinaisons de la photo d'une arme (scripts/weapon-photos.js), ou null.
 * L'adresse enregistrée porte déjà l'empreinte du contenu : ?v=3fa94c1b.
 * @returns {{ img: string, avif: string, cardAvif: string, cardWebp: string }|null}
 */
function weaponPhotoSources(url) {
  const match = /^(\/assets\/weapons\/[\w-]+)\.jpg(\?v=[0-9a-f]+)$/.exec(url || '');
  if (!match) return null;
  const [, base, v] = match;
  return { img: url, avif: `${base}.avif${v}`, cardAvif: `${base}-640.avif${v}`, cardWebp: `${base}-640.webp${v}` };
}

module.exports = { photoRevision, photoSources, weaponPhotoSources };
