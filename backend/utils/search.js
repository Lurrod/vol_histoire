'use strict';

// Recherche plein texte du hangar : mise en forme de la saisie.
//
// Le parseur de PostgreSQL découpe « F-16 » en « f » et « -16 », garde « F16 »
// d'un bloc et distingue « Algérie » de « Algerie » : la même désignation
// écrite autrement ne trouvait rien. La fiche et la saisie passent donc par la
// même normalisation avant to_tsvector / to_tsquery : accents repliés, tirets
// et ponctuation remplacés par une espace, chiffres séparés des lettres.
// « F-16 », « F16 » et « f 16 » donnent tous « f 16 ».
//
// Côté base, c'est la fonction SQL search_fold() (db.sql, migration 009), qui
// alimente search_index. foldText() en est la copie exacte : une règle changée
// ici se change là-bas (comparées par __tests__/integration/search.test.js).

const LETTERS = Object.freeze({
  'ı': 'i', 'Ł': 'L', 'ł': 'l', 'Ø': 'O', 'ø': 'o', 'Đ': 'D', 'đ': 'd', 'Ð': 'D', 'ð': 'd',
  'Œ': 'oe', 'œ': 'oe', 'Æ': 'ae', 'æ': 'ae', 'ß': 'ss',
});
const LETTERS_RE = new RegExp(`[${Object.keys(LETTERS).join('')}]`, 'g');
const MARKS = /[\u0300-\u036f]/g;
// Tout l'ASCII non alphanumérique (après passage en minuscules), la
// ponctuation latine et la ponctuation générale (tirets, apostrophes…).
const SEPARATORS = /[\u0001-\u002f\u003a-\u0060\u007b-\u00bf\u00d7\u00f7\u2000-\u206f]+/g;

/**
 * Forme indexée d'un texte : mots en minuscules sans accent, séparés par une
 * espace. « F/A-18 » est ramené à « F-18 », la forme que tapent les visiteurs.
 * @param {string} text
 * @returns {string}
 */
function foldText(text) {
  return text
    .normalize('NFD')
    .replace(MARKS, '')
    .replace(LETTERS_RE, (letter) => LETTERS[letter])
    .toLowerCase()
    .replace(SEPARATORS, ' ')
    .replace(/\bf ?a ?(?=[0-9]{2})/g, 'f ')
    .replace(/([a-z])([0-9])/g, '$1 $2')
    .replace(/([0-9])([a-z])/g, '$1 $2')
    .trim();
}

// « F/A 18 » s'écrit aussi avec une espace : à réunir avant le découpage en mots.
const SPLIT_HORNET = /\bf\/?a[-\s]?(?=\d\d)/gi;
// « f 22 », « mig 21 » : un sigle court et son numéro, à réunir de même (sinon
// « f » et « 22 » se cherchent n'importe où). « or » reste l'opérateur, une
// année (quatre chiffres) reste un nombre, et un mot de liaison reste un mot :
// « chasseur de 5e génération ». « la » et « an » n'en sont pas : La-15, An-2.
const SPLIT_DESIGNATION = /(?<![\p{L}\p{N}])((?!(?:or|de|du|en|le|au|et|un|of|in|on|to|by)\s)[a-z]{1,2}|mig|yak)\s+(?=\d{1,3}(?!\d))/giu;
const UNFINISHED_HORNET = /^f ?a ([0-9])$/;
// Syntaxe websearch explicite : phrase entre guillemets, exclusion (-mot) ou
// alternative (or). Le préfixe pourrait alors réintroduire un terme exclu.
const WEBSEARCH_SYNTAX = /"|(^|\s)-\S|\sor\s/i;
// Lettres et chiffres seulement : aucun symbole n'arrive jusqu'à to_tsquery.
const TOKEN = /[\p{L}\p{N}]+/gu;
// Un terme websearch : exclusion facultative, puis phrase ou mot.
const WEBSEARCH_TERM = /(-?)(?:"([^"]*)"?|([^\s"]+))/g;

/** Un mot reste nu ; « f 16 » devient une phrase, ses morceaux se suivent. */
const quoteIfSplit = (folded) => (folded.includes(' ') ? `"${folded}"` : folded);

function foldWebsearch(raw) {
  return [...raw.matchAll(WEBSEARCH_TERM)].map(([, minus, phrase, word]) => {
    const folded = foldText(phrase ?? word);
    if (!folded) return '';
    // « or » entre guillemets est un mot cherché, pas l'opérateur.
    const term = phrase !== undefined && folded === 'or' ? '"or"' : quoteIfSplit(folded);
    return minus + term;
  }).filter(Boolean).join(' ');
}

/**
 * Requêtes de recherche tirées de la saisie :
 *  - `web` : texte pour websearch_to_tsquery (mots entiers, syntaxe avancée) ;
 *  - `prefix` : texte pour to_tsquery où le dernier mot est un préfixe
 *    (« mira » → « mira:* »), car il est presque toujours incomplet pendant la
 *    frappe. Null si la saisie utilise la syntaxe websearch.
 *
 * `prefix` n'est assemblé qu'à partir de lettres et de chiffres : aucun opérateur de
 * l'utilisateur n'y entre, to_tsquery ne peut ni échouer ni être détournée.
 * @param {string} raw saisie déjà nettoyée (trim, longueur bornée)
 * @returns {{ web: string, prefix: string|null }}
 */
function buildSearch(raw) {
  if (typeof raw !== 'string') return { web: '', prefix: null };
  const text = raw.replace(SPLIT_HORNET, 'F-').replace(SPLIT_DESIGNATION, '$1-');
  if (WEBSEARCH_SYNTAX.test(text)) return { web: foldWebsearch(text), prefix: null };

  const words = text.split(/\s+/).map((w) => (foldText(w).match(TOKEN) || []).join(' ')).filter(Boolean);
  if (!words.length) return { web: '', prefix: null };
  const phrases = words.map((w) => w.split(' ').join(' <-> '));
  const last = `${phrases.pop()}:*`;
  // « F/A-1 » en route vers « F/A-18 », indexé « f 18 » : les deux lectures.
  const [, digit] = UNFINISHED_HORNET.exec(words.at(-1)) || [];
  return {
    web: words.map(quoteIfSplit).join(' '),
    prefix: [...phrases, digit ? `(${last} | f <-> ${digit}:*)` : last].join(' & '),
  };
}

module.exports = { foldText, buildSearch };
