'use strict';

/**
 * Adresse et fabrication de l'image de partage d'une fiche.
 *
 * L'adresse porte une empreinte de tout ce qui est dessiné (photo, nom, pays,
 * année, crédit, dessin) : elle change avec le contenu, donc les réseaux
 * sociaux et les caches ne gardent jamais une image périmée, et peuvent
 * garder longtemps une image à jour.
 *
 * Fabrication à la demande : environ 0,15 s de calcul par image. Les images
 * récentes restent en mémoire, une même image demandée deux fois n'est
 * calculée qu'une fois, et deux calculs au plus tournent ensemble.
 */
const crypto = require('crypto');
const path = require('path');
const { slugify } = require('./url');
const { yearOf } = require('./calendar-date');
const { photoRevision } = require('./photo-url');
const shareCard = require('./share-card');

const PHOTO_DIR = path.join(__dirname, '../../frontend/assets/airplanes');
const PHOTO_RE = /^\/assets\/airplanes\/(([\w.-]+)\.(?:jpe?g|png))$/i;

const MAX_CACHED = 60; // environ 60 Ko par image
const MAX_RUNNING = 2;
const MAX_WAITING = 20;

/** Photo locale de l'appareil, ou null (absente, distante). */
function localPhoto(imageUrl) {
  const match = PHOTO_RE.exec(imageUrl || '');
  if (!match || match[1].includes('..')) return null;
  return { file: path.join(PHOTO_DIR, match[1]), revision: `${match[2]}:${photoRevision(match[2])}` };
}

/** Données dessinées, dans la langue demandée. */
function cardData(aircraft, lang) {
  const isEn = lang === 'en';
  return {
    name: (isEn && aircraft.name_en) || aircraft.name,
    country: (isEn && aircraft.country_name_en) || aircraft.country_name || '',
    year: yearOf(aircraft.date_operationel) || yearOf(aircraft.date_first_fly) || null,
    credit: aircraft.image_credit || '',
    licence: aircraft.image_licence || '',
    lang: isEn ? 'en' : 'fr',
  };
}

function fingerprint(aircraft, lang) {
  const photo = localPhoto(aircraft.image_url);
  const parts = [shareCard.DESIGN_VERSION, photo && photo.revision, cardData(aircraft, lang)];
  return crypto.createHash('sha256').update(JSON.stringify(parts)).digest('hex').slice(0, 10);
}

/** Chemin de l'image de partage, ou null si la fiche n'a pas de photo locale. */
function shareImagePath(aircraft, lang) {
  if (!localPhoto(aircraft.image_url)) return null;
  const query = `${lang === 'en' ? 'lang=en&' : ''}v=${fingerprint(aircraft, lang)}`;
  return `/partage/${slugify(aircraft.name)}-${aircraft.id}.jpg?${query}`;
}

function createShareImages({ render = shareCard.renderCard } = {}) {
  const cache = new Map(); // du plus ancien au plus récent
  const pending = new Map();
  const waiting = [];
  let running = 0;

  function remember(key, image) {
    cache.delete(key);
    cache.set(key, image);
    if (cache.size > MAX_CACHED) cache.delete(cache.keys().next().value);
    return image;
  }

  async function slot() {
    if (running >= MAX_RUNNING) {
      if (waiting.length >= MAX_WAITING) throw new Error('Trop d\'images de partage en attente');
      await new Promise((resolve) => { waiting.push(resolve); });
    }
    running += 1;
  }

  async function build(aircraft, lang) {
    await slot();
    try {
      return await render(localPhoto(aircraft.image_url).file, cardData(aircraft, lang));
    } finally {
      running -= 1;
      const next = waiting.shift();
      if (next) next();
    }
  }

  /** @returns {Promise<Buffer>} JPEG ; rejette si l'image ne peut être faite */
  async function get(aircraft, lang) {
    const key = `${aircraft.id}:${lang}:${fingerprint(aircraft, lang)}`;
    if (cache.has(key)) return remember(key, cache.get(key));
    if (!pending.has(key)) {
      pending.set(key, build(aircraft, lang)
        .then((image) => remember(key, image))
        .finally(() => pending.delete(key)));
    }
    return pending.get(key);
  }

  return { get };
}

module.exports = { createShareImages, shareImagePath, fingerprint, localPhoto, cardData };
