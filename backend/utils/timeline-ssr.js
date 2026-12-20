'use strict';

/**
 * Rendu serveur des chapitres de la frise (/timeline).
 *
 * Sans lui, la page ne contenait que son titre pour un robot qui n'exécute
 * pas de script. Le serveur écrit la piste de la frise, dans la langue de la
 * requête, avec les mêmes classes que le rendu client (js/timeline/render.js) :
 * pour chaque décennie, son panneau de récit (et ses conflits), puis une
 * colonne par année avec ses événements et tous ses appareils (liens vers les
 * fiches). Le navigateur la remplace par la version interactive (photos des
 * appareils marquants, bandes de conflits, tiroir de l'année, filtres).
 */
const fs = require('fs');
const path = require('path');
const { escapeHtml } = require('./ssr-head');
const { buildDetailsPath } = require('./url');

const LOCALES_DIR = path.join(__dirname, '../../frontend/locales');
const MARKER = '<!-- @tl-chapters -->';
const START_YEAR = 1945;

const dictionaries = new Map();

function dictionary(lang) {
  const key = lang === 'en' ? 'en' : 'fr';
  if (!dictionaries.has(key)) {
    let dict = {};
    try { dict = JSON.parse(fs.readFileSync(path.join(LOCALES_DIR, `${key}.json`), 'utf8')); } catch { /* vide */ }
    dictionaries.set(key, dict.timeline || {});
  }
  return dictionaries.get(key);
}

/** Traduction `timeline.<key>`, paramètres {x} remplacés, repli sinon. */
function tr(dict, key, fallback, params = {}) {
  const raw = typeof dict[key] === 'string' ? dict[key] : fallback;
  return Object.entries(params).reduce((s, [k, v]) => s.split(`{${k}}`).join(String(v)), raw);
}

function pick(obj, field, lang) {
  return (lang === 'en' && obj[`${field}_en`]) || obj[`${field}_fr`] || obj[field] || '';
}

function yearOf(value) {
  const y = parseInt(String(value || '').slice(0, 4), 10);
  return Number.isFinite(y) ? y : '';
}

function tagFor(a, dict) {
  if (a.year_source !== 'first_flight') return '';
  if (a.status === 'Annulé') return tr(dict, 'tag_cancelled', 'Annulé');
  if (a.status === 'En développement') return tr(dict, 'tag_in_development', 'En développement');
  return tr(dict, 'tag_first_flight', '1er vol');
}

// « 25 juin 1950 » / « June 25, 1950 », lu en UTC (date de calendrier).
// Même règle que js/timeline/util.js (fmtDate) côté navigateur.
function fmtDate(value, lang) {
  const [y, m, d] = String(value || '').slice(0, 10).split('-').map(Number);
  if (!y || !m || !d) return '';
  return new Date(Date.UTC(y, m - 1, d)).toLocaleDateString(lang === 'en' ? 'en-US' : 'fr-FR',
    { day: 'numeric', month: 'long', year: 'numeric', timeZone: 'UTC' });
}

function plural(dict, base, n, one, other) {
  return tr(dict, `${base}_${n === 1 ? 'one' : 'other'}`, `${n} ${n === 1 ? one : other}`, { n });
}

function warYears(w) {
  if (!Number.isFinite(w.end_year)) return `${w.start_year}–`;
  return w.end_year === w.start_year ? String(w.start_year) : `${w.start_year}–${w.end_year}`;
}

function renderEvent(ev, dict, lang) {
  const kind = ev.kind || 'milestone';
  const author = pick(ev, 'quote_author', lang);
  const plane = ev.airplane
    ? `<a class="tl-event-plane" href="${escapeHtml(buildDetailsPath(ev.airplane.id, ev.airplane.name))}">${escapeHtml(pick(ev.airplane, 'name', lang))}</a>`
    : '';
  return `<article class="tl-event" data-kind="${escapeHtml(kind)}">` +
    `<p class="tl-event-meta"><span class="tl-event-kind">${escapeHtml(tr(dict, `kind_${kind}`, ''))}</span> ` +
    `<time datetime="${escapeHtml(String(ev.event_date || '').slice(0, 10))}">${escapeHtml(fmtDate(ev.event_date, lang))}</time></p>` +
    `<h3 class="tl-event-title">${escapeHtml(pick(ev, 'title', lang))}</h3>` +
    `<p class="tl-event-text">${escapeHtml(pick(ev, 'body', lang))}</p>` +
    (author ? `<cite class="tl-event-author">— ${escapeHtml(author)}</cite>` : '') +
    `${plane}</article>`;
}

function renderPlane(a, dict, lang) {
  const tag = tagFor(a, dict);
  const country = lang === 'en' && a.country_name_en ? a.country_name_en : (a.country_name || '');
  return `<li><a class="tl-plane${tag ? ' is-proto' : ''}" href="${escapeHtml(buildDetailsPath(a.id, a.name))}">` +
    `<span class="tl-plane-name">${escapeHtml(pick(a, 'name', lang))}</span>` +
    `<span class="tl-plane-meta">${escapeHtml(country)}${tag ? ` · <span class="tl-plane-tag">${escapeHtml(tag)}</span>` : ''}</span>` +
    '</a></li>';
}

/* Années d'une décennie : toutes celles de max(décennie, 1945) à
 * min(décennie + 9, endYear), plus les années antérieures qui portent un
 * appareil ou un événement. Même règle que js/timeline/data.js (decadeYears). */
