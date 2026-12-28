-- =============================================================================
-- 009 — Recherche du hangar : désignations sans tiret, accents facultatifs
-- =============================================================================
-- « F16 », « B52 » ou « Algerie » ne trouvaient rien : le parseur de PostgreSQL
-- découpe « F-16 » autrement que « F16 » et tient compte des accents. Une
-- nouvelle colonne générée, search_index, est calculée sur un texte normalisé
-- par search_fold(), que le code applique aussi à la saisie (utils/search.js).
--
-- Additive : l'ancienne colonne search_vector reste en place, l'ancien code
-- continue donc de chercher jusqu'au déploiement et après un retour arrière.
-- Elle n'existe plus sur une installation neuve ; la retirer ici par une
-- migration ultérieure, une fois cette version en production.
--
-- Rejouable. Une règle de search_fold() modifiée plus tard ne recalcule pas les
-- lignes déjà écrites : il faudra une migration qui recrée la colonne.
-- À jouer en `postgres`, AVANT la fusion du code qui l'attend :
--   sudo -u postgres psql -d vol_histoire < 009_recherche.sql
-- =============================================================================

BEGIN;

-- Forme indexée d'un texte, commune à la fiche et à la saisie du visiteur :
-- minuscules sans accent, ponctuation remplacée par une espace, chiffres séparés
-- des lettres. « F-16 », « F16 » et « f 16 » donnent « f 16 », « Algérie » donne
-- « algerie », « F/A-18 » donne « f 18 ». Copie exacte de foldText()
-- (backend/utils/search.js) : les deux se modifient ensemble.
CREATE OR REPLACE FUNCTION search_fold(t text) RETURNS text
LANGUAGE sql IMMUTABLE PARALLEL SAFE AS $$
  SELECT btrim(
    regexp_replace(regexp_replace(regexp_replace(regexp_replace(
      lower(replace(replace(replace(replace(replace(translate(
        regexp_replace(normalize(t, NFD), '[\u0300-\u036f]', '', 'g'),
        'ıŁłØøĐđÐð', 'iLlOoDdDd'),
        'Œ', 'oe'), 'œ', 'oe'), 'Æ', 'ae'), 'æ', 'ae'), 'ß', 'ss')),
      '[\u0001-\u002f\u003a-\u0060\u007b-\u00bf\u00d7\u00f7\u2000-\u206f]+', ' ', 'g'),
      '\mf ?a ?(?=[0-9]{2})', 'f ', 'g'),
      '([a-z])([0-9])', '\1 \2', 'g'),
      '([0-9])([a-z])', '\1 \2', 'g'))
$$;

ALTER TABLE airplanes
  ADD COLUMN IF NOT EXISTS search_index tsvector
  GENERATED ALWAYS AS (
    setweight(to_tsvector('simple', search_fold(coalesce(name, ''))), 'A') ||
    setweight(to_tsvector('simple', search_fold(coalesce(name_en, ''))), 'A') ||
    setweight(to_tsvector('simple', search_fold(coalesce(complete_name, ''))), 'B') ||
    setweight(to_tsvector('simple', search_fold(coalesce(complete_name_en, ''))), 'B') ||
    setweight(to_tsvector('simple', search_fold(coalesce(little_description, ''))), 'C') ||
    setweight(to_tsvector('simple', search_fold(coalesce(little_description_en, ''))), 'C') ||
    setweight(to_tsvector('simple', search_fold(coalesce(description, ''))), 'D') ||
    setweight(to_tsvector('simple', search_fold(coalesce(description_en, ''))), 'D')
  ) STORED;
CREATE INDEX IF NOT EXISTS idx_airplanes_search_index ON airplanes USING GIN (search_index);

INSERT INTO schema_migrations (name) VALUES
  ('009_recherche')
ON CONFLICT (name) DO NOTHING;

COMMIT;
