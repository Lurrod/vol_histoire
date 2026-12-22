'use strict';

const { pickLangMany } = require('../../i18n');
const { slugify } = require('../../utils/url');
const airplanesRepo = require('../../repositories/airplanes');
const referentialsRepo = require('../../repositories/referentials');

// Cache-Control commun aux référentiels (rarement modifiés)
// public : cacheable par CDN/proxies + navigateur
// max-age=300 (5 min) côté client + s-maxage=3600 (1h) côté CDN
// stale-while-revalidate=600 : sert l'ancien en arrière-plan pendant le refresh
const REFERENTIALS_CACHE = 'public, max-age=300, s-maxage=3600, stale-while-revalidate=600';

/**
 * Valeurs valides des filtres de GET /airplanes, lues en base au premier appel
 * puis gardées en mémoire. Les référentiels viennent de fichiers SQL : aucune
 * route ne les modifie à l'exécution, donc pas d'invalidation nécessaire.
 */
function createFilterValues(getPool) {
  let cached = null;
  async function get() {
    if (cached) return cached;
    const values = await airplanesRepo.loadFilterValues(getPool());
    cached = {
      generations: new Set(values.generations),
      typeNames: new Set(values.typeNames),
      warNames: new Set(values.warNames),
      missionNames: new Set(values.missionNames),
    };
    return cached;
  }
  return { get, invalidate: () => { cached = null; } };
}

async function listCountries(ctx, req, res) {
  const rows = await referentialsRepo.listCountriesWithAirplanes(ctx.getPool());
  res.set('Cache-Control', REFERENTIALS_CACHE);
  res.json(pickLangMany(rows, req.lang, ['name'], ['name']));
}

// Nations de conception + nombre de fiches — alimente la carte de l'accueil.
// `name` (FR canonique) est renvoyé en plus du nom traduit : c'est la valeur
// qu'attend le filtre `country` de GET /airplanes, qui compare sur countries.name.
async function listNations(ctx, req, res) {
  const nations = await referentialsRepo.listNations(ctx.getPool());
  const nameFr = nations.map((r) => r.name);
  const rows = pickLangMany(nations, req.lang, ['name'], ['name'])
    .map((row, i) => ({ ...row, name_fr: nameFr[i] }));
  res.set('Cache-Control', REFERENTIALS_CACHE);
  res.json(rows);
}

async function listGenerations(ctx, req, res) {
  const rows = await referentialsRepo.listGenerations(ctx.getPool());
  res.set('Cache-Control', REFERENTIALS_CACHE);
  res.json(rows.map((row) => row.generation));
}

async function listTypes(ctx, req, res) {
  const rows = await referentialsRepo.listTypes(ctx.getPool());
  res.set('Cache-Control', REFERENTIALS_CACHE);
  res.json(pickLangMany(rows, req.lang, ['name', 'description']));
}

async function listManufacturers(ctx, req, res) {
  const rows = await referentialsRepo.listManufacturers(ctx.getPool());
  res.set('Cache-Control', REFERENTIALS_CACHE);
  res.json(pickLangMany(rows, req.lang, ['name', 'country_name'], ['name', 'country_name']));
}

// Endpoint combiné : récupère tous les référentiels en 1 seul round-trip.
// Permet au frontend de loader filtres + dropdowns en parallèle (Promise.all SQL)
// au lieu de 4 requêtes HTTP séquentielles.
async function listReferentials(ctx, req, res) {
  const { countries, generations, types, manufacturers, wars, missions } =
    await referentialsRepo.loadAll(ctx.getPool());

  res.set('Cache-Control', REFERENTIALS_CACHE);
  res.json({
    // On expose le nom canonique FR (name_fr) en plus du nom traduit (name),
    // pour que le frontend puisse utiliser le FR comme clé d'URL stable
    // (indépendante de la langue d'affichage).
    countries: pickLangMany(countries, req.lang, ['name'], ['name']).map((c, i) => ({
      ...c,
      name_fr: countries[i].name,
    })),
    generations: generations.map((row) => row.generation),
    types: pickLangMany(types, req.lang, ['name', 'description']).map((t, i) => ({
      ...t,
      name_fr: types[i].name,
    })),
    manufacturers: pickLangMany(manufacturers, req.lang, ['name', 'country_name'], ['name', 'country_name']),
    wars: pickLangMany(wars, req.lang, ['name'], ['name']).map((w, i) => ({
      ...w,
      name_fr: wars[i].name,
      slug: slugify(wars[i].name),
    })),
    missions: pickLangMany(missions, req.lang, ['name'], ['name']).map((m, i) => ({
      ...m,
      name_fr: missions[i].name,
    })),
  });
}

module.exports = {
  createFilterValues,
  listCountries, listNations, listGenerations, listTypes, listManufacturers, listReferentials,
};
