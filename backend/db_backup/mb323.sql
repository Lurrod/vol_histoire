-- Macchi M.B.323
--
-- Photo : AerMacchi MB 323.jpg
--   licence Public domain — Unknown authorUnknown author
--   https://commons.wikimedia.org/wiki/File:AerMacchi_MB_323.jpg

-- Insertion dans airplanes
INSERT INTO airplanes (
    name,
    name_en,
    complete_name,
    complete_name_en,
    little_description,
    little_description_en,
    image_url,
    description,
    description_en,
    country_id,
    date_concept,
    date_first_fly,
    date_operationel,
    max_speed,
    max_range,
    id_manufacturer,
    id_generation,
    type,
    status,
    status_en
) VALUES (
    'Macchi M.B.323',
    'Macchi M.B.323',
    'Macchi M.B.323',
    'Macchi M.B.323',
    'Entraîneur de base italien à moteur Wasp, battu par le Fiat G.49 pour remplacer le T-6',
    'Italian basic trainer with a Wasp engine, beaten by the Fiat G.49 to replace the T-6',
    '/assets/airplanes/macchi-mb323.jpg',
    E'## Genèse\nAprès la guerre, l''armée de l''air italienne cherche un entraîneur pour remplacer le **North American T-6**. **Macchi** propose le **M.B.323**, conçu comme avion d''entraînement de base pour compléter le M.416 au service de l''Aeronautica Militare. Il vole pour la première fois en 1952, face à deux concurrents, le **Fiat G.49** et le **Piaggio P.150**.\n\n## Conception\nC''est un monoplan monomoteur à aile basse cantilever, mû par un moteur en étoile **Pratt & Whitney Wasp** monté dans le nez. Son train classique à roulette de queue est escamotable. L''élève et l''instructeur prennent place en tandem dans deux cockpits couverts par une verrière coulissante d''une seule pièce. Une mitrailleuse de 7,9 mm dans l''aile gauche et des râteliers pour bombes d''exercice permettent l''entraînement au tir.\n\n## Essais\nL''appareil est évalué contre le Fiat G.49, que l''armée de l''air lui préfère. Aucune commande n''est passée. Les sources divergent sur le nombre d''exemplaires : un seul prototype selon certaines, deux appareils exploités par l''Aeronautica Militare pour l''évaluation selon d''autres.\n\n## Place dans l''histoire\nLe M.B.323 n''entre pas en production : le G.49 l''emporte. Un exemplaire est exposé au musée de l''Aeronautica Militare.',
    E'## Genesis\nAfter the war the Italian air force looked for a trainer to replace the **North American T-6**. **Macchi** offered the **M.B.323**, designed as a basic trainer to complement the M.416 in Aeronautica Militare service. It first flew in 1952, up against two rivals, the **Fiat G.49** and the **Piaggio P.150**.\n\n## Design\nIt is a single-engine, low-wing cantilever monoplane powered by a nose-mounted **Pratt & Whitney Wasp** radial engine. Its conventional tailwheel undercarriage retracts. Student and instructor sit in tandem in two cockpits covered by a one-piece sliding canopy. A 7.9 mm machine gun in the port wing and racks for practice bombs allow gunnery training.\n\n## Testing\nThe aircraft was evaluated against the Fiat G.49, which the air force preferred. No order was placed. The sources diverge on the number built: a single prototype according to some, two aircraft operated by the Aeronautica Militare for evaluation according to others.\n\n## Place in history\nThe M.B.323 did not enter production: the G.49 won. One example is displayed at the Aeronautica Militare museum.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1952-01-01',
    NULL,
    374,
    1080,
    (SELECT id FROM manufacturer WHERE code = 'MAC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Macchi M.B.323'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.8,
  wingspan          = 12.4,
  height            = 4.04,
  wing_area         = 22.0,
  empty_weight      = 1690,
  mtow              = 2250,
  service_ceiling   = 7500,
  climb_rate        = 8.2,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1340-AN-1 Wasp (610 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = '- **M.B.323** : seule version, un ou deux exemplaires d''évaluation selon les sources',
  variants_en       = '- **M.B.323**: only version, one or two evaluation aircraft depending on the source',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Macchi_M.B.323',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Macchi_M.B.323',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Macchi M.B.323';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Macchi M.B.323';
