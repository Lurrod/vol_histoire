'use strict';

/**
 * Contenu HTML des pages armement, écrit entièrement par le serveur
 * (routes/weapons-ssr.js) : liste par famille d'armes, puis récit, chiffres et
 * frise des appareils porteurs de chaque arme.
 */
const { escapeHtml } = require('./ssr-head');
const { slugify } = require('./url');
const { translator } = require('./locale-strings');
const { weaponPhotoSources } = require('./photo-url');
const CATEGORIES = require('./weapon-categories');
// Règles de licence du navigateur, réemployées telles quelles (module sans DOM au chargement).
const { licenceUrl, isPublicDomain, requiresAttribution } = require('../../frontend/js/shared/photo-credit');
const {
  isEn, suffix, num, prose, localName, countLabel, decadeRange, sparkline, friezeHtml, sourcesHtml, blockHtml,
} = require('./catalogue-page');

const SECTION = 'weapons';

const pageHref = (row, lang) => `/armement/${slugify(row.name)}${suffix(lang)}`;
const categoryKey = (row) => `cat_${CATEGORIES.includes(row.category) ? row.category.replace('-', '_') : 'autre'}`;

/** Nombre avec deux décimales au plus (« 0,45 », « 18 »). */
function decimal(value, lang) {
  return new Intl.NumberFormat(isEn(lang) ? 'en' : 'fr', { maximumFractionDigits: 2 })
    .format(Number(value)).replace(/\u202f/g, '\u00a0');
}

// ── Photo ─────────────────────────────────────────────────────────────────

/** Vignette d'une carte ; cadre neutre pour une arme sans photo. */
function cardPhotoHtml(row) {
  const photo = weaponPhotoSources(row.image_url);
  if (!photo) return '<span class="mf-card-photo is-empty"><i class="fas fa-crosshairs" aria-hidden="true"></i></span>';
  return `<span class="mf-card-photo"><picture><source type="image/avif" srcset="${escapeHtml(photo.cardAvif)}"><img src="${escapeHtml(photo.cardWebp)}" alt="" width="320" height="213" loading="lazy" decoding="async"></picture></span>`;
}

/** « Photo : auteur — licence — image modifiée — Wikimedia Commons » */
function creditHtml(content, lang) {
  const t = translator(lang, 'details');
  const licence = content.image_licence;
  const label = licence && escapeHtml(isPublicDomain(licence) ? t('licence_public_domain') : licence);
  const url = licenceUrl(licence);
  const source = /^https:\/\//.test(content.image_source || '')
    && `<a href="${escapeHtml(content.image_source)}" target="_blank" rel="noopener noreferrer">Wikimedia Commons</a>`;
  return [
    escapeHtml(content.image_credit || ''),
    url ? `<a href="${escapeHtml(url)}" rel="license noopener">${label}</a>` : label,
    requiresAttribution(licence) && escapeHtml(translator(lang, SECTION)('photo_modified')),
    source,
  ].filter(Boolean).join(' — ');
}

/** Grande photo de la page (élément le plus grand : chargée sans attendre), ou ''. */
function photoHtml(weapon, content, lang) {
  const photo = weaponPhotoSources(weapon.image_url);
  if (!photo) return '';
  return `<figure class="mf-photo">
      <picture><source type="image/avif" srcset="${escapeHtml(photo.cardAvif)} 640w, ${escapeHtml(photo.avif)} 1280w" sizes="(max-width: 60em) 92vw, 50rem"><img src="${escapeHtml(photo.img)}" alt="${escapeHtml(localName(weapon, lang))}" width="${Number(content.image_width) || 1280}" height="${Number(content.image_height) || 853}" fetchpriority="high"></picture>
      <figcaption>${escapeHtml(translator(lang, 'details')('photo'))}${isEn(lang) ? ':' : '\u00a0:'} ${creditHtml(content, lang)}</figcaption>
    </figure>`;
}

// ── Liste ─────────────────────────────────────────────────────────────────

