'use strict';

/**
 * Pièces communes aux pages écrites entièrement par le serveur : constructeurs
 * (manufacturers-page.js) et armement (weapons-page.js). Nombres et textes
 * localisés, barres et frise des appareils par décennie, liste des sources.
 * Aucun attribut style (CSP) : la hauteur des barres passe par des attributs SVG.
 * Libellés partagés : section « manufacturers » des fichiers de langue.
 */
const { escapeHtml } = require('./ssr-head');
const { slugify } = require('./url');
const { yearOf } = require('./calendar-date');
const { photoSources } = require('./photo-url');
const { translator } = require('./locale-strings');
const markdown = require('./markdown');

const SECTION = 'manufacturers';
const isEn = (lang) => lang === 'en';
const suffix = (lang) => (isEn(lang) ? '?lang=en' : '');

function num(value, lang) {
  // L'espace fine (U+202F) disparaît entre des « 1 » serrés : U+00A0.
  return new Intl.NumberFormat(isEn(lang) ? 'en' : 'fr', { maximumFractionDigits: 0 })
    .format(Number(value)).replace(/\u202f/g, '\u00a0');
}

/** Texte dans la langue demandée (repli français), typographie comprise. */
function prose(row, field, lang) {
  const text = (isEn(lang) && row[`${field}_en`]) || row[field] || '';
  const french = !isEn(lang) || !row[`${field}_en`];
  return escapeHtml(french ? markdown.typographyFr(text) : text);
}

const localName = (row, lang, field = 'name') => (isEn(lang) && row[`${field}_en`]) || row[field] || '';

const sheetHref = (a, lang) => `/details/${slugify(a.name)}-${a.id}${suffix(lang)}`;

function countLabel(count, lang) {
  return translator(lang, SECTION)(count > 1 ? 'aircraft_many' : 'aircraft_one', { count });
}

// ── Appareils par décennie ────────────────────────────────────────────────

/** Décennies de la première à la dernière, vides comprises. */
function decadeRange(keys) {
  const years = keys.map(Number).filter(Number.isFinite);
  if (years.length === 0) return [];
  const first = Math.min(...years);
  return Array.from({ length: (Math.max(...years) - first) / 10 + 1 }, (_, i) => first + i * 10);
}

/** Barre dessinée dans un cadre de 10 × 40 ; 2 de haut au moins si non vide. */
function barRect(n, max, x) {
  const height = n ? Math.max(2, Math.round((n / max) * 40)) : 0;
  return `<rect x="${x}" y="${40 - height}" width="8" height="${height}"/>`;
}

/** Activité d'un constructeur, sur les mêmes décennies pour toutes les cartes. */
function sparkline(decades, range) {
  const max = Math.max(1, ...Object.values(decades));
  const bars = range.map((d, i) => barRect(decades[d] || 0, max, i * 10 + 1)).join('');
  return `<svg class="mf-spark" viewBox="0 0 ${range.length * 10} 40" preserveAspectRatio="none" aria-hidden="true" focusable="false">${bars}</svg>`;
}

// ── Frise des appareils ───────────────────────────────────────────────────

const flightYear = (a) => yearOf(a.date_first_fly) || yearOf(a.date_operationel) || null;

function photoHtml(imageUrl) {
  const photo = photoSources(imageUrl);
  if (!photo && !imageUrl) return '<span class="mf-model-empty"><i class="fas fa-plane" aria-hidden="true"></i></span>';
  const img = `<img src="${escapeHtml(photo ? photo.thumbWebp : imageUrl)}" alt="" width="320" height="213" loading="lazy" decoding="async">`;
  return photo ? `<picture><source type="image/avif" srcset="${escapeHtml(photo.thumbAvif)}">${img}</picture>` : img;
}

function modelHtml(a, lang) {
  const meta = [flightYear(a), localName(a, lang, 'type_name')].filter(Boolean).join(' · ');
  return `<li><a class="mf-model" href="${escapeHtml(sheetHref(a, lang))}" data-morph-id="${Number(a.id)}">
      <span class="mf-model-photo" data-morph="photo">${photoHtml(a.image_url)}</span>
      <span class="mf-model-name">${escapeHtml(localName(a, lang))}</span>
      <span class="mf-model-meta">${escapeHtml(meta)}</span>
    </a></li>`;
}

