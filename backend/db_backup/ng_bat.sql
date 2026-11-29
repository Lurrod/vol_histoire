-- Northrop Grumman Bat
--
-- Photo : Northrop Grumman Bat UAV in flight in June 2014.JPG
--   licence Public domain — U.S. Navy photo by Lt. Jessica Crownover
--   https://commons.wikimedia.org/wiki/File:Northrop_Grumman_Bat_UAV_in_flight_in_June_2014.JPG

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
    'Northrop Grumman Bat',
    'Northrop Grumman Bat',
    'Northrop Grumman Bat',
    'Northrop Grumman Bat',
    'Petit drone de renseignement en aile intégrée, lancé par catapulte et récupéré dans un filet',
    'Small blended-wing intelligence drone, launched by catapult and caught in a net',
    '/assets/airplanes/ng-bat.jpg',
    E'## Genèse\nLe Bat est né chez **Swift Engineering** sous le nom de **Killer Bee**, et son premier vol date du 14 mars 2006. En avril 2009, **Northrop Grumman** obtient de Swift les droits de conception et de commercialisation de l''appareil, qu''il rebaptise Bat. Conçu pour les forces armées américaines, c''est un drone de moyenne altitude destiné avant tout au renseignement, à la surveillance et à la reconnaissance. Sa première version emporte 14 kg de charge utile sous une aile de 3 m d''envergure.\n\n## Conception\nLe Bat fond son aile et son fuselage en une seule surface portante, pour réduire la traînée, économiser le carburant et allonger l''endurance. Sa cellule, faite surtout de composites carbone-époxy et de fibre de verre, est rigide et peu coûteuse à fabriquer, et sa signature visuelle comme radar se veut inférieure à la moyenne. Un moteur **Hirth** entraîne à l''arrière une hélice propulsive à cinq pales ; une version à carburant lourd existe aussi. Lancé par une catapulte pilotée par le logiciel de la station au sol, le drone revient se prendre dans un filet mobile grâce aux crochets de son nez, en récupération automatique guidée par GPS différentiel.\n\n## Carrière opérationnelle\nNorthrop Grumman redéveloppe le Bat pour accroître sa charge utile et son rayon d''action : le **Bat 14** a 4,3 m d''envergure, emporte jusqu''à 45 kg, monte à 5 200 m et tient l''air 18 heures. Le système tient en deux ensembles, l''un pour le lancement et la récupération, l''autre pour le drone et sa station au sol, transportables par MV-22, Humvee, C-130 ou hélicoptère. Le 12 août 2011, Northrop Grumman remporte un contrat de 26 millions de dollars pour des drones Sand Dragon B de catégorie Tier II, chargés de détecter les engins explosifs improvisés. En juin 2014, lors d''une expérimentation de la 4e flotte de l''US Navy dans le détroit de Floride, un Bat effectue son premier vol depuis un navire de la Navy et survole le navire rapide interarmées USNS Spearhead.\n\n## Place dans l''histoire\nLe Bat illustre la logique des drones tactiques modulaires : une cellule bon marché, des équipements du commerce faciles à entretenir et des capteurs interchangeables. Caméras de jour et infrarouges, capteurs électro-optiques, radar à synthèse d''ouverture, télémètre et désignateur laser, relais de communications, brouillage radar, détection chimique, biologique ou d''engins explosifs : la liste dépasse la seule reconnaissance. Northrop Grumman le propose aussi pour la surveillance des troubles à l''ordre public, des frontières, des oléoducs et des lignes électriques, ou pour la météorologie.',
    E'## Genesis\nThe Bat was born at **Swift Engineering** as the **Killer Bee**, and first flew on 14 March 2006. In April 2009 **Northrop Grumman** obtained the design and marketing rights from Swift and renamed it Bat. Designed first for the US armed forces, it is a medium-altitude drone intended above all for intelligence, surveillance and reconnaissance. The first version carried a 14 kg payload under a 3 m wing.\n\n## Design\nThe Bat blends its wing and fuselage into a single lifting surface to reduce drag, save fuel and extend endurance. Its airframe, made largely of carbon-epoxy and fibreglass composites, is rigid and cheap to manufacture, and its visual and radar signatures are meant to be lower than average. A **Hirth** engine drives a five-bladed pusher propeller at the rear; a heavy-fuel version is also available. Launched by a catapult controlled from the ground station software, the drone flies back into a mobile net, caught by the hooks in its nose, recovery being fully automatic and guided by differential GPS.\n\n## Operational career\nNorthrop Grumman redeveloped the Bat to increase its payload and range: the **Bat 14** has a 4.3 m span, carries up to 45 kg, climbs to 5,200 m and stays aloft for 18 hours. The system packs into two assemblies, one for launch and recovery, the other for the air vehicle and its ground station, transportable by MV-22, Humvee, C-130 or helicopter. On 12 August 2011 Northrop Grumman won a $26 million contract for Sand Dragon B Tier II drones able to detect improvised explosive devices. In June 2014, during a US Fourth Fleet experiment in the Straits of Florida, a Bat made its first flight off a Navy vessel, flying over the joint high-speed vessel USNS Spearhead.\n\n## Place in history\nThe Bat illustrates the logic of modular tactical drones: a cheap airframe, off-the-shelf equipment that is easy to maintain and a wide range of interchangeable sensors. Daylight and infrared cameras, electro-optical sensors, synthetic aperture radar, laser rangefinder and designator, communications relay, radar jamming, chemical, biological or explosive detection: the list goes beyond reconnaissance alone. Northrop Grumman also offers it for monitoring civil disturbances, borders, pipelines and power lines, or for meteorology.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2006-03-14',
    NULL,
    167,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NOR'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman Bat'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman Bat'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.7,
  wingspan          = 4.3,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 159,
  service_ceiling   = 5182,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Hirth',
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
  variants          = E'- **Killer Bee** : version d''origine de Swift Engineering, premier vol le 14 mars 2006\n- **Bat** (2009) : nom adopté après le rachat des droits par Northrop Grumman ; 3 m d''envergure, 14 kg de charge utile\n- **Bat 14** : version redéveloppée de 4,3 m d''envergure, jusqu''à 45 kg de charge, 18 heures d''endurance\n- **Version à carburant lourd** : motorisation proposée en option',
  variants_en       = E'- **Killer Bee**: Swift Engineering''s original version, first flight on 14 March 2006\n- **Bat** (2009): name adopted after Northrop Grumman acquired the rights; 3 m span, 14 kg payload\n- **Bat 14**: redeveloped version with a 4.3 m span, up to 45 kg of payload, 18 hours'' endurance\n- **Heavy-fuel version**: engine offered as an option',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Northrop_Grumman_Bat',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Lt. Jessica Crownover, U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Northrop Grumman Bat';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Northrop Grumman Bat';
