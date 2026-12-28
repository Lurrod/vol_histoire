-- =============================================================================
-- 010 — Pays utilisateurs
-- =============================================================================
-- Une fiche ne donnait qu'un nombre d'opérateurs : airplane_operators nomme les
-- pays, avec leur statut, leurs années de service et la page qui l'atteste.
-- Table vide ici ; son contenu vient de db_backup/zz_operateurs.sql, à jouer
-- ensuite (après 001, qui déclare les pays).
--
-- Rejouable, additive, compatible avec le code précédent. À jouer en
-- `postgres`, AVANT la fusion du code qui la lit :
--   sudo -u postgres psql -d vol_histoire < 010_pays_utilisateurs.sql
-- =============================================================================

BEGIN;

CREATE TABLE IF NOT EXISTS airplane_operators (
    id_airplane INTEGER NOT NULL REFERENCES airplanes(id) ON DELETE CASCADE,
    id_country INTEGER NOT NULL REFERENCES countries(id) ON DELETE CASCADE,
    status VARCHAR(10) CHECK (status IN ('active', 'retired')),  -- NULL : non établi
    year_start SMALLINT,        -- entrée en service dans ce pays (NULL : inconnue)
    year_end SMALLINT,          -- retrait
    note VARCHAR(120),
    note_en VARCHAR(120),
    source TEXT NOT NULL,       -- page qui atteste la ligne
    PRIMARY KEY (id_airplane, id_country),
    CONSTRAINT chk_airplane_operators_annees CHECK (year_end IS NULL OR year_start IS NULL OR year_end >= year_start)
);

CREATE INDEX IF NOT EXISTS idx_airplane_operators_country ON airplane_operators (id_country);

GRANT SELECT, INSERT, UPDATE, DELETE ON airplane_operators TO vol_user;

INSERT INTO schema_migrations (name) VALUES
  ('010_pays_utilisateurs')
ON CONFLICT (name) DO NOTHING;

COMMIT;
