-- Navmar Applied Sciences TigerShark XP
--
-- Photo : NASC TigerShark XP (6-26-2024).jpg
--   licence CC BY-SA 4.0 — ZLEA
--   https://commons.wikimedia.org/wiki/File:NASC_TigerShark_XP_(6-26-2024).jpg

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
    'NASC TigerShark XP',
    'NASC TigerShark XP',
    'Navmar Applied Sciences TigerShark XP',
    'Navmar Applied Sciences TigerShark XP',
    'Drone de 6,7 m d''envergure à autopilote entièrement autonome, conçu par Navmar Applied Sciences',
    'Drone with a 6.7 m wingspan and a fully autonomous autopilot, designed by Navmar Applied Sciences',
    '/assets/airplanes/tigershark-xp.jpg',
    E'## Genèse\nLe **TigerShark XP** est un drone développé par la société américaine **Navmar Applied Sciences Corporation** (NASC). Les textes disponibles ne donnent ni date de conception ni commanditaire.\n\n## Conception\nL''appareil mesure 22 pieds (6,7 m) d''envergure et pèse 234 kg en charge. Un moteur à deux temps Herbrandson de 372 cm³ et 32 ch lui permet de rester en l''air dix heures avec une charge utile de 45 kg. Son autopilote **Piccolo II** est entièrement autonome.\n\n## Carrière opérationnelle\nAucun emploi opérationnel ni aucun premier vol ne sont documentés. Un exemplaire est exposé au musée naval de Patuxent River.\n\n## Place dans l''histoire\nLe TigerShark XP reste un petit drone de la filière américaine, connu surtout par ses caractéristiques techniques.',
    E'## Genesis\nThe **TigerShark XP** is a drone developed by the American company **Navmar Applied Sciences Corporation** (NASC). The available texts give neither a design date nor a customer.\n\n## Design\nThe aircraft has a wingspan of 22 ft (6.7 m) and weighs 234 kg at gross weight. A 32 hp, 372 cc Herbrandson two-stroke engine lets it stay aloft for ten hours with a 45 kg payload. Its **Piccolo II** autopilot is fully autonomous.\n\n## Operational career\nNo operational use or first flight is documented. An example is displayed at the Patuxent River naval museum.\n\n## Place in history\nThe TigerShark XP remains a small drone of the American line, known mostly through its technical characteristics.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NASC'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'NASC TigerShark XP'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 6.7,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 234,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Herbrandson 372 cm³ deux temps (32 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = '- **TigerShark XP** : seule version décrite, autopilote Piccolo II, charge utile de 45 kg, dix heures d''endurance',
  variants_en       = '- **TigerShark XP**: only version described, Piccolo II autopilot, 45 kg payload, ten hours'' endurance',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/NASC_TigerShark_XP',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'ZLEA',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'NASC TigerShark XP';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'NASC TigerShark XP';
