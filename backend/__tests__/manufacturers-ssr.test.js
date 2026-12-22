/**
 * Pages constructeurs : HTML (utils/manufacturers-page.js) et routes
 * (routes/manufacturers-ssr.js). Base de données simulée.
 */
process.env.NODE_ENV = 'test';
process.env.JWT_SECRET = 'test-secret-key-for-jest';
process.env.REFRESH_SECRET = 'test-refresh-secret-key-for-jest';

const request = require('supertest');

jest.mock('../mailer', () => ({ verifyConnection: jest.fn() }));

const app = require('../app');
const page = require('../utils/manufacturers-page');
const { translator } = require('../utils/locale-strings');

const DASSAULT = {
  id: 1, code: 'DAS', name: 'Dassault Aviation', name_en: null, founded: 1929, ended: null,
  country_name: 'France', country_name_en: 'France', count: 3, decades: { 1940: 1, 1970: 1 },
};
const ILYUSHIN = {
  id: 2, code: 'ILY', name: 'Iliouchine', name_en: 'Ilyushin', founded: 1933, ended: 1991,
  country_name: 'Russie', country_name_en: 'Russia', count: 1, decades: { 1950: 1 },
};
const CONTENT = {
  place: 'Saint-Cloud, France', place_en: 'Saint-Cloud, France', fate: 'Toujours en activité', fate_en: 'Still in business',
  history: 'Premier <paragraphe> : début.\n\nSecond.', history_en: 'First <paragraph>.\n\nSecond.',
  sources: 'https://fr.wikipedia.org/wiki/F%2FA-18_Hornet\njavascript:alert(1)\nhttps://www.exemple.test/default.aspx',
};
const AIRPLANES = [
  { id: 10, name: 'Ouragan', image_url: '/assets/airplanes/ouragan.jpg', date_first_fly: '1949-02-28', max_speed: 940, units_built: 567, service_ceiling: 13000, type_name: 'Chasseur', type_name_en: 'Fighter' },
  { id: 11, name: 'Mirage "2000"', image_url: null, date_first_fly: '1978-03-10', max_speed: 2338, units_built: 601, service_ceiling: 17060, type_name: 'Multirôle', type_name_en: 'Multirole' },
  { id: 12, name: 'Prototype', image_url: null, date_first_fly: null, date_operationel: null, max_speed: null, units_built: null },
];

const pool = {
  query: jest.fn((sql) => {
    if (/WITH models/.test(sql)) return Promise.resolve({ rows: [DASSAULT, ILYUSHIN] });
    if (/SELECT place/.test(sql)) return Promise.resolve({ rows: [CONTENT] });
    if (/WHERE a\.id_manufacturer/.test(sql)) return Promise.resolve({ rows: AIRPLANES });
    return Promise.resolve({ rows: [] });
  }),
};

beforeAll(() => app.setPool(pool));
afterAll(() => app.stopCleanup());

const mainOf = (html) => html.slice(html.indexOf('<main'), html.indexOf('</main>'));

describe('GET /constructeurs', () => {
  test('cartes groupées par pays, totaux et barres sur les mêmes décennies', async () => {
    const res = await request(app).get('/constructeurs');
    expect(res.status).toBe(200);
    const main = mainOf(res.text);
    expect(main).toContain('<h2>France</h2>');
    expect(main).toContain('href="/constructeurs/iliouchine"');
    expect(main).toContain('1929 – aujourd’hui');
    expect(main).toContain('1933 – 1991');
    expect(main).toMatch(/id="stat-a"[^>]*>2</);
    expect(main).toMatch(/id="stat-b"[^>]*>4</);
    expect(main.match(/viewBox="0 0 40 40"/g)).toHaveLength(2);
    expect(res.text).toContain('<link rel="canonical" href="https://vol-histoire.titouan-borde.com/constructeurs"');
    expect(res.text).toContain('href="/constructeurs" class="active" aria-current="page"');
  });

  test('anglais : textes, liens et langue du contenu', async () => {
    const res = await request(app).get('/constructeurs?lang=en');
    const main = mainOf(res.text);
    expect(main).toContain('href="/constructeurs/iliouchine?lang=en"');
    expect(main).toContain('Ilyushin');
    expect(main).toContain('data-lang="en"');
    expect(main).toContain('3 aircraft');
  });
});

