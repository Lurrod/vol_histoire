'use strict';

const express = require('express');
const asyncHandler = require('../middleware/asyncHandler');
const { slugify, buildDetailsPath } = require('../utils/url');
const homeRepo = require('../repositories/home');

// Accueil : données des sections dynamiques de la page (constructeurs, générations,
// décennies, comparateur, mur de photos, conflits). Cache mémoire par langue.
const TTL = 5 * 60 * 1000;

/** Nom dans la langue demandée, repli sur le français. */
function localized(fr, en, lang) {
  return lang === 'en' && en ? en : fr;
}

/** Retire toute balise HTML (certains crédits de photo en portent) et rogne les espaces. */
function stripTags(text) {
  return String(text).replace(/<[^>]*>/g, ' ').replace(/\s+/g, ' ').trim();
}

/** Ordre éditorial des listes curées ; les noms absents de la base sont ignorés. */
function pickCurated(rows, names, lang, build) {
  const byName = new Map(rows.map((r) => [r.name, r]));
  return names.flatMap((entry) => {
    const row = byName.get(entry.name);
    return row ? [build(row, entry)] : [];
  });
}

function buildPayload(raw, lang) {
  const compare = pickCurated(
    raw.compare, homeRepo.COMPARE_NAMES, lang,
    (r, entry) => ({
      id: r.id,
      name: entry.label || localized(r.name, r.name_en, lang),
      path: buildDetailsPath(r.id, r.name),
      mach: r.mach ?? null,
      combat_radius: r.combat_radius ?? null,
      thrust_total: r.thrust_total ?? null,
      mtow_t: r.mtow_t ?? null,
      ceiling: r.ceiling ?? null,
      units_built: r.units_built ?? null,
    })
  ).sort((a, b) => a.name.localeCompare(b.name, 'fr'));

  const wall = pickCurated(
    raw.wall, homeRepo.WALL_NAMES.map((name) => ({ name })), lang,
    (r) => ({
      id: r.id,
      name: localized(r.name, r.name_en, lang),
      path: buildDetailsPath(r.id, r.name),
      image_url: r.image_url,
      image_credit: stripTags(r.image_credit),
      image_licence: r.image_licence,
    })
  ).filter((w) => w.image_credit);

  return {
    manufacturers: {
      total: raw.manufacturers.total,
      top: raw.manufacturers.top.map((m) => ({
        name: localized(m.name, m.name_en, lang),
        country_code: m.country_code ?? null,
        count: m.count,
      })),
    },
    generations: raw.generations.map((g) => ({ generation: g.generation, count: g.count })),
    decades: raw.decades.map((d) => ({ decade: d.decade, count: d.count })),
    compare,
    wall,
    wars: raw.wars.map((w) => ({
      slug: slugify(w.name),
      name: localized(w.name, w.name_en, lang),
      start_year: w.start_year ?? null,
      end_year: w.end_year ?? null,
      count: w.count,
    })),
  };
}

module.exports = function createHomeRouter(getPool) {
  const router = express.Router();
  const cache = new Map(); // lang → { data, time }

  router.get('/home', asyncHandler(async (req, res) => {
    const lang = req.lang === 'en' ? 'en' : 'fr';
    const hit = cache.get(lang);
    if (hit && Date.now() - hit.time < TTL) {
      res.setHeader('X-Cache', 'HIT');
      return res.json(hit.data);
    }
    const data = buildPayload(await homeRepo.loadHome(getPool()), lang);
    cache.set(lang, { data, time: Date.now() });
    res.setHeader('X-Cache', 'MISS');
    return res.json(data);
  }));

  // Appelé après ajout, modification ou suppression d'une fiche.
  router.invalidateCache = () => { cache.clear(); };

  return router;
};

module.exports.buildPayload = buildPayload;
