'use strict';

const { localizeSummaries } = require('../../utils/airplane-summary');
const airplanesRepo = require('../../repositories/airplanes');
const { cleanSearch, isValidDecade, parsePage } = require('../../middleware/input-guards');

// -----------------------------------------------------------------------------
// Avions
// -----------------------------------------------------------------------------
/** Filtres de la requête, sous forme de chaînes ('' = absent). */
function readFilters(query) {
  const text = (value) => (value || '').toString();
  return {
    sort: query.sort || 'default',
    country: query.country || '',
    generation: query.generation || '',
    type: query.type || '',
    // Conflit et mission : nom FR canonique, comme `country` et `type`.
    war: text(query.war),
    mission: text(query.mission),
    // Décennie de la frise (1940 → 2020), même règle que GET /api/timeline.
    decade: text(query.decade),
    // Full-text search : caractères de contrôle neutralisés, trimé, max 100
    // chars (websearch_to_tsquery ignore les autres caractères bizarres). Un
    // paramètre répété (tableau) compte comme absent. SEC-003.
    search: cleanSearch(query.search),
  };
}

/**
 * Nom du premier filtre invalide, ou null : format d'abord (sans base), puis
 * comparaison stricte aux valeurs connues, chargées une fois en mémoire.
 */
async function invalidFilter(ctx, { decade, generation, type, war, mission }) {
  if (decade && !isValidDecade(decade)) return 'decade';
  // Rejette texte, 0, négatif
  if (generation && !/^[1-9]\d*$/.test(generation)) return 'generation';
  if (!generation && !type && !war && !mission) return null;

  const valid = await ctx.getValidReferentials();
  const checks = [
    ['generation', generation && Number(generation), valid.generations],
    ['type', type, valid.typeNames],
    ['war', war, valid.warNames],
    ['mission', mission, valid.missionNames],
  ];
  const wrong = checks.find(([, value, known]) => value && !known.has(value));
  return wrong ? wrong[0] : null;
}

/** GET /api/airplanes — liste filtrée, triée et paginée. */
async function listAirplanes(ctx, req, res) {
  const filters = readFilters(req.query);
  const invalid = await invalidFilter(ctx, filters);
  if (invalid) return res.status(400).json({ message: `Paramètre ${invalid} invalide` });

  // Pagination
  const page = parsePage(req.query.page);
  if (page === null) {
    return res.status(400).json({ message: 'Paramètre page invalide' });
  }
  const limit = Math.min(100, Math.max(1, parseInt(req.query.limit, 10) || 100));
  const offset = (page - 1) * limit;

  const { total, rows } = await airplanesRepo.findPage(ctx.getPool(), { ...filters, limit, offset });
  res.json({ data: localizeSummaries(rows, req.lang), total, page, limit });
}

module.exports = { listAirplanes };
