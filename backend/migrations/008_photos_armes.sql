-- =============================================================================
-- 008 — Photos des armes
-- =============================================================================
-- Photo de chaque arme : adresse (/assets/weapons/…), dimensions, auteur,
-- licence et page d'origine. Colonnes vides ici ; leur contenu vient de
-- db_backup/zz_armement.sql, à jouer ensuite. Sans photo conforme, NULL.
--
-- Rejouable, additive, compatible avec le code précédent. À jouer en
-- `postgres`, AVANT la fusion du code qui lit ces colonnes :
--   sudo -u postgres psql -d vol_histoire < 008_photos_armes.sql
-- =============================================================================

BEGIN;

ALTER TABLE armement ADD COLUMN IF NOT EXISTS image_url     VARCHAR(255);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS image_credit  VARCHAR(255);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS image_licence VARCHAR(100);
ALTER TABLE armement ADD COLUMN IF NOT EXISTS image_source  TEXT;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS image_width   SMALLINT;
ALTER TABLE armement ADD COLUMN IF NOT EXISTS image_height  SMALLINT;

INSERT INTO schema_migrations (name) VALUES
  ('008_photos_armes')
ON CONFLICT (name) DO NOTHING;

COMMIT;