function cardHtml(row, range, lang) {
  const meta = [localName(row, lang, 'country_name'), row.service_year].filter(Boolean).join(' · ');
  return `<li><a class="mf-card has-photo" href="${escapeHtml(pageHref(row, lang))}">
      ${cardPhotoHtml(row)}
      <span class="mf-card-period">${escapeHtml(meta)}</span>
      <span class="mf-card-name">${escapeHtml(localName(row, lang))}</span>
      ${sparkline(row.decades, range)}
      <span class="mf-card-count">${escapeHtml(countLabel(row.count, lang))}</span>
    </a></li>`;
}

/** @param {object[]} rows - repositories/weapons.js, listWithPages */
function listHtml(rows, lang) {
  const t = translator(lang, SECTION);
  if (rows.length === 0) return `<p class="mf-note">${escapeHtml(t('empty'))}</p>`;
  const range = decadeRange(rows.flatMap((r) => Object.keys(r.decades)));
  const groups = [...new Set(CATEGORIES.map((c) => categoryKey({ category: c })))]
    .map((key) => [key, rows.filter((r) => categoryKey(r) === key)]).filter(([, list]) => list.length);
  const links = groups.map(([key, list]) =>
    `<li><a href="#${key}">${escapeHtml(t(key))} <span>${list.length}</span></a></li>`).join('');
  const note = t('list_note', { from: range[0], to: range[range.length - 1] });
  return `<p class="mf-note">${escapeHtml(note)}</p>
    <nav class="mf-families" aria-label="${escapeHtml(t('families_label'))}"><ul>${links}</ul></nav>${groups.map(([key, list]) => `
    <section class="mf-country" id="${key}">
      <h2>${escapeHtml(t(key))}</h2>
      <ul class="mf-grid">${list.map((row) => cardHtml(row, range, lang)).join('')}</ul>
    </section>`).join('')}`;
}

// ── Une arme ──────────────────────────────────────────────────────────────

/** Chiffres connus : [libellé, valeur]. */
function figures(weapon, lang) {
  const t = translator(lang, SECTION);
  return [
    ['service', weapon.service_year],
    ['origin', localName(weapon, lang, 'country_name')],
    ['maker', weapon.maker],
    ['caliber', weapon.caliber_mm && `${decimal(weapon.caliber_mm, lang)} mm`],
    ['fire_rate', weapon.fire_rate && t('per_minute', { n: num(weapon.fire_rate, lang) })],
    ['mass', weapon.mass_kg && `${decimal(weapon.mass_kg, lang)} kg`],
    ['range', weapon.range_km && `${decimal(weapon.range_km, lang)} km`],
  ].filter(([, value]) => value).map(([key, value]) => [t(key), value]);
}

/**
 * @param {object} weapon - ligne de listWithPages
 * @param {object} content - findContent
 * @param {object[]} airplanes - findAirplanes
 * @param {'fr'|'en'} lang
 */
function detailHtml(weapon, content, airplanes, lang) {
  const t = translator(lang, SECTION);
  const history = prose(content, 'history', lang).split(/\n{2,}/).map((p) => `<p>${p}</p>`).join('');
  const rows = figures(weapon, lang)
    .map(([label, value]) => `<div><dt>${escapeHtml(label)}</dt><dd>${escapeHtml(value)}</dd></div>`).join('');
  const photo = photoHtml(weapon, content, lang);
  const prosed = `<div class="mf-prose">${history}</div>`;
  const facts = `<dl class="mf-identity">${rows}</dl>`;
  return [
    blockHtml('history', t('section_history'), photo
      ? `<div class="mf-history has-photo">${photo}${facts}${prosed}</div>`
      : `<div class="mf-history">${prosed}${facts}</div>`),
    blockHtml('models', t('section_models'), friezeHtml(airplanes, lang)),
    blockHtml('sources', t('section_sources'), `<ol class="mf-sources">${sourcesHtml(content.sources)}</ol>`),
    `<p class="mf-back"><a class="btn btn-ghost" href="/armement${suffix(lang)}"><i class="fas fa-arrow-left" aria-hidden="true"></i> ${escapeHtml(t('all'))}</a></p>`,
  ].join('');
}

module.exports = { listHtml, detailHtml, figures, categoryKey, pageHref, num, localName };
