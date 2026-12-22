'use strict';

/**
 * Contenu HTML des pages constructeurs, écrit entièrement par le serveur
 * (routes/manufacturers-ssr.js) : liste par pays, puis histoire, chiffres et
 * frise des modèles de chaque constructeur. Aucun attribut style (CSP) : la
 * hauteur des barres passe par des attributs SVG.
 */
const { escapeHtml } = require('./ssr-head');
const { slugify } = require('./url');
const { yearOf } = require('./calendar-date');
const { translator } = require('./locale-strings');
const {
  suffix, num, prose, localName, sheetHref, countLabel, decadeRange, sparkline, friezeHtml, sourcesHtml, blockHtml,
} = require('./catalogue-page');

const SECTION = 'manufacturers';
const pageHref = (row, lang) => `/constructeurs/${slugify(row.name)}${suffix(lang)}`;
/** « 1929 – aujourd'hui », « 1921 – 1967 ». */
function period(row, lang) {
  if (!row.founded) return '';
  return `${row.founded} – ${row.ended || translator(lang, SECTION)('today')}`;
}

// ── Liste ─────────────────────────────────────────────────────────────────

function groupByCountry(rows) {
  const groups = new Map();
  rows.forEach((row) => groups.set(row.country_name || '', [...(groups.get(row.country_name || '') || []), row]));
  const total = (list) => list.reduce((n, r) => n + r.count, 0);
  return [...groups.values()].sort((a, b) => total(b) - total(a));
}

function cardHtml(row, range, lang) {
  return `<li><a class="mf-card" href="${escapeHtml(pageHref(row, lang))}">
      <span class="mf-card-period">${escapeHtml(period(row, lang))}</span>
      <span class="mf-card-name">${escapeHtml(localName(row, lang))}</span>
      ${sparkline(row.decades, range)}
      <span class="mf-card-count">${escapeHtml(countLabel(row.count, lang))}</span>
    </a></li>`;
}

/** @param {object[]} rows - repositories/manufacturers.js, listWithPages */
function listHtml(rows, lang) {
  const t = translator(lang, SECTION);
  const range = decadeRange(rows.flatMap((r) => Object.keys(r.decades)));
  if (rows.length === 0) return `<p class="mf-note">${escapeHtml(t('empty'))}</p>`;
  const note = t('list_note', { from: range[0], to: range[range.length - 1] });
  return `<p class="mf-note">${escapeHtml(note)}</p>${groupByCountry(rows).map((group) => `
    <section class="mf-country">
      <h2>${escapeHtml(localName(group[0], lang, 'country_name') || t('no_country'))}</h2>
      <ul class="mf-grid">${group.map((row) => cardHtml(row, range, lang)).join('')}</ul>
    </section>`).join('')}`;
}

// ── Un constructeur ───────────────────────────────────────────────────────

/** Appareil qui porte la plus grande valeur d'une colonne, ou null. */
function record(airplanes, column) {
  return airplanes.reduce((best, a) =>
    (Number(a[column]) > (best ? Number(best[column]) : 0) ? a : best), null);
}

function figureHtml(label, value, airplane, lang) {
  return `<div class="mf-figure"><dt>${escapeHtml(label)}</dt><dd><span class="mf-figure-value">${escapeHtml(value)}</span>
      ${airplane ? `<a href="${escapeHtml(sheetHref(airplane, lang))}">${escapeHtml(localName(airplane, lang))}</a>` : ''}</dd></div>`;
}

/** Chiffres : premier et dernier modèle, records du catalogue. */
function figuresHtml(airplanes, lang) {
  const t = translator(lang, SECTION);
  const dated = airplanes.filter((a) => yearOf(a.date_first_fly));
  const records = [
    ['fig_units', 'units_built', (v) => num(v, lang)],
    ['fig_speed', 'max_speed', (v) => `${num(v, lang)} km/h`],
    ['fig_ceiling', 'service_ceiling', (v) => `${num(v, lang)} m`],
  ].map(([key, column, format]) => [key, record(airplanes, column), column, format]).filter(([, a]) => a);
  return [
    dated.length ? figureHtml(t('fig_first'), yearOf(dated[0].date_first_fly), dated[0], lang) : '',
    dated.length > 1 ? figureHtml(t('fig_last'), yearOf(dated[dated.length - 1].date_first_fly), dated[dated.length - 1], lang) : '',
    ...records.map(([key, a, column, format]) => figureHtml(t(key), format(a[column]), a, lang)),
  ].join('');
}

/**
 * @param {object} manufacturer - ligne de listWithPages
 * @param {object} content - findContent
 * @param {object[]} airplanes - findAirplanes
 * @param {'fr'|'en'} lang
 */
function detailHtml(manufacturer, content, airplanes, lang) {
  const t = translator(lang, SECTION);
  const history = prose(content, 'history', lang).split(/\n{2,}/).map((p) => `<p>${p}</p>`).join('');
  const block = (id, key, body) => blockHtml(id, t(key), body);
  return [
    block('history', 'section_history', `<div class="mf-history"><div class="mf-prose">${history}</div>
      <dl class="mf-identity">
        <div><dt>${escapeHtml(t('founded'))}</dt><dd>${escapeHtml(manufacturer.founded || '–')}</dd></div>
        <div><dt>${escapeHtml(t('place'))}</dt><dd>${prose(content, 'place', lang)}</dd></div>
        <div><dt>${escapeHtml(t('fate'))}</dt><dd>${prose(content, 'fate', lang)}</dd></div>
      </dl></div>`),
    block('models', 'section_models', friezeHtml(airplanes, lang)),
    block('figures', 'section_figures', `<dl class="mf-figures">${figuresHtml(airplanes, lang)}</dl>`),
    block('sources', 'section_sources', `<ol class="mf-sources">${sourcesHtml(content.sources)}</ol>`),
    `<p class="mf-back"><a class="btn btn-ghost" href="/constructeurs${suffix(lang)}"><i class="fas fa-arrow-left" aria-hidden="true"></i> ${escapeHtml(t('all'))}</a></p>`,
  ].join('');
}

module.exports = {
  listHtml, detailHtml, friezeHtml, figuresHtml, period, decadeRange, num, localName, pageHref,
};