const decadeOf = (a) => (flightYear(a) ? Math.floor(flightYear(a) / 10) * 10 : null);

/**
 * Frise : les barres (appareils par décennie) mènent à la décennie choisie
 * dans le ruban de photos, qui défile à l'horizontale.
 */
function friezeHtml(airplanes, lang) {
  const t = translator(lang, SECTION);
  const range = decadeRange(airplanes.map(decadeOf).filter((d) => d !== null).map(String));
  const byDecade = new Map([...range, null].map((d) => [d, airplanes.filter((a) => decadeOf(a) === d)]));
  const max = Math.max(1, ...range.map((d) => byDecade.get(d).length));
  const label = (d) => (d === null ? t('undated') : t('decade', { decade: d }));
  const id = (d) => (d === null ? 'sans-date' : `annees-${d}`);

  const bars = range.map((d) => {
    const n = byDecade.get(d).length;
    const drawing = `<svg viewBox="0 0 10 40" preserveAspectRatio="none" aria-hidden="true" focusable="false">${barRect(n, max, 1)}</svg>`;
    const inner = `<span class="mf-bar-count" aria-hidden="true">${n || ''}</span>${drawing}<span class="mf-bar-decade" aria-hidden="true">${d}</span>`;
    if (!n) return `<li class="mf-bar is-empty" aria-hidden="true">${inner}</li>`;
    return `<li class="mf-bar"><a href="#${id(d)}" aria-label="${escapeHtml(`${label(d)} : ${countLabel(n, lang)}`)}">${inner}</a></li>`;
  }).join('');

  const groups = [...byDecade].filter(([, list]) => list.length).map(([d, list]) => `
      <li class="mf-decade" id="${id(d)}">
        <h3>${escapeHtml(label(d))}</h3>
        <ul class="mf-models">${list.map((a) => modelHtml(a, lang)).join('')}</ul>
      </li>`).join('');

  return `${range.length > 1 ? `<nav class="mf-bars" aria-label="${escapeHtml(t('decades_label'))}"><ul>${bars}</ul></nav>` : ''}
    <div class="mf-strip" role="region" tabindex="0" aria-labelledby="mf-models-heading"><ul class="mf-track">${groups}</ul></div>`;
}

/** Nom lisible de la page citée ; vide pour un nom technique (default.aspx, 1234). */
function sourcePage(pathname) {
  const decode = (text) => { try { return decodeURIComponent(text); } catch { return text; } };
  const wiki = pathname.match(/^\/wiki\/(.+)$/);
  if (wiki) return decode(wiki[1]).replace(/_/g, ' ');
  const last = decode(pathname.split('/').filter(Boolean).pop() || '').replace(/\.\w{3,5}$/, '').replace(/[_-]+/g, ' ');
  return /^(?:default|index|[\d\s]*)$/i.test(last) ? '' : last;
}

function sourcesHtml(text) {
  return String(text || '').split(/\r?\n/).map((s) => s.trim()).filter((s) => /^https?:\/\/\S+$/i.test(s))
    .map((url) => {
      const { hostname, pathname } = new URL(url);
      const page = sourcePage(pathname);
      return `<li><a href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer">${escapeHtml(hostname.replace(/^www\./, ''))}</a>${page ? ` <span>${escapeHtml(page)}</span>` : ''}</li>`;
    }).join('');
}

/** Section titrée de la page. */
function blockHtml(id, title, body) {
  return `<section class="mf-block" aria-labelledby="mf-${id}-heading"><h2 id="mf-${id}-heading">${escapeHtml(title)}</h2>${body}</section>`;
}

/** Remplace le texte d'un élément du gabarit (repéré par son id) et retire sa clé i18n. */
function fill(html, id, content) {
  const re = new RegExp(`<(\\w+)((?: [\\w-]+="[^"]*")*? id="${id}")[^>]*>[\\s\\S]*?</\\1>`);
  return html.replace(re, (_, tag, attrs) => `<${tag}${attrs.replace(/ data-i18n(?:-html)?="[^"]*"/g, '')}>${content}</${tag}>`);
}

module.exports = {
  isEn, suffix, num, prose, localName, sheetHref, countLabel, decadeRange, sparkline, friezeHtml, sourcesHtml, blockHtml, fill,
};
