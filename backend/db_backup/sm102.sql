-- SIAI-Marchetti SM.102
--
-- Photo : Aeroplano bimotore - Museo scienza tecnologia Milano 08103 dia.jpg
--   licence CC BY-SA 4.0 — SIAI-Marchetti (costruttore)
--   https://commons.wikimedia.org/wiki/File:Aeroplano_bimotore_-_Museo_scienza_tecnologia_Milano_08103_dia.jpg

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
    'SIAI-Marchetti SM.102',
    'SIAI-Marchetti SM.102',
    'SIAI-Marchetti SM.102',
    'SIAI-Marchetti SM.102',
    'Le bimoteur de transport léger sans acheteur à l''export, adopté par l''armée de l''Air italienne',
    'The light twin transport that found no export buyer and was taken up by the Italian Air Force',
    '/assets/airplanes/siai-marchetti-sm102.jpg',
    E'## Genèse\nLe **SM.102** découle du **SM.101**, un monomoteur de transport léger abandonné par **SIAI-Marchetti**. Le constructeur en tire un bimoteur à cabine fermée pour deux hommes d''équipage et huit passagers, pensé comme avion de transport léger.\n\n## Conception\nC''est un monoplan à aile basse cantilever, de construction mixte bois et métal, avec un train classique dont les jambes principales se rétractent. Le prototype, immatriculé I-NDIA, reçoit deux moteurs **Ranger SGV-770C-1B** de 500 ch, un sur chaque bord d''attaque. Il vole le 24 février 1949 à Vergiate.\n\n## Carrière opérationnelle\nPrésenté en Inde puis au Moyen et en Extrême-Orient, l''avion ne décroche aucune commande. SIAI-Marchetti le modifie alors pour répondre à un besoin de l''**Aeronautica Militare** en transport léger : la nouvelle version reçoit deux moteurs en étoile **Pratt & Whitney R-985 Wasp Junior** de 450 ch et vole le 7 avril 1950. Une petite série suit. L''armée de l''Air italienne a exploité vingt et un SM.102 jusqu''en 1959 ; l''appareil croisait à 288 km/h et plafonnait à 6 000 m.\n\n## Place dans l''histoire\nLe SM.102 reste un avion modeste, qui n''a trouvé son marché que chez son armée de l''Air nationale.',
    E'## Genesis\nThe **SM.102** grew out of the **SM.101**, a single-engined light transport abandoned by **SIAI-Marchetti**. The company turned it into a twin-engined aircraft with an enclosed cabin for two crew and eight passengers, intended as a light transport.\n\n## Design\nIt was a low-wing cantilever monoplane of mixed wood and metal construction, with a conventional undercarriage whose main legs retracted. The prototype, registered I-NDIA, was fitted with two 500 hp **Ranger SGV-770C-1B** engines, one on each wing leading edge. It first flew on 24 February 1949 at Vergiate.\n\n## Operational career\nDemonstrated in India and across the Middle and Far East, the aircraft won no orders. SIAI-Marchetti then reworked it to meet an **Aeronautica Militare** requirement for a light transport: the new version had two 450 hp **Pratt & Whitney R-985 Wasp Junior** radial engines and flew on 7 April 1950. A small production run followed. The Italian Air Force operated 21 SM.102s until 1959; the aircraft cruised at 288 km/h and had a ceiling of 6,000 m.\n\n## Place in history\nThe SM.102 remained a modest aircraft that found its market only with its own national air force.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1949-02-24',
    NULL,
    344,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SIAI'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'SIAI-Marchetti SM.102'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SIAI-Marchetti SM.102'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.1,
  wingspan          = 18,
  height            = 3.47,
  wing_area         = 42.5,
  empty_weight      = 3450,
  mtow              = 5050,
  service_ceiling   = 6000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-985 Wasp Junior (450 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **SM.101** : monomoteur de transport léger abandonné, point de départ du SM.102\n- **SM.102 (prototype I-NDIA)** : deux moteurs Ranger SGV-770C-1B de 500 ch, premier vol le 24 février 1949\n- **SM.102 (version militaire)** : deux Pratt & Whitney R-985 Wasp Junior de 450 ch, premier vol le 7 avril 1950, vingt et un exemplaires exploités par l''armée de l''Air italienne',
  variants_en       = E'- **SM.101**: abandoned single-engined light transport, the starting point of the SM.102\n- **SM.102 (I-NDIA prototype)**: two 500 hp Ranger SGV-770C-1B engines, first flight 24 February 1949\n- **SM.102 (military version)**: two 450 hp Pratt & Whitney R-985 Wasp Juniors, first flight 7 April 1950, 21 operated by the Italian Air Force',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/SIAI-Marchetti_SM.102',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'SIAI-Marchetti (costruttore)',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'SIAI-Marchetti SM.102';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SIAI-Marchetti SM.102';
