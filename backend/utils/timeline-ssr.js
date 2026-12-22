'use strict';

/**
 * Rendu serveur des chapitres de la frise (/timeline).
 *
 * Sans lui, la page ne contenait que son titre pour un robot qui n'exécute
 * pas de script. Le serveur écrit la piste de la frise, dans la langue de la
 * requête, avec les mêmes classes que le rendu client (js/timeline/render.js) :
 * pour chaque décennie, son panneau de récit (et ses conflits), puis une
 * colonne par année avec ses événements et ses appareils marquants.
 *
 * Le balisage est celui du rendu client, élément pour élément : le navigateur
 * garde cette piste et la complète (bandes de conflits, tiroir de l'année,
 * filtres) au lieu de la reconstruire (PERF-002). Un test compare les deux.
 * Ce que la version interactive montre ailleurs — les autres appareils de
 * l'année, l'auteur d'une citation, l'appareil d'un événement — est écrit
 * dans des <noscript> : lisible sans script, aucun élément de plus avec.
 */
const fs = require('fs');
const path = require('path');
const { escapeHtml } = require('./ssr-head');
const { buildDetailsPath } = require('./url');
const { photoSources } = require('./photo-url');

const LOCALES_DIR = path.join(__dirname, '../../frontend/locales');
const MARKER = '<!-- @tl-chapters -->';
const START_YEAR = 1945;
// Appareils mis en avant par décennie et largeur affichée de leur photo :
// mêmes valeurs que js/timeline/data.js et js/timeline/render.js.
const FEATURED_MAX = 8;
const PLANE_SIZES = '(max-width: 29.99em) 5.5rem, 12rem';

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
  const extra = (author ? `<cite class="tl-event-author">— ${escapeHtml(author)}</cite>` : '') + plane;
  return `<article class="tl-event" data-kind="${escapeHtml(kind)}">` +
    `<p class="tl-event-meta"><span class="tl-event-kind">${escapeHtml(tr(dict, `kind_${kind}`, ''))}</span> ` +
    `<time datetime="${escapeHtml(String(ev.event_date || '').slice(0, 10))}">${escapeHtml(fmtDate(ev.event_date, lang))}</time></p>` +
    `<h3 class="tl-event-title"><button type="button" class="tl-event-open" data-year="${yearOf(ev.event_date)}" aria-haspopup="dialog">${escapeHtml(pick(ev, 'title', lang))}</button></h3>` +
    `<p class="tl-event-text">${escapeHtml(pick(ev, 'body', lang))}</p>` +
    `${extra ? `<noscript>${extra}</noscript>` : ''}</article>`;
}

function pictureHtml(url) {
  const attrs = 'alt="" loading="lazy" width="320" height="180"';
  const photo = photoSources(url);
  if (!photo) return `<img src="${escapeHtml(url)}" ${attrs}>`;
  return `<picture><source type="image/avif" srcset="${escapeHtml(photo.avifMedium)} 800w, ${escapeHtml(photo.avif)} 1600w" sizes="${PLANE_SIZES}">` +
    `<source type="image/webp" srcset="${escapeHtml(photo.webp)}"><img src="${escapeHtml(photo.img)}" ${attrs}></picture>`;
}

function renderPlane(a, dict, lang, withPhoto) {
  const tag = tagFor(a, dict);
  const country = lang === 'en' && a.country_name_en ? a.country_name_en : (a.country_name || '');
  const photo = withPhoto
    ? `<span class="tl-plane-img" data-morph="photo">${a.image_url ? pictureHtml(a.image_url) : ''}</span>`
    : '';
  return `<li><a class="tl-plane${tag ? ' is-proto' : ''}" href="${escapeHtml(buildDetailsPath(a.id, a.name))}" data-morph-id="${Number(a.id)}">${photo}` +
    `<span class="tl-plane-name">${escapeHtml(pick(a, 'name', lang))}</span>` +
    `<span class="tl-plane-meta">${escapeHtml(country)}${tag ? ` · <span class="tl-plane-tag">${escapeHtml(tag)}</span>` : ''}</span>` +
    '</a></li>';
}

/* Appareils marquants d'une décennie : ceux qu'un événement raconte, puis les
 * plus produits. Même règle que js/timeline/data.js (splitAircraft). */
