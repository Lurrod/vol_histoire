-- CBT BQM-1BR
--
-- Photo : CBT Drone (5019494082).jpg
--   licence CC BY-SA 2.0 — Fernando Mafra from São Paulo, Brasil
--   https://commons.wikimedia.org/wiki/File:CBT_Drone_(5019494082).jpg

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
    'CBT BQM-1BR',
    'CBT BQM-1BR',
    'CBT BQM-1BR',
    'CBT BQM-1BR',
    'Le premier drone téléguidé construit au Brésil, un petit réacteur national de 61 kg à vide',
    'The first remote-controlled vehicle built in Brazil, a small national jet weighing 61 kg empty',
    '/assets/airplanes/cbt-bqm1br.jpg',
    E'## Genèse\nLe BQM-1BR est le premier engin téléguidé construit au Brésil. La **Companhia Brasileira de Tratores** (CBT) l''a conçu avec le département de science et technologie aérospatiales, pour des emplois militaires et civils : reconnaissance, attaque et épandage agricole.\n\n## Conception\nLe drone a une aile en flèche de 33 degrés sur l''essentiel de l''envergure, portée à 55 degrés à l''emplanture, avec 3 degrés de dièdre. Son fuselage est un semi-monocoque classique, de section circulaire à l''emplanture. Il emploie un petit turboréacteur national de la CBT, le **Tietê JT2**, dans une nacelle posée sur le dessus du fuselage arrière, qui soutient aussi le plan horizontal de queue.\n\n## Essais\nLe premier vol date de 1983 ; deux exemplaires sont construits. Il atteint 560 km/h et peut monter jusqu''à 6 000 m, pour 90 kg au décollage.\n\n## Place dans l''histoire\nLa force aérienne brésilienne prévoyait un premier lot de vingt exemplaires, mais le projet est abandonné pour des raisons économiques et politiques du pays. Le BQM-1BR n''a donc pas dépassé le stade du prototype.',
    E'## Genesis\nThe BQM-1BR was the first remotely controlled vehicle built in Brazil. The **Companhia Brasileira de Tratores** (CBT) designed it with the Department of Aerospace Science and Technology, for military and civilian uses: reconnaissance, attack and crop-dusting.\n\n## Design\nThe drone had a wing swept at 33 degrees over most of the span, increasing to 55 degrees at the root, with 3 degrees of dihedral. Its fuselage was a conventional semi-monocoque, circular in section at the root. It used a small national turbojet made by CBT, the **Tietê JT2**, in a nacelle on top of the rear fuselage which also supported the horizontal tail.\n\n## Testing\nThe first flight dates from 1983; two examples were built. It reached 560 km/h and could climb to 6,000 m, at 90 kg take-off weight.\n\n## Place in history\nThe Brazilian Air Force planned a first batch of twenty, but the project was abandoned for economic and political reasons in Brazil. The BQM-1BR therefore never went beyond the prototype stage.',
    (SELECT id FROM countries WHERE code = 'BRA'),
    NULL,
    '1983-01-01',
    NULL,
    560,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'CBT'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'CBT BQM-1BR'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.89,
  wingspan          = 3.18,
  height            = 1.28,
  wing_area         = NULL,
  empty_weight      = 61,
  mtow              = 90,
  service_ceiling   = 6000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Tietê JT2',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 0.3,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1983,
  production_end    = 1983,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **BQM-1BR** : drone à réaction de 3,89 m, deux exemplaires\n- **Versions envisagées** : reconnaissance, attaque et épandage agricole\n- **Premier lot prévu** : vingt exemplaires pour la force aérienne brésilienne, abandonné',
  variants_en       = E'- **BQM-1BR**: 3.89 m jet-powered drone, two built\n- **Planned versions**: reconnaissance, attack and crop-dusting\n- **Planned first batch**: twenty for the Brazilian Air Force, abandoned',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/CBT_BQM-1BR',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Fernando Mafra',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'CBT BQM-1BR';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'CBT BQM-1BR';
