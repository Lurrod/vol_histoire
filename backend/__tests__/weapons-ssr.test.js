/**
 * Pages armement : HTML (utils/weapons-page.js) et routes (routes/weapons-ssr.js).
 * Base de données simulée.
 */
process.env.NODE_ENV = 'test';
process.env.JWT_SECRET = 'test-secret-key-for-jest';
process.env.REFRESH_SECRET = 'test-refresh-secret-key-for-jest';

const request = require('supertest');

jest.mock('../mailer', () => ({ verifyConnection: jest.fn() }));

const app = require('../app');
const page = require('../utils/weapons-page');
const CATEGORIES = require('../utils/weapon-categories');
const { weaponPhotoSources } = require('../utils/photo-url');
const locales = { fr: require('../../frontend/locales/fr.json'), en: require('../../frontend/locales/en.json') };

const SIDEWINDER = {
  id: 1, name: 'AIM-9 Sidewinder', name_en: null, category: 'air-air', maker: 'NOTS', service_year: 1956,
  mass_kg: 85, range_km: 35.4, caliber_mm: 127, fire_rate: null,
  country_name: 'États-Unis', country_name_en: 'United States', count: 2, decades: { 1950: 1, 1970: 1 },
  image_url: '/assets/weapons/aim-9-sidewinder.jpg?v=1a2b3c4d',
};
const GAU8 = {
  id: 2, name: 'GAU-8 Avenger', name_en: null, category: 'canon', maker: null, service_year: 1977,
  mass_kg: 281, range_km: null, caliber_mm: 30, fire_rate: 3900,
  country_name: 'États-Unis', country_name_en: 'United States', count: 1, decades: { 1970: 1 },
};
const TORPILLE = {
  id: 3, name: 'Torpille Mk 13', name_en: 'Mk 13 torpedo', category: null, maker: null, service_year: null,
  mass_kg: null, range_km: null, caliber_mm: null, fire_rate: null, country_name: null, count: 1, decades: {},
};
const CONTENT = {
  history: 'Missile à guidage <infrarouge>.\n\nSecond.', history_en: 'An <infrared> missile.\n\nSecond.',
  sources: 'https://en.wikipedia.org/wiki/AIM-9_Sidewinder\njavascript:alert(1)',
  image_credit: 'Jane <Doe>', image_licence: 'CC BY-SA 4.0', image_source: 'https://commons.wikimedia.org/wiki/File:AIM-9.jpg', image_width: 1280, image_height: 420,
};
const AIRPLANES = [
  { id: 10, name: 'F-86 "Sabre"', image_url: '/assets/airplanes/f86.jpg', date_first_fly: '1951-02-28', type_name: 'Chasseur', type_name_en: 'Fighter' },
  { id: 11, name: 'F-16', image_url: null, date_first_fly: '1974-01-20', type_name: 'Multirôle', type_name_en: 'Multirole' },
];

const pool = {
  query: jest.fn((sql) => {
    if (/WITH carriers/.test(sql)) return Promise.resolve({ rows: [SIDEWINDER, GAU8, TORPILLE] });
    if (/SELECT history/.test(sql)) return Promise.resolve({ rows: [CONTENT] });
    if (/WHERE aa\.id_armement/.test(sql)) return Promise.resolve({ rows: AIRPLANES });
    return Promise.resolve({ rows: [] });
  }),
};

beforeAll(() => app.setPool(pool));
afterAll(() => app.stopCleanup());

const mainOf = (html) => html.slice(html.indexOf('<main'), html.indexOf('</main>'));

describe('GET /armement', () => {
  test('familles dans l’ordre du site, raccourcis, totaux ; famille inconnue rangée à la fin', async () => {
    const res = await request(app).get('/armement');
    expect(res.status).toBe(200);
    const main = mainOf(res.text);
    expect([...main.matchAll(/class="mf-country" id="(\w+)"/g)].map((m) => m[1])).toEqual(['cat_canon', 'cat_air_air', 'cat_autre']);
    expect(main).toContain('<a href="#cat_air_air">Missiles air-air <span>1</span></a>');
    expect(main).toContain('href="/armement/aim-9-sidewinder"');
    expect(main).toContain('États-Unis · 1956');
    expect(main).toMatch(/id="stat-a"[^>]*>3</);
    expect(main).toMatch(/id="stat-b"[^>]*>3</);
    expect(res.text).toContain('<link rel="canonical" href="https://vol-histoire.titouan-borde.com/armement"');
    expect(res.text).toContain('href="/armement" class="active" aria-current="page"');
  });

  test('anglais : nom anglais de l’arme, liens et langue du contenu', async () => {
    const main = mainOf((await request(app).get('/armement?lang=en')).text);
    expect(main).toContain('Mk 13 torpedo');
    expect(main).toContain('href="/armement/torpille-mk-13?lang=en"');
    expect(main).toContain('United States · 1956');
    expect(main).toContain('data-lang="en"');
  });
});

