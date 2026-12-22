'use strict';

/**
 * GET /partage/<slug>-<id>.jpg[?lang=en] : image de partage d'une fiche
 * (og:image, twitter:image). Si elle ne peut pas être composée, la photo
 * brute prend sa place : un lien partagé n'est jamais sans image.
 */
const express = require('express');
const logger = require('../logger');
const { idFromSlug } = require('../utils/url');
const { isValidDbId } = require('../middleware/input-guards');
const asyncHandler = require('../middleware/asyncHandler');
const { findAircraftForSsr } = require('../repositories/ssr-details');
const { createShareImages, fingerprint, localPhoto } = require('../utils/share-image');

const YEAR_S = 365 * 24 * 3600;
const DAY_S = 24 * 3600;

function createShareImageRouter(getPool, { limiter, images = createShareImages() } = {}) {
  const router = express.Router();
  const guards = limiter ? [limiter] : [];

  router.get('/partage/:file', ...guards, asyncHandler(async (req, res, next) => {
    const match = /^([\w-]+)\.jpg$/.exec(req.params.file);
    const id = match && idFromSlug(match[1]);
    if (!id || !isValidDbId(id)) return next();
    const aircraft = await findAircraftForSsr(getPool(), Number(id));
    if (!aircraft || !localPhoto(aircraft.image_url)) return next();

    const lang = req.query.lang === 'en' ? 'en' : 'fr';
    const version = fingerprint(aircraft, lang);
    // Ancienne empreinte (lien déjà partagé) : image à jour, gardée un jour.
    const fresh = req.query.v === version;
    let image;
    try {
      image = await images.get(aircraft, lang);
    } catch (err) {
      logger.warn('Image de partage non composée', { id: aircraft.id, error: err.message });
      res.set('Cache-Control', 'no-store');
      return res.redirect(302, aircraft.image_url);
    }
    res.set('Cache-Control', fresh ? `public, max-age=${YEAR_S}, immutable` : `public, max-age=${DAY_S}`);
    res.set('ETag', `"${version}"`);
    return res.type('image/jpeg').send(image);
  }));

  return router;
}

module.exports = createShareImageRouter;
