-- IAR-814 (MR-2)
--
-- Photo : IAR 814.png
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:IAR_814.png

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
    'IAR-814',
    'IAR-814',
    'IAR-814 (MR-2)',
    'IAR-814 (MR-2)',
    'Premier bimoteur entièrement conçu et construit en Roumanie, recordman de distance en 1961',
    'The first twin-engined aircraft wholly designed and built in Romania, a distance record holder in 1961',
    '/assets/airplanes/iar-814.jpg',
    E'## Genèse\nAu début des années 1950, la Roumanie construit son premier bimoteur national. L''**IAR-814**, aussi appelé **MR-2**, est le premier bimoteur entièrement conçu et construit en Roumanie. Dessiné à l''origine par **Radu Manicatide**, il est mis au point par l''**URMV-3** de l''Industria Aeronautică Română comme avion d''entraînement, avec un emploi possible en transport.\n\n## Conception\nL''IAR-814 est un monoplan à aile basse de construction mixte, à trois places. Il est mû par deux moteurs en ligne inversés **Walter Minor 6-III** de 160 ch chacun, entraînant des hélices bipales à pas variable. Son train classique rentre dans l''arrière des nacelles moteurs, et il emporte des instruments de vol sans visibilité et des radios, ce qui en fait une école de pilotage de bimoteur.\n\n## Carrière opérationnelle\nDeux prototypes et huit appareils de série sont construits, immatriculés de YR-MRA à YR-MRJ. Conçu pour les longues distances, l''IAR-814 établit un record du monde de distance de la classe C-1d les 14 et 15 octobre 1961, avec Octavian Băcunu et Vladimir Viscun aux commandes : 4 462,87 km en 20 h 41 sur un circuit Băneasa-Alexeni-Strejnic-Băneasa, à 216 km/h de moyenne. Les sources consultées ne disent rien de son emploi dans les écoles militaires.\n\n## Place dans l''histoire\nL''IAR-814 n''a pas fait de grande carrière, mais il marque une étape pour l''industrie roumaine : celle des bimoteurs conçus et construits sur place. Son record de 1961, 4 462 km en plus de vingt heures de vol, montre l''endurance de la cellule.',
    E'## Genesis\nIn the early 1950s Romania built its first national twin-engined aircraft. The **IAR-814**, also known as the **MR-2**, was the first twin-engined aircraft wholly designed and built in Romania. Originally drawn by **Radu Manicatide**, it was fine-tuned by **URMV-3** of the Industria Aeronautică Română as a trainer, with a possible transport role.\n\n## Design\nThe IAR-814 is a three-seat low-wing monoplane of mixed construction. It is powered by two 160 hp **Walter Minor 6-III** inverted inline engines driving two-bladed variable-pitch propellers. Its tailwheel undercarriage retracts into the rear of the engine nacelles, and it carries blind-flying instruments and radios, making it a twin-engine pilot trainer.\n\n## Operational career\nTwo prototypes and eight production aircraft were built, registered YR-MRA to YR-MRJ. Designed for long distances, the IAR-814 set a world distance record in class C-1d on 14-15 October 1961, flown by Octavian Băcunu and Vladimir Viscun: 4,462.87 km in 20 h 41 min over a Băneasa-Alexeni-Strejnic-Băneasa circuit, at an average of 216 km/h. The sources consulted say nothing of its use in military schools.\n\n## Place in history\nThe IAR-814 had no great career, but it marks a stage for Romanian industry: that of twin-engined aircraft designed and built at home. Its 1961 record, 4,462 km in over twenty hours of flying, shows the endurance of the airframe.',
    (SELECT id FROM countries WHERE code = 'ROU'),
    NULL,
    NULL,
    NULL,
    272,
    950,
    (SELECT id FROM manufacturer WHERE code = 'IAR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAR-814'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.05,
  wingspan          = 14.0,
  height            = 2.92,
  wing_area         = 28,
  empty_weight      = 1400,
  mtow              = 2030,
  service_ceiling   = 5600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Walter Minor 6-III (160 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 10,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **IAR-814** : deux prototypes d''entraînement et de transport léger\n- **MR-2** : version de série, huit exemplaires',
  variants_en       = E'- **IAR-814**: two prototype trainer and light transport aircraft\n- **MR-2**: production version, eight built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/IAR_814',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'IAR-814';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAR-814';
