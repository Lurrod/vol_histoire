-- UTVA Pegaz
--
-- Photo : Zastava 2024 - Pegaz 82016 - 01.jpg
--   licence CC BY-SA 4.0 — Srđan Popović
--   https://commons.wikimedia.org/wiki/File:Zastava_2024_-_Pegaz_82016_-_01.jpg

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
    'UTVA Pegaz',
    'UTVA Pegaz',
    'UTVA Pegaz',
    'UTVA Pegaz',
    'Le drone armé serbe présenté en 2011 et entré en service quatorze ans plus tard',
    'The Serbian armed drone unveiled in 2011 and fielded fourteen years later',
    '/assets/airplanes/utva-pegaz.jpg',
    E'## Genèse\nLe **Pegaz** est un drone de combat serbe conçu par l''**Institut technique militaire** et fabriqué par **Utva**. Il est présenté pour la première fois au salon d''armement Partner en 2011, année de son premier vol d''après les données disponibles. Il n''entre en service dans l''Armée de l''air et la défense aérienne serbes qu''en 2025.\n\n## Conception\nLe Pegaz mesure 5,4 m de long pour 7 m d''envergure et pèse 245 kg au décollage, dont 50 kg de charge utile. Un moteur bicylindre à plat refroidi par air de 38 kW entraîne une hélice bipale propulsive ; il atteint 160 à 180 km/h, croise à 130-150 km/h, monte à 6 000 m et tient de 6 à 10 heures sur 250 km (la portée maximale exacte reste inconnue). Il décolle et atterrit seul sur piste préparée, avec une catapulte en option et un parachute de secours, suit des points de passage en autonomie et rentre de lui-même en cas de problème. Il emporte deux roquettes guidées par laser **FT-8D**.\n\n## Carrière opérationnelle\nEn service depuis 2025, il équipe le 353e escadron de reconnaissance de l''Armée de l''air et de la défense aérienne serbes. Un exemplaire a été exposé en 2024 lors de la démonstration des capacités de l''armée serbe « Zastava 2024 ». La production atteint au moins douze exemplaires. Aucun emploi au combat ne figure dans les sources.\n\n## Place dans l''histoire\nQuatorze ans séparent la présentation du Pegaz de son entrée en service. Il fait de la Serbie un utilisateur de drones armés à voilure fixe, issu de son propre institut militaire et de son constructeur d''avions historique.',
    E'## Genesis\nThe **Pegaz** is a Serbian unmanned combat aerial vehicle designed by the **Military Technical Institute** and built by **Utva**. It was first shown at the Partner arms fair in 2011, the year of its first flight according to the available data. It entered service with the Serbian Air Force and Air Defence only in 2025.\n\n## Design\nThe Pegaz is 5.4 m long with a 7 m wingspan and weighs 245 kg at take-off, including a 50 kg payload. A 38 kW air-cooled flat twin drives a two-bladed pusher propeller; it reaches 160 to 180 km/h, cruises at 130-150 km/h, climbs to 6,000 m and stays up 6 to 10 hours over 250 km (the exact maximum range remains unknown). It takes off and lands by itself on a prepared runway, with an optional catapult and an emergency parachute, follows waypoints autonomously and flies home on its own if something goes wrong. It carries two **FT-8D** laser-guided rockets.\n\n## Operational career\nIn service since 2025, it equips the 353rd Reconnaissance Squadron of the Serbian Air Force and Air Defence. One example was displayed in 2024 at the "Zastava 2024" demonstration of the Serbian Army''s capabilities. At least twelve have been built. No combat use appears in the sources.\n\n## Place in history\nFourteen years separate the Pegaz''s unveiling from its entry into service. It makes Serbia a user of fixed-wing armed drones, drawn from its own military institute and its historic aircraft maker.',
    (SELECT id FROM countries WHERE code = 'SRB'),
    NULL,
    '2011-01-01',
    '2025-01-01',
    180,
    250,
    (SELECT id FROM manufacturer WHERE code = 'UTVA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Pegaz'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Pegaz'), (SELECT id FROM armement WHERE name = 'FT-8D'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Pegaz'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'UTVA Pegaz'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 5.395,
  wingspan          = 7.025,
  height            = 1.6,
  wing_area         = 4.24,
  empty_weight      = 120,
  mtow              = 245,
  service_ceiling   = 6000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur bicylindre à plat refroidi par air (38 kW)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat-twin piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 12,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Pegaz** : version de série en service dans l''Armée de l''air serbe, 245 kg au décollage\n- **Décollage à la catapulte** : option prévue en plus du décollage automatique sur piste préparée',
  variants_en       = E'- **Pegaz**: production version in Serbian Air Force service, 245 kg at take-off\n- **Catapult launch**: option offered in addition to automatic take-off from a prepared runway',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Pegaz',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Srđan Popović',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'UTVA Pegaz';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'UTVA Pegaz';
