'use strict';

/**
 * GET /armement et /armement/<slug> : pages rendues entièrement par le serveur,
 * comme les pages constructeurs (même script de page, frontend/js/manufacturers.js).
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
const weaponsRepo = require('../repositories/weapons');
const page = require('../utils/weapons-page');
const { fill } = require('../utils/catalogue-page');
const { translator } = require('../utils/locale-strings');

const FRONTEND_DIR = path.join(__dirname, '../../frontend');
const LIST_URL = `${SITE_URL}/armement`;
const MAX_DESC = 160;

const pageLang = (req) => (req.lang === 'en' ? 'en' : 'fr');

function crumbs(lang, last) {
  const items = [
    { name: translator(lang, 'nav')('home'), url: `${SITE_URL}/` },
    { name: translator(lang, 'weapons')('breadcrumb'), url: LIST_URL },
    ...(last ? [last] : []),
  ];
  return breadcrumbLd(items.map((it) => ({ ...it, url: langUrl(it.url, lang) })));
}

function buildListMeta(lang) {
  const t = translator(lang, 'weapons');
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

// Sous 200 px de haut, les réseaux sociaux ignorent l'image de partage.
const OG_MIN_HEIGHT = 200;

/** Balises de tête d'une arme ; image : la sienne, à défaut le premier porteur photographié. */
function buildWeaponMeta(weapon, content, airplanes, lang) {
  const t = translator(lang, 'weapons');
  const name = page.localName(weapon, lang);
  const url = `${LIST_URL}/${slugify(weapon.name)}`;
  const history = page.localName(content, lang, 'history');
  const carrier = airplanes.find((a) => a.image_url);
  const usable = weapon.image_url && (content.image_height >= OG_MIN_HEIGHT || !carrier);
  const photo = usable ? weapon : carrier;
  return {
    lang,
    name,
    title: `${name} (${t(`${page.categoryKey(weapon)}_one`)}) | Vol d'Histoire`,
    description: truncate(history.replace(/\s+/g, ' '), MAX_DESC),
    url,
    image: photo ? toAbsoluteUrl(photo.image_url) : DEFAULT_OG_IMAGE,
    imageAlt: photo ? page.localName(photo, lang) : name,
    jsonLd: [jsonLdScript('jsonld-breadcrumb', crumbs(lang, { name, url }))],
  };
}

function renderPage(template, meta, body) {
  const html = replaceJsonLd(applyHeadMeta(template, meta), meta.jsonLd);
  return html.replace('<div id="catalogue-content"></div>',
    () => `<div id="catalogue-content" data-lang="${meta.lang}">${body}</div>`);
}

function renderList(template, rows, lang) {
  const families = new Set(rows.map(page.categoryKey)).size;
  const html = renderPage(template, buildListMeta(lang), page.listHtml(rows, lang));
  return fill(fill(html, 'stat-a', page.num(rows.length, lang)), 'stat-b', page.num(families, lang));
}

function renderWeapon(template, weapon, content, airplanes, lang) {
  const t = translator(lang, 'weapons');
  const meta = buildWeaponMeta(weapon, content, airplanes, lang);
  const decades = Object.keys(weapon.decades).length;
  const values = {
    'page-hero-heading': escapeHtml(meta.name),
    'hero-desc': escapeHtml(t(`${page.categoryKey(weapon)}_one`)),
    'stat-a': page.num(weapon.count, lang),
    'stat-a-label': escapeHtml(t(weapon.count > 1 ? 'stat_carriers' : 'stat_carrier')),
    'stat-b': page.num(decades, lang),
    'stat-b-label': escapeHtml(translator(lang, 'manufacturers')(decades > 1 ? 'stat_decades' : 'stat_decade')),
    'crumb-current-name': escapeHtml(meta.name),
  };
  const html = renderPage(template, meta, page.detailHtml(weapon, content, airplanes, lang))
    .replace('<span id="crumb-current" class="hidden">', '<span id="crumb-current">');
  return Object.keys(values).reduce((out, id) => fill(out, id, values[id]), html);
}

function createWeaponsSsrRouter(getPool) {
  const router = express.Router();
  const version = currentAssetVersion();
  const templates = {
    fr: renderTemplate(FRONTEND_DIR, 'armement.html', version, 'fr'),
    en: renderTemplate(FRONTEND_DIR, 'armement.html', version, 'en'),
  };

  router.get('/armement', asyncHandler(async (req, res) => {
    const lang = pageLang(req);
    const rows = await weaponsRepo.listWithPages(getPool());
    sendSsrHtml(req, res, renderList(templates[lang], rows, lang));
  }));

  router.get('/armement/:slug', asyncHandler(async (req, res, next) => {
    const lang = pageLang(req);
    const pool = getPool();
    const rows = await weaponsRepo.listWithPages(pool);
    const weapon = rows.find((r) => slugify(r.name) === req.params.slug);
    if (!weapon) return next();
    const [content, airplanes] = await Promise.all([
      weaponsRepo.findContent(pool, weapon.id),
      weaponsRepo.findAirplanes(pool, weapon.id),
    ]);
    return sendSsrHtml(req, res, renderWeapon(templates[lang], weapon, content, airplanes, lang));
  }));

  return router;
}

module.exports = createWeaponsSsrRouter;
module.exports.renderList = renderList;
module.exports.renderWeapon = renderWeapon;
