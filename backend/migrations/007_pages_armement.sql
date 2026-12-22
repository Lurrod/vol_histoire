-- =============================================================================
-- 007 — Pages armement
-- =============================================================================
-- Une page par arme : catégorie, pays, concepteur, mise en service, chiffres,
-- texte (FR/EN) et sources. Colonnes vides ici ; le contenu et les liaisons
-- appareil-arme vérifiées viennent de db_backup/zz_armement.sql, à jouer
-- ensuite. Une arme sans texte n'a pas de page.
--
-- Rejouable, additive, compatible avec le code précédent. À jouer en
-- `postgres`, AVANT la fusion du code qui lit ces colonnes :
--   sudo -u postgres psql -d vol_histoire < 007_pages_armement.sql
-- =============================================================================

BEGIN;

ALTER TABLE armement ADD COLUMN IF NOT EXISTS category     VARCHAR(20);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS country_id   INTEGER REFERENCES countries(id) ON DELETE SET NULL;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS maker        TEXT;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS service_year SMALLINT;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS mass_kg      NUMERIC(8,2);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS range_km     NUMERIC(8,2);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS caliber_mm   NUMERIC(6,2);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS fire_rate    INTEGER;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS history      TEXT;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS history_en   TEXT;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS sources      TEXT;

INSERT INTO schema_migrations (name) VALUES
  ('007_pages_armement')
ON CONFLICT (name) DO NOTHING;

COMMIT;