describe('GET /constructeurs/<slug>', () => {
  test('histoire, siège, frise, chiffres et sources ; aucun attribut style', async () => {
    const res = await request(app).get('/constructeurs/dassault-aviation');
    expect(res.status).toBe(200);
    const main = mainOf(res.text);
    expect(res.text).toContain('<title>Dassault Aviation (1929 – aujourd’hui) | Vol d');
    expect(main).toMatch(/<h1[^>]*>Dassault Aviation <span class="hero-muted">1929 – aujourd’hui<\/span><\/h1>/);
    expect(main).toContain('Premier &lt;paragraphe&gt;');
    expect(main).toContain('<p>Second.</p>');
    expect(main).toContain('Saint-Cloud');
    expect(main).toContain('href="#annees-1940"');
    expect(main).toContain('id="annees-1970"');
    expect(main).toContain('id="sans-date"');
    expect(main).toContain('Mirage &quot;2000&quot;');
    expect(main).toContain('<span id="crumb-current">');
    expect(main).not.toMatch(/ style=|undefined|NaN/);
  });

  test('chiffres : records du catalogue, avec un lien vers l’appareil', () => {
    const html = page.figuresHtml(AIRPLANES, 'fr');
    expect(html).toMatch(/2\s338 km\/h<\/span>\s*<a href="\/details\/mirage-2000-11">/);
    expect(html).toContain('>1949<');
    expect(html).toContain('>1978<');
    // Rien à montrer : aucune ligne vide.
    expect(page.figuresHtml([AIRPLANES[2]], 'fr')).toBe('');
  });

  test('sources : liens http seulement, nom lisible, nom technique écarté', async () => {
    const main = mainOf((await request(app).get('/constructeurs/dassault-aviation')).text);
    expect(main).not.toContain('javascript:');
    expect(main).toContain('<span>F/A-18 Hornet</span>');
    expect(main).toContain('>exemple.test</a></li>');
  });

  test('anglais : histoire anglaise, données structurées, retour à la liste anglaise', async () => {
    const res = await request(app).get('/constructeurs/dassault-aviation?lang=en');
    expect(mainOf(res.text)).toContain('First &lt;paragraph&gt;.');
    expect(mainOf(res.text)).toContain('href="/constructeurs?lang=en"');
    const ld = JSON.parse(res.text.match(/id="jsonld-organization"[^>]*>([\s\S]*?)<\/script>/)[1]);
    expect(ld).toMatchObject({ '@type': 'Organization', name: 'Dassault Aviation', foundingDate: '1929', address: 'Saint-Cloud, France' });
  });

  test('photo en image de partage : dimensions du visuel par défaut retirées', async () => {
    const html = (await request(app).get('/constructeurs/dassault-aviation')).text;
    expect(html).toContain('og:image" content="https://vol-histoire.titouan-borde.com/assets/airplanes/ouragan.jpg"');
    expect(html).not.toContain('og:image:width');
    expect((await request(app).get('/constructeurs')).text).toContain('og:image:width" content="1200"');
  });

  test('constructeur inconnu : page 404 du site', async () => {
    expect((await request(app).get('/constructeurs/inconnu')).status).toBe(404);
  });
});

test('catalogue sans histoire chargée : message, pas de page cassée', () => {
  expect(page.listHtml([], 'fr')).toContain('Aucun constructeur');
  expect(page.decadeRange([])).toEqual([]);
  expect(page.decadeRange(['1950', '1980'])).toEqual([1950, 1960, 1970, 1980]);
  // Un seul appareil, sans date : pas de barres.
  expect(page.friezeHtml([AIRPLANES[2]], 'fr')).not.toContain('mf-bars');
});

test('traducteur : variables remplacées, clé rendue si elle manque', () => {
  expect(translator('en', 'manufacturers')('decade', { decade: 1950 })).toBe('1950s');
  expect(translator('fr', 'manufacturers')('absente')).toBe('absente');
  expect(translator('fr', 'inexistante')('cle')).toBe('cle');
});
