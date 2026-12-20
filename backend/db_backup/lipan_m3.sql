-- Ejército Argentino Lipán M3
--
-- Photo : Expo Ejército 2025 - BugWarp (24).jpg
--   licence CC BY-SA 4.0 — BugWarp
--   https://commons.wikimedia.org/wiki/File:Expo_Ej%C3%A9rcito_2025_-_BugWarp_(24).jpg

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
    'Lipán M3',
    'Lipán M3',
    'Ejército Argentino Lipán M3',
    'Ejército Argentino Lipán M3',
    'Le drone de reconnaissance de l''armée argentine, présenté comme le premier conçu en Amérique latine',
    'The Argentine Army''s reconnaissance drone, described as the first developed in Latin America',
    '/assets/airplanes/lipan-m3.jpg',
    E'## Genèse\nL''armée de terre argentine (**Ejército Argentino**) cherche à développer ses propres drones depuis 1996. Le **Lipán M3**, drone de surveillance, de reconnaissance et de renseignement, est présenté comme le premier drone développé en Amérique latine. Selon une source, il serait une version militarisée du **Lechuza II 460**, conçu par la société Aerodyca ; les autres sources n''en parlent pas.\n\n## Conception\nLe Lipán M3 mesure 3,55 m de long pour 4,6 m d''envergure et 60 kg au décollage, dont 20 kg de charge. Il vole jusqu''à 170 km/h et 2 000 m d''altitude, avec 40 km de portée et cinq heures d''autonomie. Il emporte des caméras à focale variable et un système de vision infrarouge dont les images, multiplexées, sont envoyées à la station au sol ; une antenne directionnelle à poursuite automatique a été mise au point avec le centre INTI-Électronique et Informatique. Un itinéraire de 1 000 points de passage peut être programmé. Les sources divergent sur le décollage, dit tantôt automatique, tantôt manuel ; la description la plus détaillée indique un décollage et un atterrissage pilotés à distance, le drone ne tenant seul que son altitude et sa vitesse.\n\n## Carrière opérationnelle\nLe 10 juillet 2008, le Lipán M3 effectue son premier vol de nuit à l''aérodrome de l''aviation de l''armée à Campo de Mayo, avec le personnel du département de recherche, développement et production et du Détachement de renseignement de combat 601. Depuis 2010, l''armée argentine en aligne quatre exemplaires. La liste des utilisateurs mentionne aussi l''aviation et l''armée de terre égyptiennes.\n\n## Place dans l''histoire\nLe Lipán M3 ouvre une lignée : le **XM4**, plus avancé, doté de deux fois son autonomie et d''un décollage et d''un atterrissage automatiques, a été produit en six exemplaires d''expérimentation dans différentes régions du pays, et la marine argentine travaille sur le **Guardian**, plus petit (120 km/h, 1 000 m, 50 km).',
    E'## Genesis\nThe Argentine Army (**Ejército Argentino**) has sought to develop its own drones since 1996. The **Lipán M3**, a surveillance, reconnaissance and intelligence drone, is described as the first drone developed in Latin America. According to one source it was a militarised version of the **Lechuza II 460**, designed by the company Aerodyca; other sources do not mention this.\n\n## Design\nThe Lipán M3 is 3.55 m long with a 4.6 m wingspan and a take-off weight of 60 kg, including 20 kg of payload. It flies at up to 170 km/h and 2,000 m, with a 40 km range and five hours of endurance. It carries variable-focus cameras and an infrared vision system whose multiplexed images are sent to the ground station; a self-tracking directional antenna was developed with the INTI Electronics and Informatics centre. A route of up to 1,000 waypoints can be programmed. The sources disagree on take-off, described as either automatic or manual; the most detailed description has take-off and landing flown by remote control, with the drone holding only altitude and speed on its own.\n\n## Operational career\nOn 10 July 2008 the Lipán M3 made its first night flight at the Army Aviation airfield at Campo de Mayo, with staff from the research, development and production department and Combat Intelligence Detachment 601. Since 2010 the Argentine Army has fielded four. The list of operators also names the Egyptian Air Force and Egyptian Army.\n\n## Place in history\nThe Lipán M3 opened a line: the more advanced **XM4**, with twice the endurance and automatic take-off and landing, was built in six experimental examples for different regions of the country, and the Argentine Navy is working on the smaller **Guardian** (120 km/h, 1,000 m, 50 km).',
    (SELECT id FROM countries WHERE code = 'ARG'),
    '1996-01-01',
    NULL,
    '2010-01-01',
    170,
    40,
    (SELECT id FROM manufacturer WHERE code = 'EJAR'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lipán M3'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Lipán M3'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lipán M3'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.55,
  wingspan          = 4.6,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 60,
  service_ceiling   = 2000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = 1,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Lipán M3** : version de série décrite ici, quatre exemplaires à l''armée argentine depuis 2010.\n- **XM4** : version plus avancée, autonomie doublée, décollage et atterrissage automatiques ; six exemplaires d''expérimentation.\n- **Guardian** : projet de la marine argentine, plus petit : 120 km/h, 1 000 m, 50 km de portée.',
  variants_en       = E'- **Lipán M3**: the production version described here, four examples with the Argentine Army since 2010.\n- **XM4**: more advanced version, double endurance, automatic take-off and landing; six experimental examples.\n- **Guardian**: smaller Argentine Navy project: 120 km/h, 1,000 m, 50 km range.',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lipán_M3',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lipán_M3',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'BugWarp',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Lipán M3';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lipán M3';
