-- SCAN 20
--
-- Photo : SCAN 20 - hydravion 04.jpg
--   licence Public domain — Revue Décollage, 6 septembre 1946
--   https://commons.wikimedia.org/wiki/File:SCAN_20_-_hydravion_04.jpg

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
    'SCAN 20',
    'SCAN 20',
    'SCAN 20',
    'SCAN 20',
    'Un hydravion d''école construit en secret sous l''Occupation, volé seulement après la Libération',
    'A trainer flying boat built in secret under the Occupation and flown only after the Liberation',
    '/assets/airplanes/scan-20.jpg',
    E'## Genèse\nLe **SCAN 20** répond à une demande du ministère de l''Air pour un petit hydravion d''entraînement. Il est conçu par la **Société de constructions aéro-navales de Port-Neuf (SCAN)**, installée à La Rochelle et créée par Léon Douzille. Construit en secret en 1941, le prototype reste caché jusqu''à la Libération.\n\n## Conception\nC''est un hydravion à coque, monoplan à aile haute cantilever, avec des flotteurs de stabilisation sur mâts sous chaque aile. Il porte un empennage surélevé à double dérive et une cabine fermée à deux places côte à côte, avec double commande. Le moteur en ligne **Béarn 6D** est monté en nacelle au-dessus de l''aile et entraîne une hélice tripale **Ratier** à pas variable, en configuration propulsive. Les réservoirs, logés dans les ailes, contiennent 450 litres d''essence.\n\n## Carrière opérationnelle\nLe prototype ne vole qu''après la libération de la France, en octobre 1945. La Marine nationale commande 30 appareils de série, dotés d''un moteur plus puissant, mais seuls 23 sont livrés.\n\n## Place dans l''histoire\nLe SCAN 20 reste une réalisation modeste, mais son histoire est singulière : un hydravion d''école bâti en cachette pendant l''Occupation, puis volé quand la guerre est finie. Sa série, réduite à 23 exemplaires pour la Marine, n''a pas dépassé le stade d''un petit programme d''entraînement.',
    E'## Genesis\nThe **SCAN 20** was designed to meet a French Air Ministry requirement for a small trainer flying boat. It was designed by the **Société de constructions aéro-navales de Port-Neuf (SCAN)**, based at La Rochelle and founded by Léon Douzille. Built in secret in 1941, the prototype stayed hidden until the liberation of France.\n\n## Design\nIt was a flying boat, a high-wing cantilever monoplane with stabilising floats on struts under each wing. It had a raised tailplane with twin fins and an enclosed cockpit with two seats side by side and dual controls. The **Béarn 6D** inline engine was mounted in a nacelle above the wing, driving a three-bladed variable-pitch **Ratier** pusher propeller. The fuel tanks, housed in the wings, held 450 litres.\n\n## Operational career\nThe prototype was not flown until after the liberation of France, in October 1945. The French Navy ordered 30 production aircraft with a more powerful engine, but only 23 were delivered.\n\n## Place in history\nThe SCAN 20 remained a modest achievement, but its story is an unusual one: a trainer flying boat built in hiding during the Occupation and flown once the war was over. Its production run, cut to 23 aircraft for the Navy, never grew beyond a small training programme.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1941-01-01',
    '1945-10-01',
    NULL,
    230,
    1000,
    (SELECT id FROM manufacturer WHERE code = 'SCAN'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SCAN 20'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.79,
  wingspan          = 15,
  height            = 3.62,
  wing_area         = 32,
  empty_weight      = 1770,
  mtow              = 2500,
  service_ceiling   = 5000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Béarn 6D (325 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 23,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **SCAN 20 (prototype)** : moteur Béarn 6D en ligne, construit en secret en 1941, premier vol en octobre 1945\n- **SCAN 20 de série** : moteur plus puissant, 30 commandés par la Marine, 23 livrés\n- **Motorisations alternatives** : Potez 8D ou Salmson 8 As.00, des V8, envisagés à la place du Béarn',
  variants_en       = E'- **SCAN 20 (prototype)**: Béarn 6D inline engine, built in secret in 1941, first flown in October 1945\n- **Production SCAN 20**: more powerful engine, 30 ordered by the Navy, 23 delivered\n- **Alternative engines**: Potez 8D or Salmson 8 As.00 V8s, listed as alternatives to the Béarn',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/SCAN_20',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/SCAN_20',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Revue Décollage, 6 septembre 1946',
  image_licence     = 'Public domain'
WHERE name = 'SCAN 20';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SCAN 20';
