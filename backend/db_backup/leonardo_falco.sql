-- Selex ES Falco (Galileo Avionica, Leonardo)
--
-- Photo : Bunia, Province Orientale, RD Congo. 06 Janvier 2015. Un drone de surveillance de la MONUSCO. (16634974326).jpg
--   licence CC BY-SA 2.0 — MONUSCO Photos (photo MONUSCO/Abel Kavanagh)
--   https://commons.wikimedia.org/wiki/File:Bunia,_Province_Orientale,_RD_Congo._06_Janvier_2015._Un_drone_de_surveillance_de_la_MONUSCO._(16634974326).jpg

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
    'Selex ES Falco',
    'Selex ES Falco',
    'Selex ES Falco (Galileo Avionica, Leonardo)',
    'Selex ES Falco (Galileo Avionica, Leonardo)',
    'Drone tactique italien bipoutre, grâce auquel l''ONU recourt pour la première fois à la surveillance par drone',
    'Italian twin-boom tactical drone with which the United Nations first turned to surveillance drones',
    '/assets/airplanes/selex-falco.jpg',
    E'## Genèse\nLe Falco, « faucon » en italien, est conçu par **Galileo Avionica** comme un drone tactique de moyenne altitude et moyenne endurance, voué au renseignement, à la surveillance, à l''acquisition d''objectifs et à la reconnaissance. Il vole pour la première fois en décembre 2003 ; la qualification de la plateforme est achevée fin octobre 2004, après plus de 40 heures d''essais sur le champ de tir de Salto di Quirra, en Sardaigne. En janvier 2007, le premier système de série est prêt à être livré à son client de lancement, le **Pakistan**.\n\n## Conception\nBipoutre, le Falco mesure 5,25 m de long pour 7,2 m d''envergure et 420 kg au décollage. Il atteint 216 km/h, monte à 5 000 m et tient de 8 à 14 heures, jusqu''à 200 km de sa station sol. Un système comprend quatre appareils, une station de contrôle, un terminal de données et le matériel de soutien. Le constructeur propose une gamme de capteurs : tourelle électro-optique et infrarouge EOST 46, radar de surveillance Gabbiano 20 et surtout **PicoSAR**, radar compact à antenne active et à synthèse d''ouverture, emporté pour la première fois vers septembre 2009. Le Falco n''est pas armé : l''Italie a refusé la demande pakistanaise de l''équiper d''armes.\n\n## Carrière opérationnelle\nLe Pakistan commande cinq systèmes, soit 25 appareils, puis en fabrique sous licence au Pakistan Aeronautical Complex de Kamra ; ses Falco servent en 2009 dans la vallée de Swat pour repérer dépôts de munitions, bunkers et caches des insurgés. À partir du 3 décembre 2013, les Casques bleus l''emploient en **République démocratique du Congo** pour suivre les groupes armés : c''est la première fois que les Nations unies recourent à des drones de surveillance. Pendant la **guerre civile syrienne**, les 15 et 16 juin 2017, deux Falco jordaniens sont abattus près de Deraa par des MiG-23 syriens armés de missiles R-24R. L''Arabie saoudite et le Turkménistan figurent aussi parmi ses acheteurs.\n\n## Place dans l''histoire\nLe Falco a donné naissance à une famille. Le **Falco EVO**, dont le premier vol est annoncé le 23 juillet 2012 depuis la base bulgare de Cheshnegirovo, porte l''envergure à 12,5 m et la charge utile à 100 kg. L''**Astore**, qui en dérive, emporte deux missiles Roketsan Cirit de 70 mm à guidage laser ; en 2026, l''armée de l''air du Bangladesh reste le seul utilisateur confirmé d''une version armée. Passé de Galileo Avionica à Selex ES puis à **Leonardo**, le Falco a été présenté au salon du Bourget de juin 2023 équipé d''un missile Brimstone.',
    E'## Genesis\nThe Falco, Italian for ''hawk'', was designed by **Galileo Avionica** as a medium-altitude, medium-endurance tactical drone for intelligence, surveillance, target acquisition and reconnaissance. It first flew in December 2003; platform qualification was completed in late October 2004, after more than 40 hours of testing at the Salto di Quirra range in Sardinia. In January 2007 the first production system was ready for delivery to its launch customer, **Pakistan**.\n\n## Design\nA twin-boom design, the Falco is 5.25 m long with a 7.2 m span and weighs 420 kg at take-off. It reaches 216 km/h, climbs to 5,000 m and stays aloft for 8 to 14 hours, up to 200 km from its ground station. A system comprises four aircraft, a control station, a data terminal and support equipment. The manufacturer offers a range of sensors: the EOST 46 electro-optical and infrared turret, the Gabbiano 20 surveillance radar and above all **PicoSAR**, a compact active-array synthetic aperture radar first carried around September 2009. The Falco is unarmed: Italy turned down Pakistan''s request to fit it with weapons.\n\n## Operational career\nPakistan ordered five systems, or 25 aircraft, then built it under licence at the Pakistan Aeronautical Complex at Kamra; its Falcos were used in 2009 in the Swat Valley to locate insurgent ammunition dumps, bunkers and hideouts. From 3 December 2013 UN peacekeepers flew it in the **Democratic Republic of the Congo** to monitor armed groups: it was the first time the United Nations had turned to surveillance drones. During the **Syrian Civil War**, on 15 and 16 June 2017, two Jordanian Falcos were shot down near Daraa by Syrian MiG-23s firing R-24R missiles. Saudi Arabia and Turkmenistan are also among its buyers.\n\n## Place in history\nThe Falco founded a family. The **Falco EVO**, whose maiden flight from Cheshnegirovo air base in Bulgaria was announced on 23 July 2012, raised the span to 12.5 m and the payload to 100 kg. The **Astore** derived from it carries two Roketsan Cirit 70 mm laser-guided missiles; in 2026 the Bangladesh Air Force remains the only confirmed user of an armed version. Passed from Galileo Avionica to Selex ES and then to **Leonardo**, the Falco was shown at the June 2023 Paris Air Show fitted with a Brimstone missile.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '2003-12-01',
    '2009-03-01',
    216,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'GALA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Selex ES Falco'), (SELECT id FROM tech WHERE name = 'Radar à synthèse d''ouverture')),
