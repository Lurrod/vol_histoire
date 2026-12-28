'use strict';

const { pickLang, pickLangMany } = require('../../i18n');
const { slugify } = require('../../utils/url');
const airplanesRepo = require('../../repositories/airplanes');
const favoritesRepo = require('../../repositories/favorites');

// Champs traduits d'une liaison appareil-conflit : rôle et camp de l'appareil.
const WAR_FIELDS = ['name', 'description', 'role', 'side_name'];

// Filiation : maillons lus de chaque côté de l'appareil.
const MAX_LINEAGE_DEPTH = 6;

async function getAirplane(ctx, req, res) {
  const airplane = await airplanesRepo.findById(ctx.getPool(), req.params.id);
  if (!airplane) {
    return res.status(404).json({ message: 'Avion non trouvé' });
  }
  // Page du constructeur : slug du nom français, comme celui des conflits.
  const { has_manufacturer_page: hasPage, ...sheet } = airplane;
  const row = pickLang(
    { ...sheet, manufacturer_slug: hasPage ? slugify(sheet.manufacturer_name) : null },
    req.lang,
    ['name', 'complete_name', 'little_description', 'description', 'status',
     'manufacturer_name', 'type_name', 'country_name', 'generation_description',
     'predecessor_name', 'successor_name', 'rival_name',
     'variants', 'engine_type'],
    ['name', 'complete_name', 'manufacturer_name', 'country_name',
     'predecessor_name', 'successor_name', 'rival_name'] // noms propres
  );
  res.json(row);
}

/** Armes traduites ; slug : page de l'arme (nom français), null si elle n'en a pas. */
function weaponRows(rows, lang) {
  return pickLangMany(rows, lang, ['name', 'description'], ['name']).map(({ has_page: hasPage, ...weapon }, i) => ({
    ...weapon,
    slug: hasPage ? slugify(rows[i].name) : null,
  }));
}

async function getArmament(ctx, req, res) {
  const rows = await airplanesRepo.findArmament(ctx.getPool(), req.params.id);
  res.json(weaponRows(rows, req.lang));
}

/** Pays utilisateurs traduits, dans l'ordre alphabétique de la langue. */
function operatorRows(rows, lang) {
  return pickLangMany(rows, lang, ['name', 'note'], ['name'])
    .sort((a, b) => a.name.localeCompare(b.name, lang));
}

async function getOperators(ctx, req, res) {
  const rows = await airplanesRepo.findOperators(ctx.getPool(), req.params.id);
  res.json(operatorRows(rows, req.lang));
}

async function getTech(ctx, req, res) {
  const rows = await airplanesRepo.findTech(ctx.getPool(), req.params.id);
  res.json(pickLangMany(rows, req.lang, ['name', 'description'], ['name']));
}

async function getMissions(ctx, req, res) {
  const rows = await airplanesRepo.findMissions(ctx.getPool(), req.params.id);
  res.json(pickLangMany(rows, req.lang, ['name', 'description']));
}

async function getWars(ctx, req, res) {
  const rows = await airplanesRepo.findWars(ctx.getPool(), req.params.id);
  res.json(pickLangMany(rows, req.lang, WAR_FIELDS));
}

async function getRelated(ctx, req, res) {
  const related = await airplanesRepo.findRelated(ctx.getPool(), req.params.id);
  // Nom FR canonique (clé du filtre du hangar) et slug (page du conflit),
  // capturés avant la traduction par pickLangMany.
  const withKeys = (rows, translated, withSlug) => translated.map((r, i) => ({
    ...r,
    name_fr: rows[i].name,
    ...(withSlug ? { slug: slugify(rows[i].name) } : {}),
  }));
  res.json({
    armament: weaponRows(related.armament, req.lang),
    tech: pickLangMany(related.tech, req.lang, ['name', 'description'], ['name']),
    missions: withKeys(related.missions, pickLangMany(related.missions, req.lang, ['name', 'description']), false),
    wars: withKeys(related.wars, pickLangMany(related.wars, req.lang, WAR_FIELDS), true),
    operators: operatorRows(related.operators, req.lang),
  });
}

// Chaîne complète predecessor → … → appareil → … → successor (deux CTE
// récursives bornées, voir repositories/airplanes.js#findLineage).
async function getLineage(ctx, req, res) {
  const rows = await airplanesRepo.findLineage(ctx.getPool(), req.params.id, MAX_LINEAGE_DEPTH);
  if (rows.length === 0) {
    return res.status(404).json({ message: 'Avion non trouvé' });
  }
  res.json({
    chain: pickLangMany(rows, req.lang, ['name'], ['name']),
    truncated: rows.length >= MAX_LINEAGE_DEPTH * 2 + 1,
  });
}

async function getFavorite(ctx, req, res) {
  const isFavorite = await favoritesRepo.exists(ctx.getPool(), req.user.id, req.params.id);
  res.json({ isFavorite });
}

module.exports = {
  getAirplane, getArmament, getTech, getMissions, getWars, getOperators, getRelated, getLineage, getFavorite,
};