function featuredAircraft(bucket) {
  const aircraft = bucket.aircraft || [];
  const byId = new Map(aircraft.map(a => [a.id, a]));
  const told = (bucket.events || []).map(ev => ev.airplane && byId.get(ev.airplane.id)).filter(Boolean);
  const chosen = new Set(Array.from(new Set(told)).slice(0, FEATURED_MAX));
  const byProduction = aircraft
    .filter(a => !chosen.has(a) && Number.isFinite(a.units_built) && a.units_built > 0)
    .sort((x, y) => y.units_built - x.units_built || x.year - y.year);
  return new Set([...chosen, ...byProduction.slice(0, FEATURED_MAX - chosen.size)]);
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

/* Nom du repère d'une année : « 1955 — 12 appareils — 1 événement ». */
function tickLabel(y, dict) {
  const parts = [String(y.year), plural(dict, 'year_aircraft', y.aircraft.length, 'appareil', 'appareils')];
  if (y.events.length) parts.push(plural(dict, 'year_events', y.events.length, 'événement', 'événements'));
  return parts.join(' — ');
}

function renderYear(y, featured, dict, lang) {
  const empty = y.aircraft.length === 0 && y.events.length === 0;
  const others = y.aircraft.filter(a => !featured.has(a));
  return `<li class="tl-year${empty ? ' is-empty' : ''}" id="y-${y.year}" data-year="${y.year}" data-count="${y.aircraft.length}">` +
    `<div class="tl-year-events">${y.events.map(e => renderEvent(e, dict, lang)).join('')}</div>` +
    `<button type="button" class="tl-tick" data-year="${y.year}" aria-haspopup="dialog" aria-label="${escapeHtml(tickLabel(y, dict))}"${empty ? ' disabled' : ''}>` +
    `<span class="tl-tick-bar" aria-hidden="true"></span><span class="tl-tick-year">${y.year}</span>` +
    `<span class="tl-tick-count" aria-hidden="true">${y.aircraft.length || ''}</span></button>` +
    `<ul class="tl-year-planes">${y.aircraft.filter(a => featured.has(a)).map(a => renderPlane(a, dict, lang, true)).join('')}</ul>` +
    (others.length ? `<noscript><ul class="tl-year-planes tl-year-planes--more">${others.map(a => renderPlane(a, dict, lang, false)).join('')}</ul></noscript>` : '') +
    '</li>';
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
    ? `<a class="tl-hangar-link" href="/hangar?decade=${dec}"><span>${escapeHtml(tr(dict, 'hangar_link', `${n}`, { n, decade: dec }))}</span><i class="fas fa-arrow-right" aria-hidden="true"></i></a>`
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
  const featured = featuredAircraft(bucket);
  return `<section class="tl-chapter tl-chapter--ssr" id="ch-${dec}" data-decade="${dec}" data-lang="${lang}" aria-labelledby="ch-${dec}-title">` +
    renderPanel(bucket, idx, wars, dict, lang) +
    `<ol class="tl-years">${decadeYears(bucket, endYear).map(y => renderYear(y, featured, dict, lang)).join('')}</ol>` +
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

/* Compteurs de l'en-tête : mêmes totaux que js/timeline/data.js (countTotals). */
function injectTotals(html, payload) {
  const sum = field => (payload.decades || []).reduce((n, d) => n + (d[field] || []).length, 0);
  const totals = { events: sum('events'), aircraft: sum('aircraft'), wars: (payload.wars || []).length };
  return Object.entries(totals).reduce((page, [key, n]) =>
    page.replace(`id="tl-stat-${key}">0<`, `id="tl-stat-${key}">${n}<`), html);
}

/** Insère les chapitres au marqueur de timeline.html (sinon, page inchangée).
 *  La piste étant déjà là, l'écran d'attente n'a plus lieu d'être. */
function injectChapters(html, payload, lang) {
  if (!html.includes(MARKER)) return html;
  const chapters = renderChaptersHtml(payload, lang);
  if (!chapters) return html.replace(MARKER, '');
  return injectTotals(html, payload)
    .replace('class="tl-loading"', 'class="tl-loading gone"')
    .replace(MARKER, () => chapters);
}

module.exports = { MARKER, renderChaptersHtml, injectChapters, decadeYears, _tr: tr };
