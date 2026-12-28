/**
 * Libellés écrits par le JavaScript sur une page anglaise : vrais modules, vrai
 * i18n.js, vrai dictionnaire. Chaque bloc est vérifié dans les deux ordres :
 * langue chargée avant le rendu, puis après (connexion lente), où seul un
 * attribut data-i18n permet à applyToDOM de reprendre le texte.
 */
const EN = require('../locales/en.json');

const flush = async () => { for (let i = 0; i < 10; i++) await Promise.resolve(); };
const $ = (sel) => document.querySelector(sel);
const text = (sel) => $(sel).textContent.trim();
const aria = (sel) => $(sel).getAttribute('aria-label');

let deliver;

beforeEach(() => {
  jest.resetModules();
  localStorage.clear();
  window.history.replaceState(null, '', '/hangar?lang=en');
  window.matchMedia = jest.fn(() => ({ matches: false }));
  global.fetch = jest.fn(() => new Promise((resolve) => {
    deliver = () => resolve({ ok: true, json: () => Promise.resolve(EN) });
  }));
  document.body.innerHTML = `
    <div class="toolbar-right"><select id="sort-select"></select></div>
    <div id="active-filters" class="hidden"></div>
    <div id="airplanes-container"></div>
    <div id="favorites-container"></div>`;
  window.VH = { shared: {} };
  global.i18n = require('../js/i18n');
});

afterEach(() => {
  delete global.fetch;
  delete global.i18n;
  delete window.i18n;
  localStorage.clear();
  window.history.replaceState(null, '', '/');
});

/** Rend le bloc avec la langue chargée avant, ou seulement après. */
const inBothOrders = (name, render, check) => test.each(['avant', 'après'])(`${name} — langue chargée %s`, async (order) => {
  if (order === 'avant') { deliver(); await flush(); }
  render();
  if (order === 'après') { deliver(); await flush(); }
  check();
});

const FILTERS = { country: null, generation: 4, type: null, war: null, mission: null, decade: null, search: '' };
const hangarState = () => ({
  filters: { ...FILTERS }, aircraft: [], countries: [], generations: [1, 4], types: [], wars: [], missions: [], view: 'grid',
});

inBothOrders('feuille de filtres du téléphone', () => {
  require('../js/hangar/mobile-sheet');
  window.VH.hangar.mobileSheet.init(hangarState());
}, () => {
  expect(text('.filter-sheet-header h3')).toBe('Filters');
  expect(aria('.filter-sheet-close')).toBe('Close');
  expect(aria('.filter-sheet-tabs')).toBe('Filter category');
  expect([...document.querySelectorAll('.fs-tab')].map((t) => t.textContent)).toEqual(['Country', 'Generation', 'Type', 'Conflict', 'Mission']);
  expect(text('#fs-apply')).toBe('Apply');
});

inBothOrders('bascule grille / liste', () => {
  require('../js/hangar/view-toggle');
  window.VH.hangar.viewToggle.init(hangarState());
}, () => {
  expect([aria('#view-toggle'), aria('#view-grid'), aria('#view-list')]).toEqual(['View', 'Grid view', 'List view']);
});

inBothOrders('hangar sans résultat', () => {
  require('../js/hangar/render');
  window.VH.hangar.render.renderAircraft(hangarState());
}, () => {
  expect(text('.empty-state h3')).toBe('No aircraft found');
  expect(text('.empty-state p')).toBe('Try changing your filters or your search');
});

inBothOrders('filtres actifs du hangar', () => {
  require('../js/hangar/filters');
  window.VH.hangar.filters.updateActiveFilters(hangarState());
}, () => {
  expect(text('.active-filters-label')).toBe('Active filters:');
  expect(text('.active-filter span')).toBe('4th generation');
  expect(text('.clear-all-filters')).toBe('Clear all');
});

inBothOrders('favoris : aucun résultat, filtres actifs', () => {
  require('../js/favorites/filters');
  require('../js/favorites/render');
  require('../js/favorites/toolbar');
  const state = { favorites: [{ id: 1 }], filtered: [], filters: { ...FILTERS } };
  window.VH.favorites.render.renderFavorites(state);
  window.VH.favorites.toolbar.updateActiveFilters(state);
}, () => {
  expect(text('.empty-state h3')).toBe('No results');
  expect(text('.empty-state p')).toBe('No favorite matches your search');
  expect(text('.active-filters-label')).toBe('Filters:');
  expect(text('.active-filter span')).toBe('4th generation');
  expect(text('.clear-all-filters')).toBe('Clear all');
});

inBothOrders('champ du code à 6 chiffres', () => {
  const { create } = require('../js/shared/otp-input');
  const label = global.i18n.t('login.code_label');
  create($('#favorites-container'), { label: label === 'login.code_label' ? 'Code à 6 chiffres' : label, labelKey: 'login.code_label' });
}, () => {
  expect(aria('.otp-input')).toBe('6-digit code');
});
