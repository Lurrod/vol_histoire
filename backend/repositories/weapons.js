'use strict';

// -----------------------------------------------------------------------------
// Accès aux données — pages armement (table armement).
// Une arme a une page si elle a un texte (zz_armement.sql) et au moins un
// appareil porteur au catalogue.
// -----------------------------------------------------------------------------

/**
 * Armes qui ont une page, avec leurs chiffres et leur nombre de porteurs par
 * décennie de premier vol (à défaut, de mise en service) : { "1950": 4, … }.
 */
async function listWithPages(db) {
  const { rows } = await db.query(`
    WITH carriers AS (
      SELECT aa.id_armement,
             (EXTRACT(YEAR FROM COALESCE(a.date_first_fly, a.date_operationel))::int / 10) * 10 AS decade
      FROM airplane_armement aa JOIN airplanes a ON a.id = aa.id_airplane
    ), decades AS (
      SELECT id_armement, decade, COUNT(*)::int AS n FROM carriers GROUP BY id_armement, decade
    ), totals AS (
      SELECT id_armement, SUM(n)::int AS count,
             COALESCE(jsonb_object_agg(decade::text, n) FILTER (WHERE decade IS NOT NULL), '{}'::jsonb) AS decades
      FROM decades GROUP BY id_armement
    )
    SELECT r.id, r.name, r.name_en, r.category, r.maker, r.service_year,
           r.mass_kg::float8 AS mass_kg, r.range_km::float8 AS range_km,
           r.caliber_mm::float8 AS caliber_mm, r.fire_rate, r.image_url,
           c.name AS country_name, c.name_en AS country_name_en,
           t.count, t.decades
    FROM armement r
    JOIN totals t ON t.id_armement = r.id
    LEFT JOIN countries c ON c.id = r.country_id
    WHERE r.history IS NOT NULL
    ORDER BY t.count DESC, r.name ASC
  `);
  return rows;
}

/** Texte de la page : récit, sources (une URL par ligne) et provenance de la photo. */
async function findContent(db, id) {
  const { rows } = await db.query(`
    SELECT history, history_en, sources, image_credit, image_licence, image_source,
           image_width, image_height
    FROM armement WHERE id = $1`, [id]);
  return rows[0] || null;
}

/** Appareils porteurs, du premier vol le plus ancien au plus récent. */
async function findAirplanes(db, id) {
  const { rows } = await db.query(`
    SELECT a.id, a.name, a.name_en, a.image_url, a.date_first_fly, a.date_operationel,
           t.name AS type_name, t.name_en AS type_name_en
    FROM airplane_armement aa
    JOIN airplanes a ON a.id = aa.id_airplane
    LEFT JOIN type t ON t.id = a.type
    WHERE aa.id_armement = $1
    ORDER BY COALESCE(a.date_first_fly, a.date_operationel) ASC NULLS LAST, a.name ASC
  `, [id]);
  return rows;
}

/** Noms des armes qui ont une page (sitemap, llms.txt). */
async function listPageNames(db) {
  const result = await db.query(`
    SELECT r.name, COUNT(aa.id_airplane)::int AS count
    FROM armement r JOIN airplane_armement aa ON aa.id_armement = r.id
    WHERE r.history IS NOT NULL
    GROUP BY r.id, r.name
    ORDER BY r.name ASC
  `);
  return (result && result.rows) || [];
}

module.exports = { listWithPages, findContent, findAirplanes, listPageNames };
