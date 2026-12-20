-- Fiat G.49
--
-- Photo : Fiat G.49 -5.jpg
--   licence CC0 — anonimus
--   https://commons.wikimedia.org/wiki/File:Fiat_G.49_-5.jpg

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
    'Fiat G.49',
    'Fiat G.49',
    'Fiat G.49',
    'Fiat G.49',
    'L''entraîneur de Gabrielli conçu pour succéder au T-6, resté au stade de l''évaluation',
    'Gabrielli''s trainer meant to replace the T-6, never past the evaluation stage',
    '/assets/airplanes/fiat-g49.jpg',
    E'## Genèse\nLe **Fiat G.49** est un avion d''entraînement biplace dessiné par **Giuseppe Gabrielli** et construit par Fiat. Il doit remplacer l''entraîneur avancé américain **North American T-6**, hérité de la Seconde Guerre mondiale. Son premier vol a lieu en septembre 1952.\n\n## Conception\nC''est un monoplan à aile basse cantilever, entièrement métallique, avec un train rétractable classique à roulette de queue. L''élève et l''instructeur s''asseyent en tandem sous une verrière fermée. Trois motorisations en étoile sont prévues : le **G.49-1** reçoit un Alvis Leonides de 550 ch, le **G.49-2** un Pratt & Whitney R-1340 Wasp de 610 ch, le **G.49-3** un I.Ae. 19R El Indio de 625 ch. Le G.49-2 atteint 370 km/h et franchit 1 900 km.\n\n## Carrière opérationnelle\nL''avion n''est ni commandé en série ni exporté. L''Aeronautica Militare n''en exploite qu''un petit nombre : deux appareils, utilisés pour des essais d''évaluation.\n\n## Place dans l''histoire\nLe G.49 fait partie des appareils proposés pour succéder au T-6 sans avoir trouvé de client. Il reste un entraîneur à moteur à pistons de l''Italie des années 1950, vu en évaluation par l''armée de l''air mais jamais adopté.',
    E'## Genesis\nThe **Fiat G.49** was a two-seat trainer designed by **Giuseppe Gabrielli** and built by Fiat. It was meant to replace the American advanced trainer **North American T-6**, a legacy of the Second World War. It first flew in September 1952.\n\n## Design\nIt was an all-metal low-wing cantilever monoplane with conventional retractable tailwheel landing gear. Pupil and instructor sat in tandem under an enclosed canopy. Three radial engine installations were fitted: the **G.49-1** had a 550 hp Alvis Leonides, the **G.49-2** a 610 hp Pratt & Whitney R-1340 Wasp, the **G.49-3** a 625 hp I.Ae. 19R El Indio. The G.49-2 reached 370 km/h and had a range of 1,900 km.\n\n## Operational career\nThe aircraft was neither ordered in series nor exported. The Aeronautica Militare operated only a small number: two aircraft, used for evaluation tests.\n\n## Place in history\nThe G.49 was one of the aircraft offered to succeed the T-6 that found no customer. It remains a piston-engined trainer of 1950s Italy, evaluated by the air force but never adopted.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1952-09-01',
    NULL,
    370,
    1900,
    (SELECT id FROM manufacturer WHERE code = 'FIAT'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fiat G.49'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fiat G.49'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.5,
  wingspan          = 13,
  height            = 2.65,
  wing_area         = NULL,
  empty_weight      = 2240,
  mtow              = 2860,
  service_ceiling   = 6800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1340-S3H1 Wasp (610 ch)',
  engine_count      = 1,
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
  variants          = E'- **G.49-1** : moteur en étoile Alvis Leonides 502/4 Mk 24 de 550 ch, hélice bipale\n- **G.49-2** : moteur en étoile Pratt & Whitney R-1340-S3H1 Wasp de 610 ch\n- **G.49-3** : moteur en étoile I.Ae. 19R El Indio de 625 ch',
  variants_en       = E'- **G.49-1**: Alvis Leonides 502/4 Mk 24 radial engine, 550 hp, two-bladed propeller\n- **G.49-2**: Pratt & Whitney R-1340-S3H1 Wasp radial engine, 610 hp\n- **G.49-3**: I.Ae. 19R El Indio radial engine, 625 hp',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Fiat_G.49',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fiat_G.49',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'anonimus',
  image_licence     = 'CC0'
WHERE name = 'Fiat G.49';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fiat G.49';
