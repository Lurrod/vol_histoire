'use strict';

/** Textes d'interface du site (frontend/locales) pour les rendus serveur. */
const fs = require('fs');
const path = require('path');

const LOCALES_DIR = path.join(__dirname, '../../frontend/locales');
const dictionaries = {};

function dictionary(lang) {
  if (!dictionaries[lang]) {
    dictionaries[lang] = JSON.parse(fs.readFileSync(path.join(LOCALES_DIR, `${lang}.json`), 'utf8'));
  }
  return dictionaries[lang];
}

/**
 * Traducteur d'une section du dictionnaire : t('since', { year: 1955 }).
 * @param {'fr'|'en'} lang
 * @param {string} section - première clé (« manufacturers »)
 */
function translator(lang, section) {
  const strings = dictionary(lang === 'en' ? 'en' : 'fr')[section] || {};
  return (key, params = {}) => Object.keys(params)
    .reduce((text, k) => text.split(`{${k}}`).join(String(params[k])), strings[key] || key);
}

module.exports = { translator };