describe('GET /armement/<slug>', () => {
  test('texte échappé, chiffres localisés, porteurs et sources ; aucun attribut style', async () => {
    const res = await request(app).get('/armement/aim-9-sidewinder');
    expect(res.status).toBe(200);
    const main = mainOf(res.text);
    expect(res.text).toContain('<title>AIM-9 Sidewinder (Missile air-air) | Vol d');
    expect(main).toMatch(/<h1[^>]*>AIM-9 Sidewinder<\/h1>/);
    expect(main).toContain('Missile à guidage &lt;infrarouge&gt;.');
    expect(main).toContain('<dt>Portée</dt><dd>35,4 km</dd>');
    expect(main).toContain('<dt>Masse</dt><dd>85 kg</dd>');
    expect(main).not.toContain('Cadence de tir');
    expect(main).toContain('F-86 &quot;Sabre&quot;');
    expect(main).toContain('Avions porteurs');
    expect(main).not.toMatch(/javascript:| style=|undefined|NaN/);
    expect(res.text).toContain('og:image" content="https://vol-histoire.titouan-borde.com/assets/weapons/aim-9-sidewinder.jpg?v=1a2b3c4d"');
    expect(main).toContain('srcset="/assets/weapons/aim-9-sidewinder-640.avif?v=1a2b3c4d 640w, /assets/weapons/aim-9-sidewinder.avif?v=1a2b3c4d 1280w"');
    expect(main).toContain('Photo\u00a0: Jane &lt;Doe&gt; — <a href="https://creativecommons.org/licenses/by-sa/4.0/" rel="license noopener">CC BY-SA 4.0</a> — image modifiée');
    expect(main).toContain('href="https://commons.wikimedia.org/wiki/File:AIM-9.jpg"');
    expect(res.text.match(/id="jsonld-breadcrumb"[^>]*>([\s\S]*?)<\/script>/)[1]).toContain('AIM-9 Sidewinder');
  });

  test('anglais : texte anglais, retour à la liste anglaise', async () => {
    const main = mainOf((await request(app).get('/armement/aim-9-sidewinder?lang=en')).text);
    expect(main).toContain('An &lt;infrared&gt; missile.');
    expect(main).toContain('<dd>35.4 km</dd>');
    expect(main).toContain('href="/armement?lang=en"');
  });

  test('arme sans photo : ni cadre vide ni crédit, image de partage du premier porteur', async () => {
    const res = await request(app).get('/armement/gau-8-avenger');
    expect(mainOf(res.text)).not.toMatch(/mf-photo|Wikimedia/);
    expect(res.text).toContain('og:image" content="https://vol-histoire.titouan-borde.com/assets/airplanes/f86.jpg"');
  });

  test('photo trop basse pour un partage : image du premier porteur', async () => {
    const { image_height: height } = CONTENT;
    CONTENT.image_height = 198;
    const res = await request(app).get('/armement/aim-9-sidewinder');
    CONTENT.image_height = height;
    expect(res.text).toContain('og:image" content="https://vol-histoire.titouan-borde.com/assets/airplanes/f86.jpg"');
  });

  test('arme inconnue : page 404 du site', async () => {
    expect((await request(app).get('/armement/inconnue')).status).toBe(404);
  });
});

test('liste : photo de l’arme, cadre neutre sans photo', () => {
  const html = page.listHtml([SIDEWINDER, GAU8], 'fr');
  expect(html).toContain('src="/assets/weapons/aim-9-sidewinder-640.webp?v=1a2b3c4d" alt=""');
  expect(html.match(/mf-card-photo is-empty/g)).toHaveLength(1);
});

test('adresse de photo inattendue : aucune photo', () => {
  expect(weaponPhotoSources('/assets/weapons/x.jpg')).toBeNull();
  expect(weaponPhotoSources('https://ailleurs.example/x.jpg?v=12')).toBeNull();
  expect(weaponPhotoSources(null)).toBeNull();
});

test('chiffres : seulement ceux qui sont connus', () => {
  expect(page.figures(TORPILLE, 'fr')).toEqual([]);
  expect(page.figures(GAU8, 'fr')).toContainEqual(['Cadence de tir', '3\u00a0900 coups/min']);
});

test('aucune arme chargée : message', () => {
  expect(page.listHtml([], 'fr')).toContain('Aucune arme');
});

test('chaque famille a son nom, au pluriel et au singulier, dans les deux langues', () => {
  for (const { weapons } of Object.values(locales)) {
    for (const category of CATEGORIES) {
      const key = page.categoryKey({ category });
      expect(weapons[key]).toBeTruthy();
      expect(weapons[`${key}_one`]).toBeTruthy();
    }
  }
});
