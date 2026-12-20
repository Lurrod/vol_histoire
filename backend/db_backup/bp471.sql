-- Breda-Pittoni BP.471
--
-- Photo : Breda Pittoni B P 471 I-BIPI.jpg
--   licence Public domain — Unknown authorUnknown author
--   https://commons.wikimedia.org/wiki/File:Breda_Pittoni_B_P_471_I-BIPI.jpg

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
    'Breda-Pittoni BP.471',
    'Breda-Pittoni BP.471',
    'Breda-Pittoni BP.471',
    'Breda-Pittoni BP.471',
    'Bimoteur de transport italien à ailes en mouette inversée, exemplaire unique devenu avion d''état-major',
    'Italian twin-engine transport with inverted-gull wings, a one-off that became a staff transport',
    '/assets/airplanes/breda-pittoni-bp471.jpg',
    E'## Genèse\nPour reprendre pied dans la construction aéronautique après la guerre, **Breda** charge Mario Pittoni de concevoir un transport moyen bimoteur, le **BP.471**. L''entreprise imagine de multiples emplois : avion de ligne civil, cargo, entraîneur de navigation militaire ou appareil utilitaire.\n\n## Conception\nLe BP.471 est un monoplan bimoteur entièrement métallique, à revêtement travaillant, avec un train tricycle escamotable. Ses ailes sont en mouette inversée, une formule qui permet des jambes de train principales courtes et légères. Deux moteurs en étoile **Pratt & Whitney Twin Wasp** de 1 200 ch l''entraînent, et la cabine accueille 18 passagers ou du fret.\n\n## Essais\nLe prototype vole pour la première fois en 1950, immatriculé I-BIPI. Il atteint 473 km/h pour une distance franchissable de 2 000 km. Aucun client ne se manifeste.\n\n## Place dans l''histoire\nFaute d''acheteurs, l''exemplaire unique est exploité par le ministère italien de l''Air comme avion de transport d''état-major, jusqu''en 1954. Le BP.471 marque ainsi le retour de Breda à l''aéronautique, mais sans suite industrielle.',
    E'## Genesis\nTo get back into aircraft manufacturing after the war, **Breda** commissioned Mario Pittoni to design a twin-engine medium transport, the **BP.471**. The company imagined many uses: civil airliner, freighter, military navigation trainer or utility aircraft.\n\n## Design\nThe BP.471 is an all-metal twin-engine monoplane of stressed-skin construction with a retractable tricycle undercarriage. Its wings are of inverted-gull configuration, which allows short, light main landing-gear legs. It is powered by two 1,200 hp **Pratt & Whitney Twin Wasp** radial engines, and the cabin holds 18 passengers or freight.\n\n## Testing\nThe prototype first flew in 1950, registered I-BIPI. It reached 473 km/h with a range of 2,000 km. No customer came forward.\n\n## Place in history\nFor want of buyers, the one-off aircraft was operated by the Italian Air Ministry as a staff transport, until 1954. The BP.471 thus marks Breda''s return to aviation, but without industrial sequel.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1950-01-01',
    NULL,
    473,
    2000,
    (SELECT id FROM manufacturer WHERE code = 'BRED'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Breda-Pittoni BP.471'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Breda-Pittoni BP.471'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 17.5,
  wingspan          = 23.0,
  height            = 5.75,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 10000,
  service_ceiling   = 7500,
  climb_rate        = 6.9,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1830-92 Twin Wasp (1 200 ch)',
  engine_count      = 2,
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
  variants          = '- **B.P.471** : exemplaire unique, immatriculé I-BIPI, proposé en transport civil, cargo, entraîneur de navigation ou avion utilitaire',
  variants_en       = '- **B.P.471**: the only example, registered I-BIPI, offered as civil airliner, freighter, navigation trainer or utility transport',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Breda-Pittoni_BP.471',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Breda-Pittoni BP.471';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Breda-Pittoni BP.471';
