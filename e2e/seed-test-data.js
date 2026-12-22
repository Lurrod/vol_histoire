#!/usr/bin/env node
/**
 * Seed des données de référence + avions pour les E2E.
 * Insère un jeu minimal mais complet : countries, manufacturers, generations,
 * types, et 5 avions avec relations.
 *
 * Usage : node e2e/seed-test-data.js
 * Idempotent : utilise ON CONFLICT DO NOTHING.
 *
 * SÉCURITÉ : refus catégorique en production. Insérer des avions de test
 * dans la vraie BD est inacceptable.
 */

(function refuseInProduction() {
  const env = (process.env.NODE_ENV || '').toLowerCase();
  if (env === 'production' || env === 'prod' || process.env.VOL_HISTOIRE_PROD === '1') {
    console.error('REFUS : seed-test-data.js ne doit jamais tourner en production.');
    console.error('NODE_ENV =', JSON.stringify(process.env.NODE_ENV));
    process.exit(1);
  }
  if (env !== 'test') {
    console.error('NODE_ENV doit être "test". Actuel :', JSON.stringify(process.env.NODE_ENV));
    process.exit(1);
  }
})();

const path = require('path');
const Module = require('module');
const backendNodeModules = path.join(__dirname, '../backend/node_modules');
Module.globalPaths.push(backendNodeModules);

// dotenv optionnel : en CI les variables sont injectées via l'env du job.
// Résolution explicite depuis backend/node_modules — un require('dotenv') nu
// échoue depuis e2e/ (aucun dotenv local), le catch avalait l'échec et le seed
// partait sans mot de passe : « client password must be a string ».
try {
  require(path.join(backendNodeModules, 'dotenv')).config({ path: path.join(__dirname, '../backend/.env') });
} catch {
  // dotenv non disponible — on suppose que les env vars sont déjà définies
}
const { Pool } = require(path.join(backendNodeModules, 'pg'));

const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port: process.env.DB_PORT,
});

async function seedReferentials() {
  // ── Countries ──────────────────────────────────────────────
  await pool.query(`
    INSERT INTO countries (id, name, code) VALUES
      (1, 'France',         'FRA'),
      (2, 'United States',  'USA'),
      (3, 'Russia',         'RUS'),
      (4, 'United Kingdom', 'GBR'),
      (5, 'China',          'CHN')
    ON CONFLICT (id) DO NOTHING
  `);
  await pool.query("SELECT setval('countries_id_seq', GREATEST((SELECT MAX(id) FROM countries), 1))");

  // ── Manufacturers ──────────────────────────────────────────
  await pool.query(`
    INSERT INTO manufacturer (id, name, country_id, code) VALUES
      (1, 'Dassault Aviation', 1, 'DAS'),
      (2, 'Lockheed Martin',   2, 'LMT'),
      (3, 'Boeing',            2, 'BOE'),
      (4, 'Sukhoi',            3, 'SUK'),
      (5, 'BAE Systems',       4, 'BAE')
    ON CONFLICT (id) DO NOTHING
  `);
  await pool.query("SELECT setval('manufacturer_id_seq', GREATEST((SELECT MAX(id) FROM manufacturer), 1))");

  // ── Generations ────────────────────────────────────────────
  await pool.query(`
    INSERT INTO generation (id, generation, description) VALUES
      (1, 1, '1ère génération — premiers jets'),
      (2, 2, '2e génération — supersoniques'),
      (3, 3, '3e génération — multirôle naissant'),
      (4, 4, '4e génération — fly-by-wire'),
      (5, 5, '5e génération — furtivité')
    ON CONFLICT (id) DO NOTHING
  `);
  await pool.query("SELECT setval('generation_id_seq', GREATEST((SELECT MAX(id) FROM generation), 1))");

  // ── Types ──────────────────────────────────────────────────
  await pool.query(`
    INSERT INTO type (id, name, description) VALUES
      (1, 'Chasseur',     'Avion de chasse air-air'),
      (2, 'Multirôle',    'Air-air et air-sol'),
      (3, 'Bombardier',   'Frappes air-sol stratégiques'),
      (4, 'Intercepteur', 'Interception haute altitude')
    ON CONFLICT (id) DO NOTHING
  `);
  await pool.query("SELECT setval('type_id_seq', GREATEST((SELECT MAX(id) FROM type), 1))");
}

