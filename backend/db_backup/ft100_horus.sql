-- FT Sistemas FT-100 Horus
--
-- Photo : Horus 1 - Passagem Baixa.jpg
--   licence CC BY-SA 4.0 — Nei.brasil
--   https://commons.wikimedia.org/wiki/File:Horus_1_-_Passagem_Baixa.jpg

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
    'FT-100 Horus',
    'FT-100 Horus',
    'FT Sistemas FT-100 Horus',
    'FT Sistemas FT-100 Horus',
    'Le mini-drone électrique brésilien de l''armée de terre, premier drone brésilien à avoir été exporté',
    'The Brazilian Army''s electric mini-drone, the first Brazilian-built UAV to be exported',
    '/assets/airplanes/ft100-horus.jpg',
    E'## Genèse\nL''armée de terre brésilienne veut un petit drone de surveillance à courte portée. Le **FT-100 Horus** est un mini-drone électrique conçu par la société brésilienne **FT Sistemas** en collaboration avec l''armée.\n\n## Conception\nIl pèse de 6 à 8 kg pour 2,7 m d''envergure. Son moteur électrique lui donne une à deux heures d''autonomie et une portée opérationnelle de 5 à 8 milles marins (9,3 à 15 km).\n\n## Carrière opérationnelle\nL''armée de terre brésilienne l''exploite à partir du premier trimestre 2015. Ses exemplaires assurent des missions de surveillance pendant les Jeux olympiques d''été de 2016 à Rio de Janeiro. La marine brésilienne figure aussi parmi ses utilisateurs.\n\n## Place dans l''histoire\nLe FT-100 est le premier drone de fabrication brésilienne à avoir été exporté : trois exemplaires partent chez un client militaire africain dont le nom n''est pas révélé.',
    E'## Genesis\nThe Brazilian Army wanted a small short-range surveillance drone. The **FT-100 Horus** is an electric miniature UAV designed by the Brazilian company **FT Sistemas** in conjunction with the army.\n\n## Design\nIt weighs 6 to 8 kg with a 2.7 m wingspan. Its electric motor gives one to two hours of endurance and an operational range of 5 to 8 nautical miles (9.3 to 15 km).\n\n## Operational career\nThe Brazilian Army has operated it since the first quarter of 2015. Its examples carried out surveillance during the 2016 Summer Olympic Games in Rio de Janeiro. The Brazilian Navy is also among its users.\n\n## Place in history\nThe FT-100 is the first Brazilian-made UAV to have been exported: three examples went to an undisclosed African military customer.',
    (SELECT id FROM countries WHERE code = 'BRA'),
    NULL,
    NULL,
    '2015-01-01',
    NULL,
    15,
    (SELECT id FROM manufacturer WHERE code = 'FTS'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'FT-100 Horus'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 2.7,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 8,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique',
  engine_count      = 1,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **FT-100 Horus** de l''armée de terre brésilienne : exploité depuis le premier trimestre 2015.\n- **Exemplaires exportés** : trois drones vendus à un client militaire africain non nommé.\n- **Exemplaires de la marine brésilienne** : drones vendus à la marine en juillet 2016.',
  variants_en       = E'- **Brazilian Army FT-100 Horus**: operated since the first quarter of 2015.\n- **Exported examples**: three drones sold to an undisclosed African military customer.\n- **Brazilian Navy examples**: drones sold to the navy in July 2016.',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/FT_Sistemas_FT-100_Horus',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Nei.brasil',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'FT-100 Horus';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'FT-100 Horus';
