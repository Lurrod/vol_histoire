/**
 * Clés de traduction des pages : chaque data-i18n* du HTML existe dans les deux
 * dictionnaires. Une clé absente ne lève aucune erreur : le texte reste en
 * français sur la page anglaise (« Partager », sur la fiche).
 */
const fs = require('fs');
const path = require('path');

const ROOT = path.join(__dirname, '..');
const LOCALES = ['fr', 'en'].map((lang) => [lang, require(`../locales/${lang}.json`)]);
const htmlFiles = ['.', 'partials'].flatMap((dir) => fs.readdirSync(path.join(ROOT, dir))
  .filter((f) => f.endsWith('.html')).map((f) => path.join(dir, f)));

const lookup = (dict, key) => key.split('.').reduce((o, k) => (o == null ? undefined : o[k]), dict);
const keysOf = (html) => [...html.matchAll(/\sdata-i18n(?:-html|-aria|-title|-placeholder|-alt)?="([^"]+)"/g)].map((m) => m[1]);

test.each(LOCALES)('%s : toutes les clés des pages existent', (lang, dict) => {
  const missing = htmlFiles.flatMap((file) => keysOf(fs.readFileSync(path.join(ROOT, file), 'utf8'))
    .filter((key) => typeof lookup(dict, key) !== 'string').map((key) => `${file} : ${key}`));
  expect(missing).toEqual([]);
});

/* Étiquettes lues ou affichées telles quelles : noms propres, exemples, et
 * textes remplacés par le script (menu de langue, photo de la fiche). */
const NEUTRAL = new Set([
  'Menu', 'Vol d\'Histoire', 'X / Twitter', 'LinkedIn', 'Reddit', 'Rafale, Tu-95, C-130…',
  'Changer de langue', 'Chargement de l\'appareil…',
]);
const ATTRS = { 'aria-label': 'data-i18n-aria', title: 'data-i18n-title', placeholder: 'data-i18n-placeholder', alt: 'data-i18n-alt' };

test('toute étiquette des pages (aria-label, title, placeholder, alt) porte sa clé', () => {
  const untranslated = htmlFiles.flatMap((file) => {
    const doc = new window.DOMParser().parseFromString(fs.readFileSync(path.join(ROOT, file), 'utf8'), 'text/html');
    return Object.entries(ATTRS).flatMap(([attr, keyAttr]) => [...doc.body.querySelectorAll(`[${attr}]`)]
      .filter((el) => /\p{L}{3}/u.test(el.getAttribute(attr)) && !NEUTRAL.has(el.getAttribute(attr)))
      .filter((el) => !el.hasAttribute(keyAttr) && !el.closest('[data-i18n-html]'))
      .map((el) => `${file} : ${attr}="${el.getAttribute(attr)}"`));
  });
  expect(untranslated).toEqual([]);
});

describe('fiche : barre de partage et bouton favori', () => {
  const page = new window.DOMParser().parseFromString(fs.readFileSync(path.join(ROOT, 'details.html'), 'utf8'), 'text/html');

  test('chaque étiquette en français porte sa clé', () => {
    const targets = [...page.querySelectorAll('.share-bar, .share-btn, #favorite-btn, .modal-close')];
    expect(targets.length).toBeGreaterThan(6);
    expect(targets.filter((el) => !el.hasAttribute('data-i18n-aria')).map((el) => el.outerHTML.slice(0, 90))).toEqual([]);
  });

  test('le texte français du HTML est celui du dictionnaire', () => {
    const fr = LOCALES[0][1];
    page.querySelectorAll('.share-bar, .share-btn, #favorite-btn').forEach((el) => {
      expect(el.getAttribute('aria-label')).toBe(lookup(fr, el.getAttribute('data-i18n-aria') || ''));
      if (el.hasAttribute('data-i18n-title')) expect(el.title).toBe(lookup(fr, el.getAttribute('data-i18n-title')));
    });
  });
});
