-- BAE Systems Silver Fox
--
-- Photo : Silver Fox 03.jpg
--   licence Public domain — Daniel J. McLain, U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Silver_Fox_03.jpg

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
    'BAE Systems Silver Fox',
    'BAE Systems Silver Fox',
    'BAE Systems Silver Fox',
    'BAE Systems Silver Fox',
    'Petit drone à essence de 14 kg, une station pour dix appareils',
    'Small 14 kg petrol-powered drone, one ground station for ten aircraft',
    '/assets/airplanes/silver-fox.jpg',
    E'## Genèse\nLe **Silver Fox** est un petit drone de surveillance, capable de prendre des images aériennes de façon autonome. Il est conçu à l''origine par la société Advanced Ceramics Research (ACR), rachetée par **BAE Systems** en 2009. Sensintel rachète les programmes de drones de BAE en juin 2013, puis **Raytheon** rachète Sensintel en janvier 2015.\n\n## Conception\nPensé pour une surveillance peu coûteuse, il emporte des capteurs de quatre livres (environ 1,8 kg) au plus. Il fonctionne à l''essence, pèse une trentaine de livres (14 kg) et porte des capteurs électro-optiques et infrarouges qui donnent des images vidéo de jour comme de nuit, retransmises à une station au sol. Il décolle et se pose de façon autonome. Un seul poste peut piloter dix appareils à la fois. Long de 1,47 m pour 2,44 m d''envergure, il pèse 11 kg à vide, vole à 83 km/h en croisière, jusqu''à 93 km/h, et tient huit heures.\n\n## Carrière opérationnelle\nEn juillet 2013, l''armée de l''air colombienne achète trois Silver Fox avec lanceurs sur rail, stations au sol et systèmes vidéo. L''armée américaine a aussi déployé des Silver Fox dans le sud des Philippines, où ils ont participé aux opérations du conflit moro ; au moins un exemplaire a été capturé par des rebelles du MILF.\n\n## Place dans l''histoire\nLe Silver Fox appartient à la catégorie des petits drones de renseignement, de surveillance et de reconnaissance des forces américaines, et a changé trois fois de propriétaire entre 2009 et 2015.',
    E'## Genesis\nThe **Silver Fox** is a small surveillance drone able to take aerial images autonomously. It was originally developed by Advanced Ceramics Research (ACR), bought by **BAE Systems** in 2009. Sensintel bought BAE''s unmanned aircraft programmes in June 2013, then **Raytheon** bought Sensintel in January 2015.\n\n## Design\nDesigned for low-cost surveillance, it carries sensor payloads of up to four pounds (about 1.8 kg). It is petrol-powered, weighs about 30 lb (14 kg) and carries electro-optical and infrared sensors giving full-motion video by day and night, transmitted to a ground station. It takes off and lands autonomously. One station can operate ten aircraft at once. It is 1.47 m long with a 2.44 m wingspan, weighs 11 kg empty, cruises at 83 km/h, reaches 93 km/h and stays up eight hours.\n\n## Operational career\nIn July 2013 the Colombian Air Force bought three Silver Foxes with rail launchers, ground stations and video systems. The US military also deployed Silver Foxes to the southern Philippines, where they took part in operations in the Moro conflict; at least one was captured by MILF rebels.\n\n## Place in history\nThe Silver Fox belongs to the class of small intelligence, surveillance and reconnaissance drones of the American forces, and changed hands three times between 2009 and 2015.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    NULL,
    93,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BAE'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Silver Fox'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Silver Fox'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.47,
  wingspan          = 2.44,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 11,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur à essence (puissance non précisée)',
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
  variants          = E'- **Silver Fox** : drone de base, environ 14 kg, huit heures d''endurance\n- **Silver Fox colombien** : trois exemplaires achetés en juillet 2013, avec lanceurs sur rail et stations au sol',
  variants_en       = E'- **Silver Fox**: baseline drone, about 14 kg, eight hours'' endurance\n- **Colombian Silver Fox**: three bought in July 2013, with rail launchers and ground stations',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/BAE_Systems_Silver_Fox',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Daniel J. McLain, U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'BAE Systems Silver Fox';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'BAE Systems Silver Fox';
