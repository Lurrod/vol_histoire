-- Piaggio P.150
--
-- Photo : Piaggio P.150.jpg
--   licence Public domain — Uncredited
--   https://commons.wikimedia.org/wiki/File:Piaggio_P.150.jpg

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
    'Piaggio P.150',
    'Piaggio P.150',
    'Piaggio P.150',
    'Piaggio P.150',
    'Entraîneur italien à moteur Wasp, candidat malheureux au remplacement du T-6',
    'Italian trainer with a Wasp engine, an unsuccessful candidate to replace the T-6',
    '/assets/airplanes/piaggio-p150.jpg',
    E'## Genèse\nLe **Piaggio P.150** est conçu et construit pour répondre à une demande de l''armée de l''air italienne : remplacer le **North American T-6**. Il se présente face à deux concurrents, le **Fiat G.49** et le **Macchi M.B.323**. Son premier vol date de 1952.\n\n## Conception\nC''est un monoplan monomoteur métallique à aile basse cantilever, avec un train à roulette de queue escamotable et à voie large. Le pilote et l''instructeur sont assis en tandem sous une verrière unique. L''armement d''entraînement se limite à une mitrailleuse dans l''aile gauche. Le moteur d''origine est un **Pratt & Whitney Wasp** à étoile de 600 ch, remplacé plus tard par un **Alvis Leonides**.\n\n## Essais\nL''Aeronautica Militare exploite l''unique exemplaire pour évaluation de 1952 à 1954. L''appareil atteint 350 km/h et franchit 1 400 km, avec une autonomie de 4 h 30.\n\n## Place dans l''histoire\nLe P.150 n''est pas retenu et n''entre pas en production. Pour Piaggio, il demeure une tentative sans suite sur le marché de l''entraînement militaire.',
    E'## Genesis\nThe **Piaggio P.150** was designed and built to meet an Italian air force requirement: to replace the **North American T-6**. It competed against two rivals, the **Fiat G.49** and the **Macchi M.B.323**. It first flew in 1952.\n\n## Design\nIt is an all-metal single-engine low-wing cantilever monoplane with a wide-track retractable tailwheel undercarriage. Pilot and instructor sit in tandem under a single canopy. Training armament was limited to one machine gun in the port wing. The original engine was a 600 hp **Pratt & Whitney Wasp** radial, later replaced by an **Alvis Leonides**.\n\n## Testing\nThe Aeronautica Militare operated the single example for evaluation from 1952 to 1954. The aircraft reached 350 km/h and covered 1,400 km, with an endurance of 4 h 30.\n\n## Place in history\nThe P.150 was not selected and never entered production. For Piaggio it remained a one-off attempt on the military trainer market.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1952-01-01',
    NULL,
    350,
    1400,
    (SELECT id FROM manufacturer WHERE code = 'PIA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Piaggio P.150'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.25,
  wingspan          = 12.9,
  height            = 2.8,
  wing_area         = 25.2,
  empty_weight      = 1940,
  mtow              = 2540,
  service_ceiling   = 7300,
  climb_rate        = 7.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1340-S3H1 Wasp (600 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **P.150 à moteur Wasp** : version initiale, Pratt & Whitney R-1340 de 600 ch\n- **P.150 à moteur Leonides** : le même appareil reçoit ensuite un moteur Alvis Leonides',
  variants_en       = E'- **P.150 with Wasp engine**: initial version, 600 hp Pratt & Whitney R-1340\n- **P.150 with Leonides engine**: the same aircraft later received an Alvis Leonides engine',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Piaggio_P.150',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Piaggio_P.150',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Piaggio P.150';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Piaggio P.150';
