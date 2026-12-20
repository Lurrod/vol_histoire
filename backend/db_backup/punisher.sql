-- Punisher UCAV
--
-- Photo : Flight Punisher Drone.jpg
--   licence CC BY-SA 4.0 — Максим Суботін
--   https://commons.wikimedia.org/wiki/File:Flight_Punisher_Drone.jpg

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
    'Punisher',
    'Punisher',
    'Punisher UCAV',
    'Punisher UCAV',
    'Le drone de combat lancé à la catapulte, conçu par d''anciens combattants et financé en partie par des dons',
    'The catapult-launched combat drone designed by Ukrainian veterans and partly funded by private donations',
    '/assets/airplanes/punisher-ucav.jpg',
    E'## Genèse\nLe **Punisher** est un drone de combat polyvalent conçu par d''anciens combattants ukrainiens. Son développement commence en 2015, pour soutenir les forces armées dans la guerre russo-ukrainienne ; la production et la formation des équipages démarrent en 2016. Depuis 2019, le système est livré à l''armée ukrainienne, en partie grâce à des financements de particuliers ; les forces armées le commandent officiellement à partir du 18 août 2023.\n\n## Conception\nUn système comprend deux drones, une catapulte, une station de contrôle au sol et trois jeux de batteries. Le drone mesure 1,47 m pour 2,92 m d''envergure et 7,5 kg au décollage ; il emporte 2,5 kg de charge, avec un rayon de 45 km. La catapulte le lance jusqu''à 400 m d''altitude, sans bruit ni traînée thermique, ce qui gêne sa détection par la défense antiaérienne. Trois conteneurs de charge modulaires, brevetés, portent chacun une bombe non guidée de 75 mm et de 2,5 kg : à fragmentation, à charge creuse, ou les deux. Le ciblage et la navigation sont répartis entre le drone et la station, de sorte que les données sont protégées en cas de perte ou de capture.\n\n## Carrière opérationnelle\nChaque système est servi par trois militaires : un pilote externe, un opérateur et un technicien. Plus de 100 équipages ont été formés ; en 2022, plus de 230 drones avaient été employés au combat. Le Punisher est prévu pour la reconnaissance aérienne, les actions spéciales derrière les lignes ennemies, la logistique, la recherche et le sauvetage, et les opérations psychologiques ; il a été présenté à l''exposition DSEI de Londres en 2023.\n\n## Place dans l''histoire\nLe Punisher illustre un système né de l''initiative de combattants, financé en partie par des dons, puis adopté officiellement par l''armée. Sa conception répond à un besoin simple : un drone peu coûteux à l''emploi, dont les pièces rares se réutilisent et dont les conteneurs de charge restent bon marché à fabriquer.',
    E'## Genesis\nThe **Punisher** is a multi-purpose combat drone designed by Ukrainian combat veterans. Development began in 2015 to support the armed forces in the Russo-Ukrainian war; production and crew training started in 2016. Since 2019 the system has been supplied to the Ukrainian army, partly funded by private individuals; the armed forces officially contracted it from 18 August 2023.\n\n## Design\nOne system comprises two drones, a catapult, a ground control station and three sets of batteries. The drone is 1.47 m long with a 2.92 m wingspan and a 7.5 kg take-off weight; it carries a 2.5 kg payload, with a radius of 45 km. The catapult launches it to an altitude of 400 m, quietly and without a heat trail, which makes it hard for air defences to detect. Three modular, patented payload containers each carry a 75 mm, 2.5 kg unguided bomb: fragmentation, shaped-charge, or both. Targeting and navigation are split between the drone and the station, so the data are protected if the drone is lost or captured.\n\n## Operational career\nEach system is run by three servicemen: an external pilot, an operator and a technician. More than 100 crews have been trained; by 2022 more than 230 drones had been used in combat. The Punisher is intended for aerial reconnaissance, special operations behind enemy lines, logistics, search and rescue and psychological operations; it was shown at the DSEI exhibition in London in 2023.\n\n## Place in history\nThe Punisher illustrates a system born from the initiative of combatants, partly funded by donations, then officially adopted by the army. Its design answers a simple need: a drone that is cheap to operate, whose scarce parts are reused and whose payload containers are inexpensive to make.',
    (SELECT id FROM countries WHERE code = 'UKR'),
    '2015-01-01',
    NULL,
    '2019-01-01',
    198,
    45,
    (SELECT id FROM manufacturer WHERE code = 'UADY'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Punisher'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Punisher'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Punisher'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.47,
  wingspan          = 2.92,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 7.5,
  service_ceiling   = NULL,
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
  production_start  = 2016,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **UB-F1-75HE Gamechanger** : conteneur à bombe de 75 mm à fragmentation, contre le personnel, les véhicules légers et les postes de commandement\n- **UB-F2-75HEAT Nutcracker** : conteneur à bombe à charge creuse, contre les matériels lourds et les postes fortifiés\n- **UB-F3-75HEI BBQ** : conteneur à charge mixte, fragmentation et charge creuse',
  variants_en       = E'- **UB-F1-75HE Gamechanger**: container with a 75 mm fragmentation bomb, against troops, light vehicles and command posts\n- **UB-F2-75HEAT Nutcracker**: shaped-charge bomb container, against heavy equipment and fortified posts\n- **UB-F3-75HEI BBQ**: mixed-effect container, fragmentation and shaped charge',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Punisher_(drone)',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Максим Суботін',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Punisher';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Punisher';
