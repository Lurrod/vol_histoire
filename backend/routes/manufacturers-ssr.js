'use strict';

/**
 * GET /constructeurs et /constructeurs/<slug> : pages rendues entièrement par
 * le serveur (balises de tête, bandeau, contenu), dans la langue de la
 * requête. Le script de la page (frontend/js/manufacturers.js) ne fait que
 * l'échanger contre l'autre langue si le visiteur en a choisi une autre.
 * Un slug inconnu tombe dans le 404 standard (next()).
 */
const path = require('path');
const express = require('express');
const asyncHandler = require('../middleware/asyncHandler');
const { renderTemplate } = require('../middleware/serveHtml');
const { currentAssetVersion } = require('../utils/asset-cache');
const { slugify } = require('../utils/url');
const {
  SITE_URL, DEFAULT_OG_IMAGE, escapeHtml, truncate, toAbsoluteUrl, jsonLdScript, breadcrumbLd, langUrl,
  applyHeadMeta, replaceJsonLd, sendSsrHtml,
} = require('../utils/ssr-head');
const manufacturersRepo = require('../repositories/manufacturers');
const page = require('../utils/manufacturers-page');
const { fill } = require('../utils/catalogue-page');
const { translator } = require('../utils/locale-strings');

const FRONTEND_DIR = path.join(__dirname, '../../frontend');
const LIST_URL = `${SITE_URL}/constructeurs`;
const MAX_DESC = 160;

const pageLang = (req) => (req.lang === 'en' ? 'en' : 'fr');

function crumbs(lang, last) {
  const t = translator(lang, 'manufacturers');
  const items = [
    { name: translator(lang, 'nav')('home'), url: `${SITE_URL}/` },
    { name: t('breadcrumb'), url: LIST_URL },
    ...(last ? [last] : []),
  ];
  return breadcrumbLd(items.map((it) => ({ ...it, url: langUrl(it.url, lang) })));
}

function buildListMeta(lang) {
  const t = translator(lang, 'manufacturers');
  return {
    lang,
    title: t('title'),
    description: t('meta_desc'),
    url: LIST_URL,
    image: DEFAULT_OG_IMAGE,
    imageAlt: t('title'),
    jsonLd: [jsonLdScript('jsonld-breadcrumb', crumbs(lang))],
  };
}

/** Balises de tête et données structurées d'un constructeur. */
function buildManufacturerMeta(manufacturer, content, airplanes, lang) {
  const name = page.localName(manufacturer, lang);
  const url = `${LIST_URL}/${slugify(manufacturer.name)}`;
  const history = page.localName(content, lang, 'history');
  const photo = airplanes.find((a) => a.image_url);
  const organization = {
    '@context': 'https://schema.org',
    '@type': 'Organization',
    name,
    description: page.localName(content, lang, 'fate'),
    foundingDate: String(manufacturer.founded),
    ...(manufacturer.ended ? { dissolutionDate: String(manufacturer.ended) } : {}),
    address: page.localName(content, lang, 'place'),
    mainEntityOfPage: langUrl(url, lang),
  };
  return {
    lang,
    name,
    title: `${name} (${page.period(manufacturer, lang)}) | Vol d'Histoire`,
    description: truncate(history.replace(/\s+/g, ' '), MAX_DESC),
    url,
    image: photo ? toAbsoluteUrl(photo.image_url) : DEFAULT_OG_IMAGE,
    imageAlt: name,
    jsonLd: [
      jsonLdScript('jsonld-organization', organization),
      jsonLdScript('jsonld-breadcrumb', crumbs(lang, { name, url })),
    ],
  };
}

function renderPage(template, meta, body) {
  const html = replaceJsonLd(applyHeadMeta(template, meta), meta.jsonLd);
  return html.replace('<div id="catalogue-content"></div>',
    () => `<div id="catalogue-content" data-lang="${meta.lang}">${body}</div>`);
}

function renderList(template, rows, lang) {
  const total = rows.reduce((n, r) => n + r.count, 0);
  const html = renderPage(template, buildListMeta(lang), page.listHtml(rows, lang));
  return fill(fill(html, 'stat-a', page.num(rows.length, lang)), 'stat-b', page.num(total, lang));
}

function renderManufacturer(template, manufacturer, content, airplanes, lang) {
  const t = translator(lang, 'manufacturers');
  const meta = buildManufacturerMeta(manufacturer, content, airplanes, lang);
  const decades = Object.keys(manufacturer.decades).length;
  const values = {
    'page-hero-heading': `${escapeHtml(meta.name)} <span class="hero-muted">${escapeHtml(page.period(manufacturer, lang))}</span>`,
    'hero-desc': escapeHtml(page.localName(manufacturer, lang, 'country_name')),
    'stat-a': page.num(manufacturer.count, lang),
    'stat-a-label': escapeHtml(t('stat_aircraft')),
    'stat-b': page.num(decades, lang),
    'stat-b-label': escapeHtml(t(decades > 1 ? 'stat_decades' : 'stat_decade')),
    'crumb-current-name': escapeHtml(meta.name),
  };
  const html = renderPage(template, meta, page.detailHtml(manufacturer, content, airplanes, lang))
    .replace('<span id="crumb-current" class="hidden">', '<span id="crumb-current">');
  return Object.keys(values).reduce((out, id) => fill(out, id, values[id]), html);
}

function createManufacturersSsrRouter(getPool) {
  const router = express.Router();
  const version = currentAssetVersion();
  const templates = {
    fr: renderTemplate(FRONTEND_DIR, 'constructeurs.html', version, 'fr'),
    en: renderTemplate(FRONTEND_DIR, 'constructeurs.html', version, 'en'),
  };

  router.get('/constructeurs', asyncHandler(async (req, res) => {
    const lang = pageLang(req);
    const rows = await manufacturersRepo.listWithPages(getPool());
    sendSsrHtml(req, res, renderList(templates[lang], rows, lang));
  }));

  router.get('/constructeurs/:slug', asyncHandler(async (req, res, next) => {
    const lang = pageLang(req);
    const pool = getPool();
    const rows = await manufacturersRepo.listWithPages(pool);
    const manufacturer = rows.find((r) => slugify(r.name) === req.params.slug);
    if (!manufacturer) return next();
    const [content, airplanes] = await Promise.all([
      manufacturersRepo.findContent(pool, manufacturer.id),
      manufacturersRepo.findAirplanes(pool, manufacturer.id),
    ]);
    return sendSsrHtml(req, res, renderManufacturer(templates[lang], manufacturer, content, airplanes, lang));
  }));

  return router;
}

module.exports = createManufacturersSsrRouter;
module.exports.renderList = renderList;
module.exports.renderManufacturer = renderManufacturer;
module.exports.buildManufacturerMeta = buildManufacturerMeta;
