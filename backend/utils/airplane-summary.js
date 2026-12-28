'use strict';

const { pickLangMany } = require('../i18n');

const TRANSLATED = ['name', 'complete_name', 'little_description', 'country_name', 'type_name'];
// Noms propres : le nom français reste s'il n'a pas de version anglaise.
const PROPER_NOUNS = ['name', 'complete_name', 'country_name'];

/**
 * Lignes résumées d'appareils (hangar, favoris) dans la langue demandée. Les
 * noms français du pays et du type restent sous `country_name_fr` et
 * `type_name_fr` : clés stables des filtres et des adresses.
 */
function localizeSummaries(rows, lang) {
  return pickLangMany(rows, lang, TRANSLATED, PROPER_NOUNS).map((row, i) => ({
    ...row,
    type_name_fr: rows[i].type_name,
    country_name_fr: rows[i].country_name,
  }));
}

module.exports = { localizeSummaries };
