'use strict';

/**
 * Intégration SQL — pays utilisateurs : zz_operateurs.sql, liste d'une fiche,
 * nombre d'opérateurs déduit de la liste.
 */

const fs = require('fs');
const path = require('path');
const request = require('supertest');
const { describeIt, airplaneId } = require('./helpers/it-db');
const { startItApp } = require('./helpers/it-app');

describeIt('Intégration SQL — pays utilisateurs', () => {
  let ctx;
  let rafale;

  beforeAll(async () => {
    ctx = await startItApp('operators');
    rafale = await airplaneId(ctx.pool, 'Rafale');
  }, 60000);

  afterAll(async () => {
    if (ctx) await ctx.stop();
  });

  const api = () => request(ctx.app);
  const operators = async (id, lang = 'fr') => (await api().get(`/api/airplanes/${id}/operators?lang=${lang}`)).body;

  test('liste d’une fiche : nom et code du pays, statut, années, source, dans l’ordre de la langue', async () => {
    const fr = await operators(rafale);
    const france = fr.find((o) => o.code === 'FRA');
    expect(france).toMatchObject({ name: 'France', status: 'active', year_end: null });
    expect(fr.every((o) => /^https:\/\//.test(o.source))).toBe(true);
    for (const lang of ['fr', 'en']) {
      const names = (await operators(rafale, lang)).map((o) => o.name);
      expect(names).toEqual([...names].sort((a, b) => a.localeCompare(b, lang)));
    }
    expect((await operators(rafale, 'en')).map((o) => o.name)).toContain('Egypt');
  });

  test('la même liste arrive avec le reste de la fiche', async () => {
    const { body } = await api().get(`/api/airplanes/${rafale}/related`);
    expect(body.operators).toEqual(await operators(rafale));
  });

  test('nombre d’opérateurs : la liste à part, le nombre saisi intact', async () => {
    const sheet = async (id) => (await api().get(`/api/airplanes/${id}`)).body;
    const { rows: [typed] } = await ctx.pool.query('SELECT operators_count FROM airplanes WHERE id = $1', [rafale]);
    expect(await sheet(rafale)).toMatchObject({
      operators_listed: (await operators(rafale)).length, operators_count: typed.operators_count,
    });

    const { rows: [bare] } = await ctx.pool.query(`SELECT id, operators_count FROM airplanes a
      WHERE operators_count IS NOT NULL AND NOT EXISTS (SELECT 1 FROM airplane_operators o WHERE o.id_airplane = a.id) LIMIT 1`);
    expect(await operators(bare.id)).toEqual([]);
    expect(await sheet(bare.id)).toMatchObject({ operators_listed: null, operators_count: bare.operators_count });
  });

  test('la fiche ne renvoie pas les colonnes de l’index de recherche', async () => {
    const { body } = await api().get(`/api/airplanes/${rafale}`);
    expect(Object.keys(body).filter((key) => key.startsWith('search_'))).toEqual([]);
  });

  test('rejouer zz_operateurs.sql n’écrit rien ; il rétablit une ligne modifiée et retire une ligne étrangère', async () => {
    const sql = fs.readFileSync(path.join(__dirname, '../../db_backup/zz_operateurs.sql'), 'utf8');
    // Écritures sur la vraie table : DELETE puis INSERT … ON CONFLICT.
    const written = async () => (await ctx.pool.query(sql))
      .filter((r) => ['DELETE', 'INSERT'].includes(r.command)).slice(1)
      .reduce((n, r) => n + r.rowCount, 0);
    expect(await written()).toBe(0);

    await ctx.pool.query('UPDATE airplane_operators SET year_start = 1950 WHERE id_airplane = $1', [rafale]);
    await ctx.pool.query(`INSERT INTO airplane_operators (id_airplane, id_country, status, source)
      SELECT $1, id, 'active', 'https://exemple.test' FROM countries WHERE code = 'YUG'`, [rafale]);
    const listed = (await operators(rafale)).length;
    expect(await written()).toBe(listed);
    expect((await operators(rafale)).map((o) => o.code)).not.toContain('YUG');
    expect(await written()).toBe(0);
  });

  test('la base refuse des années à l’envers et une ligne sans source', async () => {
    const insert = (cols, values) => ctx.pool.query(`INSERT INTO airplane_operators (id_airplane, id_country, ${cols})
      SELECT $1, id, ${values} FROM countries WHERE code = 'YUG'`, [rafale]);
    await expect(insert('year_start, year_end, source', "1990, 1980, 'https://exemple.test'")).rejects.toThrow(/chk_airplane_operators_annees/);
    await expect(insert('status', "'active'")).rejects.toThrow(/source/);
  });

  test('fiche inconnue : 404 ou liste vide, jamais d’erreur serveur', async () => {
    expect((await api().get('/api/airplanes/2000000/operators')).status).toBeLessThan(500);
  });
});
