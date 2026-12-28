-- XMobots Apoena 1000
--
-- Photo : Apoena.png
--   licence CC BY-SA 3.0 — Giovani.amianti
--   https://commons.wikimedia.org/wiki/File:Apoena.png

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
    'XMobots Apoena',
    'XMobots Apoena',
    'XMobots Apoena 1000',
    'XMobots Apoena 1000',
    'Petit drone brésilien d''observation à longue endurance, aux volets à fente rares à cette taille',
    'Small Brazilian long-endurance observation drone with slotted flaps, rare at this size',
    '/assets/airplanes/xmobots-apoena.jpg',
    E'## Genèse\nL''**Apoena** est un drone brésilien à basse altitude et longue endurance (en anglais *Low Altitude Long Endurance*, LALE), conçu et construit par **XMobots** pour des missions de détection variées.\n\n## Conception\nC''est un petit monoplan à structure en composite et en bois. Un moteur deux-temps de 5,5 ch, placé à l''avant, entraîne une hélice bipale tractive. L''**Apoena 1000** a un train rétractable et peut emporter jusqu''à 10 kg de charge utile. Il emploie un système hypersustentateur à volets à fente, une solution très rare dans cette catégorie de drones. Il mesure 2,66 m de long pour 2,51 m d''envergure, et pèse au maximum 35 kg au décollage.\n\n## Carrière opérationnelle\nL''Apoena 1000 effectue son premier vol le 18 novembre 2008. Il croise à 115 km/h, décroche à 58 km/h, monte jusqu''à 3 000 m et reste en l''air de 5 à 8 heures, pour une portée de 60 km. À partir d''août 2010, XMobots s''en sert pour surveiller le déboisement autour du barrage de Jirau, en Amazonie, à la demande du consortium qui le construit. L''entreprise en arrête la production en 2011 et passe au **Nauru 500A**, deux fois plus léger, lancé en 2012.\n\n## Place dans l''histoire\nL''Apoena fait partie des drones brésiliens d''observation de petite taille issus de l''industrie civile, sans rôle militaire documenté à ce jour.',
    E'## Genesis\nThe **Apoena** is a Brazilian Low Altitude Long Endurance (LALE) unmanned aerial vehicle, designed and built by **XMobots** for several kinds of sensing roles.\n\n## Design\nIt is a small monoplane with a composite and wood structure. A 5.5 hp two-stroke engine mounted at the front drives a two-bladed tractor propeller. The **Apoena 1000** has a retractable landing gear and can carry a payload of up to 10 kg. It uses a slotted-flap high-lift system, something very rarely seen in this class of drone. It is 2.66 m long with a 2.51 m wingspan, and weighs at most 35 kg at take-off.\n\n## Operational career\nThe Apoena 1000 first flew on 18 November 2008. It cruises at 115 km/h, stalls at 58 km/h, climbs to 3,000 m and stays aloft for 5 to 8 hours, with a range of 60 km. From August 2010 XMobots used it to monitor forest clearance around the Jirau dam in the Amazon, for the consortium building it. The company ended production in 2011 and moved on to the **Nauru 500A**, half the weight, launched in 2012.\n\n## Place in history\nThe Apoena is one of the small Brazilian observation drones to come out of the civil industry, with no documented military role to date.',
    (SELECT id FROM countries WHERE code = 'BRA'),
    NULL,
    '2008-11-18',
    NULL,
    NULL,
    60,
    (SELECT id FROM manufacturer WHERE code = 'XMOB'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'XMobots Apoena'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.66,
  wingspan          = 2.51,
  height            = 1.13,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 35,
  service_ceiling   = 3000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur deux-temps (5,5 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = 2011,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = '- **Apoena 1000** : version décrite, charge utile jusqu''à 10 kg, train rétractable, premier vol le 18 novembre 2008',
  variants_en       = '- **Apoena 1000**: version described, payload up to 10 kg, retractable landing gear, first flight on 18 November 2008',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/XMobots_Apoena',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Giovani.amianti',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'XMobots Apoena';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'XMobots Apoena';
