'use strict';

/**
 * Intégration SQL — GET /api/home (repositories/home.js sur la vraie base).
 */
const request = require('supertest');
const { describeIt, FIXTURE_FILES } = require('./helpers/it-db');
const { startItApp } = require('./helpers/it-app');

describeIt('Intégration SQL — accueil', () => {
  let ctx;

  beforeAll(async () => {
    ctx = await startItApp('home');
  }, 60000);

  afterAll(async () => {
    if (ctx) await ctx.stop();
  });

  test('forme et types de la réponse', async () => {
    ctx.app.invalidateHomeCache();
    const res = await request(ctx.app).get('/api/home');
    expect(res.status).toBe(200);
    expect(res.headers['x-cache']).toBe('MISS');
    const b = res.body;

    expect(b.manufacturers.total).toBeGreaterThan(0);
    expect(b.manufacturers.top.length).toBeLessThanOrEqual(8);
    const counts = b.manufacturers.top.map((m) => m.count);
    expect([...counts].sort((x, y) => y - x)).toEqual(counts);
    expect(b.manufacturers.top[0]).toEqual({
      name: expect.any(String), country_code: expect.anything(), count: expect.any(Number),
    });

    expect(b.generations.map((g) => g.generation)).toEqual([...new Set(b.generations.map((g) => g.generation))].sort());
    expect(b.generations.reduce((n, g) => n + g.count, 0)).toBe(FIXTURE_FILES.length);

    expect(b.decades.map((d) => d.decade)).toEqual([1940, 1950, 1960, 1970, 1980, 1990, 2000, 2010, 2020]);
    expect(b.decades.every((d) => Number.isInteger(d.count))).toBe(true);

    expect(b.compare.length).toBeGreaterThan(0);
    const names = b.compare.map((c) => c.name);
    expect([...names].sort((x, y) => x.localeCompare(y, 'fr'))).toEqual(names);
    const rafale = b.compare.find((c) => c.name === 'Rafale');
    expect(rafale.path).toBe(`/details/rafale-${rafale.id}`);
    for (const key of ['mach', 'combat_radius', 'thrust_total', 'mtow_t', 'ceiling', 'units_built']) {
      expect(['number', 'object']).toContain(typeof rafale[key]);
    }
    expect(typeof rafale.mach).toBe('number');

    for (const w of b.wall) {
      expect(w.image_url).toEqual(expect.any(String));
      expect(w.image_credit).not.toMatch(/[<>]/);
      expect(w.image_licence).toEqual(expect.any(String));
    }

    expect(b.wars.length).toBeGreaterThan(0);
    for (const w of b.wars) {
      expect(w.slug).toMatch(/^[a-z0-9-]+$/);
      expect(w.count).toBeGreaterThan(0);
      expect(['number', 'object']).toContain(typeof w.start_year);
    }
  });

  test('lang=en et cache', async () => {
    const en = await request(ctx.app).get('/api/home?lang=en');
    expect(en.status).toBe(200);
    const again = await request(ctx.app).get('/api/home?lang=en');
    expect(again.headers['x-cache']).toBe('HIT');
  });
});
