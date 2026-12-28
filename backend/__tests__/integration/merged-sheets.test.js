'use strict';

/**
 * Intégration SQL — migration 011 : fiches nationales réunies à la fiche
 * générale, sur une base qui les porte encore.
 */

const fs = require('fs');
const path = require('path');
const { describeIt, setupItDatabase, airplaneId } = require('./helpers/it-db');

const MIGRATION = fs.readFileSync(path.join(__dirname, '../../migrations/011_fiches_nationales.sql'), 'utf8');

describeIt('Intégration SQL — fiches nationales réunies (011)', () => {
  let pool;
  let ids;

  const insertSheet = async (name) => (await pool.query(
    `INSERT INTO airplanes (name, complete_name, country_id)
     VALUES ($1::text, $1::text, (SELECT id FROM countries WHERE code = 'DEU')) RETURNING id`, [name],
  )).rows[0].id;
  const userId = async (email) => (await pool.query('SELECT id FROM users WHERE email = $1', [email])).rows[0].id;
  const favoritesOf = async (user) => (await pool.query(
    'SELECT airplane_id FROM favorites WHERE user_id = $1 ORDER BY airplane_id', [user],
  )).rows.map((r) => r.airplane_id);

  beforeAll(async () => {
    pool = await setupItDatabase('merged_sheets');
    ids = {
      general: await airplaneId(pool, 'MiG-29'),
      german: await insertSheet('MiG-29 Allemand'),
      alphaJet: await insertSheet('Alpha Jet Allemand'),
      // Fiche générale déjà créée à part : l'ancienne la rejoint au lieu d'être renommée.
      typhoon: await insertSheet('Eurofighter Typhoon'),
      britishTyphoon: await insertSheet('Eurofighter Typhoon Anglais'),
      member: await userId('member@it.local'),
      editor: await userId('editor@it.local'),
    };
    // Le membre suit les deux fiches du même avion : il n'en gardera qu'une.
    await pool.query(
      `INSERT INTO favorites (user_id, airplane_id) VALUES ($1, $3), ($1, $4), ($1, $5), ($2, $4)`,
      [ids.member, ids.editor, ids.general, ids.german, ids.alphaJet],
    );
    ids.event = (await pool.query(
      'UPDATE timeline_events SET airplane_id = $1 WHERE id = (SELECT min(id) FROM timeline_events) RETURNING id', [ids.german],
    )).rows[0].id;
    ids.warEvent = (await pool.query(
      'UPDATE war_events SET airplane_id = $1 WHERE id = (SELECT min(id) FROM war_events) RETURNING id', [ids.britishTyphoon],
    )).rows[0].id;
    await pool.query('UPDATE airplanes SET successor_id = $1 WHERE id = $2', [ids.german, ids.alphaJet]);
    await pool.query(MIGRATION);
  }, 60000);

  afterAll(async () => {
    if (pool) await pool.end();
  });

  test('l’ancienne fiche disparaît, ses favoris passent à la fiche générale sans doublon', async () => {
    const { rows } = await pool.query('SELECT name FROM airplanes WHERE id = $1', [ids.german]);
    expect(rows).toEqual([]);
    expect(await favoritesOf(ids.editor)).toEqual([ids.general]);
    expect(await favoritesOf(ids.member)).toEqual([ids.general, ids.alphaJet].sort((a, b) => a - b));
  });

  test('dates clés et filiations suivent', async () => {
    const { rows: [event] } = await pool.query('SELECT airplane_id FROM timeline_events WHERE id = $1', [ids.event]);
    expect(event.airplane_id).toBe(ids.general);
    const { rows: [plane] } = await pool.query('SELECT successor_id FROM airplanes WHERE id = $1', [ids.alphaJet]);
    expect(plane.successor_id).toBe(ids.general);
  });

  test('fiche générale déjà présente : l’ancienne la rejoint, sa date de conflit suit', async () => {
    const { rows } = await pool.query("SELECT id FROM airplanes WHERE name LIKE 'Eurofighter Typhoon%'");
    expect(rows).toEqual([{ id: ids.typhoon }]);
    const { rows: [event] } = await pool.query('SELECT airplane_id FROM war_events WHERE id = $1', [ids.warEvent]);
    expect(event.airplane_id).toBe(ids.typhoon);
  });

  test('une fiche renommée garde son identifiant et devient la fiche générale', async () => {
    const { rows: [plane] } = await pool.query(
      `SELECT a.name, c.code, a.description IS NOT NULL AS told
         FROM airplanes a JOIN countries c ON c.id = a.country_id WHERE a.id = $1`, [ids.alphaJet],
    );
    expect(plane).toEqual({ name: 'Alpha Jet', code: 'FRA', told: true });
  });

  test('un second passage n’écrit rien', async () => {
    const snapshot = async () => (await pool.query(
      `SELECT (SELECT string_agg(a::text, '|' ORDER BY id) FROM airplanes a) AS sheets,
              (SELECT string_agg(f::text, '|' ORDER BY user_id, airplane_id) FROM favorites f) AS favorites,
              (SELECT string_agg(e::text, '|' ORDER BY id) FROM timeline_events e) AS timeline,
              (SELECT string_agg(e::text, '|' ORDER BY id) FROM war_events e) AS conflicts`,
    )).rows[0];
    const before = await snapshot();
    await pool.query(MIGRATION);
    expect(await snapshot()).toEqual(before);
  });

  test('fiche générale introuvable : la migration s’arrête sans rien changer', async () => {
    const orphan = await insertSheet('Panavia Tornado Italien');
    const client = await pool.connect();
    try {
      await expect(client.query(MIGRATION)).rejects.toThrow('Panavia Tornado Italien → Panavia Tornado');
      await client.query('ROLLBACK');
    } finally {
      client.release();
    }
    const { rows } = await pool.query('SELECT name FROM airplanes WHERE id = $1', [orphan]);
    expect(rows).toEqual([{ name: 'Panavia Tornado Italien' }]);
  });
});