((SELECT id FROM airplanes WHERE name = 'Selex ES Falco'), (SELECT id FROM tech WHERE name = 'Radar AESA'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Selex ES Falco'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Selex ES Falco'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 5.25,
  wingspan          = 7.2,
  height            = 1.8,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 420,
  service_ceiling   = 5000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 200,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur à essence (48 kW, 65 ch)',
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
  variants          = E'- **Falco** : version d''origine, 7,2 m d''envergure, 70 kg de charge utile, 8 à 14 heures d''endurance\n- **Falco pakistanais** : production sous licence au Pakistan Aeronautical Complex de Kamra à partir de 2008\n- **Falco XN** : trois appareils livrés au Turkménistan en 2011 pour 8,7 millions d''euros\n- **Falco EVO** : ailes et poutres agrandies, 12,5 m d''envergure, 100 kg de charge utile, plus de 20 heures d''endurance\n- **Astore** : version armée du Falco EVO, deux missiles Roketsan Cirit de 70 mm à guidage laser',
  variants_en       = E'- **Falco**: original version, 7.2 m span, 70 kg payload, 8 to 14 hours'' endurance\n- **Pakistani Falco**: licence production at the Pakistan Aeronautical Complex at Kamra from 2008\n- **Falco XN**: three aircraft delivered to Turkmenistan in 2011 for €8.7 million\n- **Falco EVO**: enlarged wings and booms, 12.5 m span, 100 kg payload, over 20 hours'' endurance\n- **Astore**: armed version of the Falco EVO, two Roketsan Cirit 70 mm laser-guided missiles',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Selex_ES_Falco',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Abel Kavanagh, MONUSCO',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Selex ES Falco';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Selex ES Falco';
