/* VH.home.data — données et utilitaires communs de l'accueil.
 *
 * Deux requêtes, lancées ensemble : /api/home (bento, comparateur, mur de
 * photos, frise ; cache serveur 5 min par langue) et /api/stats (chiffres du
 * catalogue, déjà en cache pour le pied de page). La langue part avec
 * auth.fetchWithTimeout (?lang=).
 *
 * Nombres : Intl.NumberFormat dans la langue de la page, avec l'espace
 * insécable U+00A0 comme séparateur de milliers (U+202F, celle de fr-FR,
 * disparaît entre des « 1 » serrés). */
(function () {
  'use strict';

  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};
  root.VH.home = root.VH.home || {};

  const NARROW_NBSP = String.fromCharCode(0x202f);
  const NBSP = String.fromCharCode(0x00a0);

  function lang() {
    const i18n = root.i18n;
    if (i18n && i18n.currentLang) return i18n.currentLang;
    return (root.document && root.document.documentElement.lang) || 'fr';
  }

  /** Nombre formaté ; '' si la valeur manque. */
  function fmt(value, digits) {
    if (value === null || value === undefined || value === '') return '';
    const n = Number(value);
    if (!Number.isFinite(n)) return '';
    try {
      return new Intl.NumberFormat(lang(), { maximumFractionDigits: digits || 0 })
        .format(n).split(NARROW_NBSP).join(NBSP);
    } catch {
      return String(n);
    }
  }

  function t(key, params) {
    const i18n = root.i18n;
    return i18n && typeof i18n.t === 'function' ? i18n.t(key, params) : key;
  }

  /** Élément avec classe et texte (jamais de HTML interpolé). */
  function el(tag, cls, text) {
    const node = root.document.createElement(tag);
    if (cls) node.className = cls;
    if (text !== undefined && text !== null) node.textContent = String(text);
    return node;
  }

  /** « 1950–1953 », « 1967 », « Depuis 2022 ». */
  function years(war) {
    if (!war.end_year) return t('home.lp.since', { year: war.start_year });
    if (war.start_year === war.end_year) return String(war.start_year);
    return war.start_year + '–' + war.end_year;
  }

  function aircraftCount(n) {
    return t(n > 1 ? 'home.lp.aircraft_count' : 'home.lp.aircraft_count_one', { n: fmt(n) });
  }

  /** Les traductions sont-elles chargées ? Sinon i18n.t() rendrait la clé. */
  function whenI18nReady(timeoutMs) {
    const limit = timeoutMs || 3000;
    const start = Date.now();
    return new Promise((resolve) => {
      (function poll() {
        const i18n = root.i18n;
        if (!i18n || i18n.isLoaded || Date.now() - start >= limit) return resolve();
        setTimeout(poll, 30);
      })();
    });
  }

  async function getJson(url) {
    // auth est un global lexical (const de auth.js), pas une propriété de window.
    const client = typeof auth !== 'undefined' ? auth : root.auth;
    const res = await client.fetchWithTimeout(url);
    if (!res.ok) throw new Error(url + ' : ' + res.status);
    return res.json();
  }

  /** @returns {Promise<{ home: object, stats: object }>} */
  async function load() {
    const [home, stats] = await Promise.all([getJson('/api/home'), getJson('/api/stats')]);
    return { home, stats };
  }

  root.VH.home.data = { load, fmt, t, el, years, aircraftCount, whenI18nReady, lang };

  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.home.data;
})();
