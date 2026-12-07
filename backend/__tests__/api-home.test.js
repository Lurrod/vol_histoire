/**
 * GET /api/home — base simulée : forme, langue, cache, invalidation, nettoyage
 * des crédits, noms curés absents, valeurs nulles.
 */
jest.mock('../mailer', () => require('./helpers/mailer-mock')());
const h = require('./helpers/api-harness');
const { COMPARE_NAMES, WALL_NAMES } = require('../repositories/home');

const { request, app, mockPool } = h;

h.installHooks();

function rows(raw) {
  return {
    manufacturers: {
      total: 2,
      top: [
        { name: 'Dassault', name_en: 'Dassault Aviation', country_code: 'FRA', count: 12 },
        { name: 'Inconnu', name_en: null, country_code: null, count: 3 },
      ],
    },
    generations: [{ generation: 1, count: 4 }, { generation: 2, count: 5 }],
    decades: [{ decade: 1940, count: 1 }],
    compare: [
      { id: 7, name: 'Saab JAS 39 Gripen', name_en: null, mach: 2, combat_radius: null, thrust_total: 80.5, mtow_t: 14.1, ceiling: null, units_built: 250 },
      { id: 30, name: 'Rafale', name_en: 'Rafale EN', mach: 1.8, combat_radius: 1850, thrust_total: 151.2, mtow_t: 24.5, ceiling: 15240, units_built: 240 },
      { id: 99, name: 'Hors liste', name_en: null },
    ],
    wall: [
      { id: 288, name: 'MiG-17', name_en: null, image_url: '/a.jpg', image_credit: '<div class="fn value"> U.S. Air Force photo </div>', image_licence: 'CC0' },
      { id: 289, name: 'MiG-29', name_en: null, image_url: '/b.jpg', image_credit: '<br/>', image_licence: 'CC0' },
    ],
    wars: [
      { name: "Guerre d'Indochine", name_en: 'First Indochina War', start_year: 1946, end_year: 1954, count: 3 },
      { name: 'Conflit sans date', name_en: null, start_year: null, end_year: null, count: 1 },
    ],
    ...raw,
  };
}

// Répond à chaque requête du dépôt selon son SQL (elles partent en parallèle).
function mockHomeQueries(data) {
  mockPool.query.mockImplementation(async (sql) => {
    if (sql.includes('COUNT(DISTINCT id_manufacturer)')) return { rows: [{ total: data.manufacturers.total }] };
    if (sql.includes('FROM manufacturer')) return { rows: data.manufacturers.top };
    if (sql.includes('FROM generation')) return { rows: data.generations };
    if (sql.includes('generate_series')) return { rows: data.decades };
    if (sql.includes('mach_max')) return { rows: data.compare };
    if (sql.includes('image_credit')) return { rows: data.wall };
    if (sql.includes('FROM wars')) return { rows: data.wars };
    throw new Error(`requête inattendue : ${sql}`);
  });
}

describe('GET /api/home', () => {
  test('200 — forme complète, FR, MISS puis HIT sans nouvelle requête', async () => {
    mockHomeQueries(rows());
    const first = await request(app).get('/api/home');
    expect(first.status).toBe(200);
    expect(first.headers['x-cache']).toBe('MISS');
    expect(first.body.manufacturers).toEqual({
      total: 2,
      top: [
        { name: 'Dassault', country_code: 'FRA', count: 12 },
        { name: 'Inconnu', country_code: null, count: 3 },
      ],
    });
    expect(first.body.generations).toEqual([{ generation: 1, count: 4 }, { generation: 2, count: 5 }]);
    expect(first.body.decades).toEqual([{ decade: 1940, count: 1 }]);
    expect(first.body.wars[0]).toEqual({ slug: 'guerre-d-indochine', name: "Guerre d'Indochine", start_year: 1946, end_year: 1954, count: 3 });

    const calls = mockPool.query.mock.calls.length;
    const second = await request(app).get('/api/home');
    expect(second.headers['x-cache']).toBe('HIT');
    expect(second.body).toEqual(first.body);
    expect(mockPool.query.mock.calls.length).toBe(calls);
  });

  test('compare — noms absents ignorés, libellés, tri alphabétique, nulls conservés, chemin FR', async () => {
    mockHomeQueries(rows());
    const { body } = await request(app).get('/api/home');
    expect(body.compare.map((c) => c.name)).toEqual(['Gripen', 'Rafale']);
    expect(body.compare[0]).toEqual({
      id: 7, name: 'Gripen', path: '/details/saab-jas-39-gripen-7', mach: 2,
      combat_radius: null, thrust_total: 80.5, mtow_t: 14.1, ceiling: null, units_built: 250,
    });
    expect(body.compare[1].path).toBe('/details/rafale-30');
  });

  test('wall — balises HTML retirées, crédit vide écarté', async () => {
    mockHomeQueries(rows());
    const { body } = await request(app).get('/api/home');
    expect(body.wall).toHaveLength(1);
    expect(body.wall[0]).toEqual({
      id: 288, name: 'MiG-17', path: '/details/mig-17-288', image_url: '/a.jpg',
      image_credit: 'U.S. Air Force photo', image_licence: 'CC0',
    });
  });

  test('wars — années nulles conservées', async () => {
    mockHomeQueries(rows());
    const { body } = await request(app).get('/api/home');
    expect(body.wars[1]).toEqual({ slug: 'conflit-sans-date', name: 'Conflit sans date', start_year: null, end_year: null, count: 1 });
  });

  test('lang=en — noms traduits avec repli français, caches séparés', async () => {
    mockHomeQueries(rows());
    const fr = await request(app).get('/api/home');
    const en = await request(app).get('/api/home?lang=en');
    expect(en.headers['x-cache']).toBe('MISS');
    expect(fr.body.manufacturers.top[0].name).toBe('Dassault');
    expect(en.body.manufacturers.top.map((m) => m.name)).toEqual(['Dassault Aviation', 'Inconnu']);
    expect(en.body.compare.map((c) => c.name)).toEqual(['Gripen', 'Rafale EN']);
    expect(en.body.wars[0].name).toBe('First Indochina War');
    expect(en.body.wars[0].slug).toBe('guerre-d-indochine');
    expect(en.body.compare[1].path).toBe('/details/rafale-30');
  });

  test('invalidation — la requête suivante relit la base', async () => {
    mockHomeQueries(rows());
    await request(app).get('/api/home');
    app.invalidateHomeCache();
    const res = await request(app).get('/api/home');
    expect(res.headers['x-cache']).toBe('MISS');
  });

  test('500 — erreur base', async () => {
    mockPool.query.mockRejectedValue(new Error('DB fail'));
    const res = await request(app).get('/api/home');
    expect(res.status).toBe(500);
  });

  test('listes curées sans doublon de nom', () => {
    expect(new Set(COMPARE_NAMES.map((c) => c.name)).size).toBe(COMPARE_NAMES.length);
    expect(new Set(WALL_NAMES).size).toBe(WALL_NAMES.length);
  });
});
