/**
 * Intégration — recherche du hangar sur une vraie base.
 *
 * search_fold() (SQL, colonne générée search_index) et foldText() (JS, saisie)
 * doivent donner exactement le même texte : c'est ce qui fait que « F16 »,
 * « F-16 » et « f 16 » trouvent la même fiche.
 */

const { describeIt, setupItDatabase } = require('./helpers/it-db');
const airplanesRepo = require('../../repositories/airplanes');
const { foldText } = require('../../utils/search');

describeIt('Recherche du hangar', () => {
  let pool;
  beforeAll(async () => { pool = await setupItDatabase('search'); }, 60000);
  afterAll(async () => { if (pool) await pool.end(); });

  const search = async (text) => {
    const { rows } = await airplanesRepo.findPage(pool, { search: text, limit: 100, offset: 0 });
    return rows.map((r) => r.name);
  };

  test('search_fold (SQL) et foldText (JS) rendent le même texte', async () => {
    const samples = ['F-16', 'F16', 'F/A-18E', 'fa 18', 'Sea Harrier FA2', 'MiG-21bis', 'Étendard IV', 'Kızılelma',
      'İnönü', 'PZL Łoś', 'Œuvre Ærø Straße Ðorđe', "l'Algérie", 'Mach 2,2', 'МиГ-21', ' — ', ''];
    const { rows: texts } = await pool.query(
      `SELECT t FROM airplanes a, LATERAL (VALUES (a.name), (a.complete_name), (a.complete_name_en),
         (a.little_description), (a.little_description_en), (a.description), (a.description_en)) v(t)
        WHERE t IS NOT NULL`);
    const all = [...samples, ...texts.map((r) => r.t)];
    const { rows } = await pool.query(
      'SELECT search_fold(t) AS sql FROM unnest($1::text[]) WITH ORDINALITY u(t, n) ORDER BY n', [all]);
    expect(rows.map((r) => r.sql)).toEqual(all.map(foldText));
  });

  test.each([
    ['F16', 'F-16 Fighting Falcon'],
    ['F-16', 'F-16 Fighting Falcon'],
    ['f 16', 'F-16 Fighting Falcon'],
    ['mig21', 'MiG-21'],
    ['MiG-2', 'MiG-21'],
    ['su27', 'Su-27'],
    ['mirage2000', 'Mirage 2000'],
    ['mirage f1', 'Mirage F1'],
    ['F-16 Fight', 'F-16 Fighting Falcon'],
    ['mystere', 'Mystère IV'],
    ['MYSTÈRE', 'Mystère IV'],
  ])('« %s » trouve %s', async (text, name) => {
    expect(await search(text)).toContain(name);
  });

  test('avec ou sans accent, mêmes résultats', async () => {
    const accents = await search('Algérie');
    expect(accents.length).toBeGreaterThan(0);
    expect(await search('algerie')).toEqual(accents);
  });

  test('la désignation cherchée sort en premier parmi les appareils qui la citent', async () => {
    expect((await search('f16'))[0]).toBe('F-16 Fighting Falcon');
    expect((await search('mig21'))[0]).toBe('MiG-21');
    expect((await search('su27'))[0]).toBe('Su-27');
  });

  test('l’exclusion s’applique aussi à une désignation', async () => {
    expect(await search('mig -mig21')).not.toContain('MiG-21');
    expect(await search('mirage -"F1"')).not.toContain('Mirage F1');
  });

  test('saisie sans lettre ni chiffre : aucun résultat, aucune erreur', async () => {
    expect(await search('---')).toEqual([]);
  });
});