function decadeYears(bucket, endYear) {
  const events = bucket.events || [];
  const aircraft = bucket.aircraft || [];
  const years = new Set();
  for (let y = Math.max(bucket.decade, START_YEAR); y <= Math.min(bucket.decade + 9, endYear); y++) years.add(y);
  aircraft.forEach(a => { if (Number.isFinite(a.year)) years.add(a.year); });
  events.forEach(ev => { const y = yearOf(ev.event_date); if (y !== '') years.add(y); });
  return Array.from(years).sort((x, y) => x - y).map(year => ({
    year,
    events: events.filter(ev => yearOf(ev.event_date) === year),
    aircraft: aircraft.filter(a => a.year === year),
  }));
}

function renderYear(y, dict, lang) {
  const empty = y.aircraft.length === 0 && y.events.length === 0;
  return `<li class="tl-year${empty ? ' is-empty' : ''}" id="y-${y.year}" data-year="${y.year}" data-count="${y.aircraft.length}">` +
    `<div class="tl-year-events">${y.events.map(e => renderEvent(e, dict, lang)).join('')}</div>` +
    `<span class="tl-tick"><span class="tl-tick-year">${y.year}</span>` +
    `<span class="tl-tick-count">${escapeHtml(y.aircraft.length ? plural(dict, 'year_aircraft', y.aircraft.length, 'appareil', 'appareils') : '')}</span></span>` +
    `<ul class="tl-year-planes">${y.aircraft.map(a => renderPlane(a, dict, lang)).join('')}</ul></li>`;
}

function renderPanel(bucket, idx, wars, dict, lang) {
  const dec = bucket.decade;
  // Première année affichée : 1945 pour la décennie « 1940 » (début de la frise).
  const first = Math.max(dec, START_YEAR);
  const n = (bucket.aircraft || []).length;
  const decadeWars = wars
    .filter(w => w.era_decade === dec)
    .sort((x, y) => x.start_year - y.start_year);
  const warList = decadeWars.length
    ? `<div class="tl-panel-wars"><h3 class="tl-panel-sub">${escapeHtml(tr(dict, 'chapter_conflicts_label', ''))}</h3><ul>` +
      decadeWars.map(w => `<li><a href="/conflits/${encodeURIComponent(w.slug)}"><span>${escapeHtml(pick(w, 'name', lang))}</span> ` +
        `<span class="tl-panel-wars-years">${escapeHtml(warYears(w))}</span></a></li>`).join('') + '</ul></div>'
    : '';
  const hangar = n
    ? `<a class="tl-hangar-link" href="/hangar?decade=${dec}"><span>${escapeHtml(tr(dict, 'hangar_link', `${n}`, { n, decade: dec }))}</span></a>`
    : '';
  return '<header class="tl-panel">' +
    `<p class="tl-panel-meta"><span>${escapeHtml(tr(dict, 'chapter_label', 'Chapitre'))} · ${String(idx + 1).padStart(2, '0')}</span>` +
    `<span>${first}–${dec + 9}</span></p>` +
    `<p class="tl-panel-decade" aria-hidden="true">${first}</p>` +
    `<p class="tl-panel-label">${escapeHtml(tr(dict, `era_${dec}_label2`, ''))}</p>` +
    `<h2 class="tl-panel-title" id="ch-${dec}-title">${escapeHtml(tr(dict, `era_${dec}_title2`, String(dec)))}</h2>` +
    `<p class="tl-panel-text">${escapeHtml(tr(dict, `era_${dec}_narrative`, ''))}</p>` +
    `<p class="tl-panel-counts">${escapeHtml(plural(dict, 'year_events', (bucket.events || []).length, 'événement', 'événements'))} · ` +
    `${escapeHtml(plural(dict, 'year_aircraft', n, 'appareil', 'appareils'))}</p>` +
    warList + hangar + '</header>';
}

function renderChapter(bucket, idx, wars, dict, lang, endYear) {
  const dec = bucket.decade;
  return `<section class="tl-chapter tl-chapter--ssr" id="ch-${dec}" data-decade="${dec}" aria-labelledby="ch-${dec}-title">` +
    renderPanel(bucket, idx, wars, dict, lang) +
    `<ol class="tl-years">${decadeYears(bucket, endYear).map(y => renderYear(y, dict, lang)).join('')}</ol>` +
    '</section>';
}

/**
 * HTML des chapitres (décennies non vides) d'une charge utile de la frise.
 * @param {{ decades: object[], wars?: object[] }} payload
 * @param {'fr'|'en'} lang
 */
function renderChaptersHtml(payload, lang, endYear = new Date().getUTCFullYear()) {
  const dict = dictionary(lang);
  const wars = payload.wars || [];
  return (payload.decades || [])
    .filter(d => (d.events && d.events.length) || (d.aircraft && d.aircraft.length))
    .map((d, i) => renderChapter(d, i, wars, dict, lang, endYear))
    .join('');
}

/** Insère les chapitres au marqueur de timeline.html (sinon, page inchangée). */
function injectChapters(html, payload, lang) {
  if (!html.includes(MARKER)) return html;
  const chapters = renderChaptersHtml(payload, lang);
  return html.replace(MARKER, () => chapters);
}

module.exports = { MARKER, renderChaptersHtml, injectChapters, decadeYears, _tr: tr };
