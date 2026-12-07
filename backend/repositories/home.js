'use strict';

// -----------------------------------------------------------------------------
// Accès aux données — page d'accueil (GET /api/home).
// Les requêtes sont indépendantes de la langue : le routeur choisit name /
// name_en et met en cache le résultat par langue.
// -----------------------------------------------------------------------------

/** Appareils comparés (nom FR canonique, libellé d'affichage facultatif), dans l'ordre éditorial. */
const COMPARE_NAMES = [
  { name: 'Rafale' },
  { name: 'Mirage 2000' },
  { name: 'Eurofighter Typhoon Anglais', label: 'Eurofighter Typhoon' },
  { name: 'Saab JAS 39 Gripen', label: 'Gripen' },
  { name: 'F-15 Eagle' },
  { name: 'F-16 Fighting Falcon' },
  { name: 'F-14 Tomcat' },
  { name: 'F/A-18E Super Hornet' },
  { name: 'F-22 Raptor' },
  { name: 'F-35 Lightning II' },
  { name: 'Su-27' },
  { name: 'MiG-29' },
  { name: 'MiG-31' },
  { name: 'Su-57' },
  { name: 'Chengdu J-10', label: 'J-10' },
  { name: 'Chengdu J-20', label: 'J-20' },
];

/** Appareils du mur de photos (nom FR canonique), dans l'ordre éditorial. */
const WALL_NAMES = [
  'MiG-17', 'MiG-29', 'F-100 Super Sabre', 'F-105 Thunderchief', 'A-4 Skyhawk',
  'A-6 Intruder', 'A-7 Corsair II', 'U-2 Dragon Lady', 'F-117 Nighthawk',
  'F-15 Eagle', 'B-21 Raider', 'Tu-16', 'Tu-160', 'Mirage 5', 'Rafale A',
  'A-1 Skyraider', 'XB-70 Valkyrie', 'V-22 Osprey', 'C-130 Hercules',
  'EF-111 Raven', 'F-35I Adir', 'F-5EM Tiger II', 'Hawker Hunter',
  'Panavia Tornado',
];

const TOP_MANUFACTURERS = 8;

async function loadManufacturers(db) {
  const [top, total] = await Promise.all([
    db.query(`
      SELECT m.name, m.name_en, c.code AS country_code, COUNT(a.id)::int AS count
      FROM manufacturer m
      JOIN airplanes a ON a.id_manufacturer = m.id
      LEFT JOIN countries c ON c.id = m.country_id
      GROUP BY m.id, c.code
      ORDER BY count DESC, m.name ASC
      LIMIT $1
    `, [TOP_MANUFACTURERS]),
    db.query('SELECT COUNT(DISTINCT id_manufacturer)::int AS total FROM airplanes WHERE id_manufacturer IS NOT NULL'),
  ]);
  return { total: total.rows[0].total, top: top.rows };
}

async function loadGenerations(db) {
  return (await db.query(`
      SELECT g.generation::int AS generation, COUNT(a.id)::int AS count
      FROM generation g
      JOIN airplanes a ON a.id_generation = g.id
      WHERE g.generation BETWEEN 1 AND 5
      GROUP BY g.generation
      ORDER BY g.generation ASC
    `)).rows;
}

/** Décennie : même règle que le filtre `decade` de repositories/airplanes.js. */
async function loadDecades(db) {
  return (await db.query(`
      SELECT d.decade::int AS decade, COUNT(a.id)::int AS count
      FROM generate_series(1940, 2020, 10) AS d(decade)
      LEFT JOIN airplanes a
        ON EXTRACT(YEAR FROM COALESCE(a.date_operationel, a.date_first_fly))::int / 10 * 10 = d.decade
      GROUP BY d.decade
      ORDER BY d.decade ASC
    `)).rows;
}

async function loadCompare(db) {
  return (await db.query(`
      SELECT a.id, a.name, a.name_en,
             a.mach_max::float AS mach,
             a.combat_radius::float AS combat_radius,
             ROUND((a.engine_count * COALESCE(a.thrust_wet, a.thrust_dry))::numeric, 1)::float AS thrust_total,
             ROUND((a.mtow / 1000)::numeric, 1)::float AS mtow_t,
             a.service_ceiling::int AS ceiling,
             a.units_built::int AS units_built
      FROM airplanes a
      WHERE a.name = ANY($1::text[])
    `, [COMPARE_NAMES.map((c) => c.name)])).rows;
}

async function loadWall(db) {
  return (await db.query(`
      SELECT a.id, a.name, a.name_en, a.image_url, a.image_credit, a.image_licence
      FROM airplanes a
      WHERE a.name = ANY($1::text[])
        AND a.image_url IS NOT NULL AND a.image_credit IS NOT NULL AND a.image_licence IS NOT NULL
    `, [WALL_NAMES])).rows;
}

async function loadWars(db) {
  return (await db.query(`
      SELECT w.name, w.name_en,
             EXTRACT(YEAR FROM w.date_start)::int AS start_year,
             EXTRACT(YEAR FROM w.date_end)::int AS end_year,
             COUNT(aw.id_airplane)::int AS count
      FROM wars w
      JOIN airplane_wars aw ON aw.id_wars = w.id
      GROUP BY w.id
      ORDER BY start_year ASC NULLS LAST, w.name ASC
    `)).rows;
}

/** Toutes les données brutes de l'accueil, requêtes lancées en parallèle. */
async function loadHome(db) {
  const [manufacturers, generations, decades, compare, wall, wars] = await Promise.all([
    loadManufacturers(db), loadGenerations(db), loadDecades(db),
    loadCompare(db), loadWall(db), loadWars(db),
  ]);
  return { manufacturers, generations, decades, compare, wall, wars };
}

module.exports = { loadHome, COMPARE_NAMES, WALL_NAMES, TOP_MANUFACTURERS };
