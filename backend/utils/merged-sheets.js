'use strict';

/**
 * Fiches nationales réunies à la fiche générale (migration 011) : le même
 * avion vu d'un seul pays n'a plus de page à lui. Leurs adresses, indexées et
 * partagées, mènent à la fiche générale. Les quatre fiches seulement
 * renommées (« Alpha Jet Allemand » → « Alpha Jet ») gardent leur id, et la
 * redirection vers le slug canonique leur suffit ; elles sont listées pour le
 * cas où la fiche générale aurait été créée à part avant la migration.
 *
 * Clé : ancien nom ; valeur : nom de la fiche qui la remplace.
 */
const { slugify } = require('./url');

const MERGED_SHEETS = Object.freeze({
  'Alpha Jet Allemand': 'Alpha Jet',
  'Eurofighter Typhoon Anglais': 'Eurofighter Typhoon',
  'F-35B Lightning II Anglais': 'F-35B Lightning II',
  'F-104S Starfighter Italien': 'F-104S Starfighter',
  'AMX A-1 Brésilien': 'AMX International AMX',
  'Eurofighter Typhoon Allemand': 'Eurofighter Typhoon',
  'Eurofighter Typhoon Italien': 'Eurofighter Typhoon',
  'F-104 Starfighter Allemand': 'F-104 Starfighter',
  'F-35 Lightning II Italien': 'F-35 Lightning II',
  'F-4 Phantom II Allemand': 'F-4 Phantom II',
  'MiG-21 Allemand': 'MiG-21',
  'MiG-23 Allemand': 'MiG-23',
  'MiG-29 Allemand': 'MiG-29',
  'Panavia Tornado Allemand': 'Panavia Tornado',
  'Panavia Tornado Italien': 'Panavia Tornado',
});

const TARGET_BY_SLUG = new Map(
  Object.entries(MERGED_SHEETS).map(([oldName, target]) => [slugify(oldName), target]),
);

/**
 * Nom de la fiche générale qui remplace une ancienne fiche nationale.
 * @param {string|null} slug - « mig-29-allemand-245 »
 * @returns {string|null}
 */
function mergedSheetTarget(slug) {
  // Fin « -<id> » retirée sans regex quantifiée (même raison qu'idFromSlug).
  const text = String(slug || '');
  const cut = text.lastIndexOf('-');
  return cut > 0 ? TARGET_BY_SLUG.get(text.slice(0, cut)) || null : null;
}

module.exports = { MERGED_SHEETS, mergedSheetTarget };
