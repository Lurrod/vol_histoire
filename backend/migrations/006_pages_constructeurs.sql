-- =============================================================================
-- 006 — Pages constructeurs
-- =============================================================================
-- Histoire des constructeurs : années de création et de fin, lieu, devenir,
-- texte (FR/EN) et sources. Colonnes vides ici ; le contenu vient de
-- db_backup/zz_constructeurs.sql, à jouer ensuite. Un constructeur sans
-- texte n'a pas de page.
--
-- Rejouable, additive, compatible avec le code précédent. À jouer en
-- `postgres`, AVANT la fusion du code qui lit ces colonnes :
--   sudo -u postgres psql -d vol_histoire < 006_pages_constructeurs.sql
-- =============================================================================

BEGIN;

ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS founded    SMALLINT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS ended      SMALLINT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS place      TEXT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS place_en   TEXT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS fate       TEXT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS fate_en    TEXT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS history    TEXT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS history_en TEXT;
ALTER TABLE manufacturer ADD COLUMN IF NOT EXISTS sources    TEXT;

INSERT INTO schema_migrations (name) VALUES
  ('006_pages_constructeurs')
ON CONFLICT (name) DO NOTHING;

COMMIT;