async function seedAirplanes() {
  // image_url pointe sur des assets locaux versionnés (et leurs jumeaux
  // .webp / .avif, exigés par VH.shared.picture qui remplit les <source>).
  // Surtout pas un service d'images distant : la CSP de production ne liste
  // que 'self' en img-src, le navigateur refuserait de charger la photo et
  // details.spec.js « l'image hero est chargée » échouerait en CI.
  await pool.query(`
    INSERT INTO airplanes (
      id, name, complete_name, little_description, image_url, description,
      country_id, date_concept, date_first_fly, date_operationel,
      max_speed, max_range, id_manufacturer, id_generation, type, status, empty_weight
    ) VALUES
      (1, 'Rafale', 'Dassault Rafale', 'Multirôle français',
       '/assets/airplanes/rafale.jpg', 'Chasseur multirôle français de 4ème génération.',
       1, '1986-01-01', '1986-07-04', '2001-06-18',
       1.8, 3700, 1, 4, 2, 'En service', 9500),

      (2, 'F-22 Raptor', 'Lockheed Martin F-22 Raptor', 'Furtif américain',
       '/assets/airplanes/f22-raptor.jpg', 'Premier chasseur de 5e génération.',
       2, '1981-01-01', '1997-09-07', '2005-12-15',
       2.25, 2960, 2, 5, 1, 'En service', 19700),

      (3, 'Su-27', 'Sukhoi Su-27', 'Chasseur soviétique',
       '/assets/airplanes/su27.jpg', 'Chasseur de supériorité aérienne soviétique.',
       3, '1969-01-01', '1977-05-20', '1985-01-01',
       2.35, 3530, 4, 4, 1, 'En service', 16380),

      (4, 'Mirage 2000', 'Dassault Mirage 2000', 'Multirôle français 4e gen',
       '/assets/airplanes/mirage2000.jpg', 'Multirôle français de 4ème génération.',
       1, '1972-01-01', '1978-03-10', '1984-07-02',
       2.2, 1550, 1, 4, 2, 'En service', 7500),

      (5, 'F-35 Lightning II', 'Lockheed Martin F-35 Lightning II', 'Furtif multirôle',
       '/assets/airplanes/f35-lightning-2.jpg', 'Multirôle furtif américain de 5ème génération.',
       2, '1992-01-01', '2006-12-15', '2015-07-31',
       1.6, 2220, 2, 5, 2, 'En service', 13290)
    ON CONFLICT (id) DO NOTHING
  `);
  await pool.query("SELECT setval('airplanes_id_seq', GREATEST((SELECT MAX(id) FROM airplanes), 1))");
}

async function seedRelations() {
  // ── Relations airplane_armement / airplane_tech / airplane_missions ───
  // Au moins id=1 (Rafale) doit avoir ≥1 item par colonne pour que les tests
  // E2E de la section capabilities passent (details.spec.js).
  // INSERT ... SELECT tolérant : si la ref name n'existe pas en db.sql, skip.
  const armRes = await pool.query(`
    INSERT INTO airplane_armement (id_airplane, id_armement)
    SELECT 1, id FROM armement WHERE name IN ('DEFA 554', 'MICA IR', 'MICA EM', 'Meteor', 'SCALP EG', 'AASM Hammer')
    ON CONFLICT DO NOTHING
  `);
  const techRes = await pool.query(`
    INSERT INTO airplane_tech (id_airplane, id_tech)
    SELECT 1, id FROM tech WHERE name IN ('Aile delta', 'Commande de vol électrique (fly-by-wire)', 'Aile delta-canard')
    ON CONFLICT DO NOTHING
  `);
  const missRes = await pool.query(`
    INSERT INTO airplane_missions (id_airplane, id_mission)
    SELECT 1, id FROM missions WHERE name IN ('Supériorité aérienne', 'Interception', 'Frappe stratégique')
    ON CONFLICT DO NOTHING
  `);
  // Conflits : de quoi peupler /conflits et le filtre « Conflit » du hangar
  // (conflicts.spec.js). Rafale en Libye, Mirage 2000 au Golfe, comme au catalogue.
  const warRes = await pool.query(`
    INSERT INTO airplane_wars (id_airplane, id_wars)
    SELECT a.id, w.id FROM (VALUES (1, 'Intervention en Libye'), (4, 'Guerre du Golfe'), (4, 'Intervention en Libye')) AS v(id, war)
    JOIN airplanes a ON a.id = v.id JOIN wars w ON w.name = v.war
    ON CONFLICT DO NOTHING
  `);
  console.log(`Relations id=1 : armement=${armRes.rowCount} tech=${techRes.rowCount} missions=${missRes.rowCount} conflits=${warRes.rowCount}`);
}

async function seed() {
  await seedReferentials();
  await seedAirplanes();
  await seedRelations();

  // ── Compteurs ──────────────────────────────────────────────
  const counts = await pool.query(`
    SELECT
      (SELECT COUNT(*) FROM countries)    AS countries,
      (SELECT COUNT(*) FROM manufacturer) AS manufacturers,
      (SELECT COUNT(*) FROM generation)   AS generations,
      (SELECT COUNT(*) FROM type)         AS types,
      (SELECT COUNT(*) FROM airplanes)    AS airplanes
  `);
  const r = counts.rows[0];
  console.log(`Seed donnees OK : ${r.countries} pays, ${r.manufacturers} constructeurs, ${r.generations} generations, ${r.types} types, ${r.airplanes} avions`);
}

seed()
  .then(() => { console.log('Seed donnees termine.'); process.exit(0); })
  .catch((err) => { console.error('Erreur seed donnees:', err.message); process.exit(1); })
  .finally(() => pool.end());
