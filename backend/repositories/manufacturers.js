'use strict';

// -----------------------------------------------------------------------------
// Accès aux données — pages constructeurs (table manufacturer).
// Un constructeur a une page s'il a une histoire (zz_constructeurs.sql) et au
// moins un appareil au catalogue.
// -----------------------------------------------------------------------------

/**
 * Constructeurs qui ont une page, avec leur nombre d'appareils par décennie de
 * premier vol (à défaut, de mise en service) : { "1950": 4, … }.
 */
async function listWithPages(db) {
  const { rows } = await db.query(`
    WITH models AS (
      SELECT id_manufacturer,
             (EXTRACT(YEAR FROM COALESCE(date_first_fly, date_operationel))::int / 10) * 10 AS decade
      FROM airplanes
      WHERE id_manufacturer IS NOT NULL
    ), decades AS (
      SELECT id_manufacturer, decade, COUNT(*)::int AS n FROM models GROUP BY id_manufacturer, decade
    ), totals AS (
      SELECT id_manufacturer, SUM(n)::int AS count,
             COALESCE(jsonb_object_agg(decade::text, n) FILTER (WHERE decade IS NOT NULL), '{}'::jsonb) AS decades
      FROM decades GROUP BY id_manufacturer
    )
    SELECT m.id, m.code, m.name, m.name_en, m.founded, m.ended,
           c.name AS country_name, c.name_en AS country_name_en,
           t.count, t.decades
    FROM manufacturer m
    JOIN totals t ON t.id_manufacturer = m.id
    LEFT JOIN countries c ON c.id = m.country_id
    WHERE m.history IS NOT NULL
    ORDER BY t.count DESC, m.name ASC
  `);
  return rows;
}

/** Texte de la page : lieu, devenir, histoire, sources (une URL par ligne). */
async function findContent(db, id) {
  const { rows } = await db.query(`
    SELECT place, place_en, fate, fate_en, history, history_en, sources
    FROM manufacturer WHERE id = $1
  `, [id]);
  return rows[0] || null;
}

/** Appareils du constructeur, du premier vol le plus ancien au plus récent. */
async function findAirplanes(db, id) {
  const { rows } = await db.query(`
    SELECT a.id, a.name, a.name_en, a.image_url, a.date_first_fly, a.date_operationel,
           a.max_speed, a.service_ceiling, a.units_built,
           t.name AS type_name, t.name_en AS type_name_en
    FROM airplanes a
    LEFT JOIN type t ON t.id = a.type
    WHERE a.id_manufacturer = $1
    ORDER BY COALESCE(a.date_first_fly, a.date_operationel) ASC NULLS LAST, a.name ASC
  `, [id]);
  return rows;
}

/** Noms des constructeurs qui ont une page (sitemap, llms.txt). */
async function listPageNames(db) {
  const result = await db.query(`
    SELECT m.name, COUNT(a.id)::int AS count
    FROM manufacturer m JOIN airplanes a ON a.id_manufacturer = m.id
    WHERE m.history IS NOT NULL
    GROUP BY m.id, m.name
    ORDER BY m.name ASC
  `);
  return (result && result.rows) || [];
}

module.exports = { listWithPages, findContent, findAirplanes, listPageNames };
