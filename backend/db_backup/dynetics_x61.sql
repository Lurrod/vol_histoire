-- Dynetics X-61A Gremlins
--
-- Photo : GremlinsFlightTestNovember2019.jpg
--   licence Public domain — DARPA
--   https://commons.wikimedia.org/wiki/File:GremlinsFlightTestNovember2019.jpg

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
    'Dynetics X-61 Gremlins',
    'Dynetics X-61 Gremlins',
    'Dynetics X-61A Gremlins',
    'Dynetics X-61A Gremlins',
    'Drone d''essai conçu pour être cueilli en plein vol par un C-130, puis réutilisé',
    'Test drone designed to be plucked from the sky by a C-130 and flown again',
    '/assets/airplanes/dynetics-x61.jpg',
    E'## Genèse\nLe programme **Gremlins** de la **DARPA** part d''une idée simple : plutôt que de perdre un drone à chaque mission, le récupérer en plein vol pour le réutiliser. L''agence veut démontrer un engin sans pilote bon marché, doté de commandes de vol et d''une navigation numériques, qu''un avion de transport modifié vient reprendre à bord une fois sa tâche accomplie. **Dynetics** figure parmi les quatre industriels retenus pour la phase I en 2016, puis remporte la phase III en avril 2018. Son engin reçoit la désignation **X-61A**.\n\n## Conception\nLe X-61A est un fuseau de 4,2 m de long pour 3,47 m d''envergure, mû par un petit turboréacteur double flux **Williams F107** de 3,1 kN qui le pousse jusqu''à Mach 0,6. Il peut emporter 65,7 kg de charge utile : capteurs électro-optiques, imageurs infrarouges, systèmes de guerre électronique, voire armes. Il a été pensé pour rester compatible avec les équipements de lancement et de soutien au sol existants. Semi-autonome, il permet à un seul opérateur, installé dans l''avion-mère ou au sol, de contrôler jusqu''à huit appareils à la fois.\n\n## Essais\nCinq X-61A sont construits. Le 5 juillet 2019, un séisme près de China Lake endommage une partie du matériel d''essai du premier exemplaire et retarde le programme. Le premier vol captif, sous un **Lockheed C-130A Hercules** servant d''avion-mère, a lieu en novembre 2019. Le premier vol libre, le 17 janvier 2020, se déroule bien, mais le parachute principal ne s''ouvre pas à la récupération et l''engin est perdu. En août 2020, un deuxième vol de plus de deux heures, avec rendez-vous et vol en formation derrière le C-130, s''achève cette fois par une récupération sous parachute. En octobre 2021, la DARPA annonce qu''un C-130 spécialement équipé a récupéré un X-61A en plein vol.\n\n## Place dans l''histoire\nLe X-61A prolonge une idée ancienne : le **Ryan Firebee** était lui aussi conçu pour être lancé et récupéré en vol. Sa nouveauté tient à l''échelle visée, celle de groupes d''engins peu coûteux, contrôlés à plusieurs par un seul opérateur, qui reviennent vers leur avion-mère au lieu d''être consommés. La récupération d''octobre 2021 a apporté la démonstration que le programme cherchait : un avion de transport peut reprendre à bord un drone en plein vol.',
    E'## Genesis\nDARPA''s **Gremlins** programme started from a simple idea: rather than losing a drone on every mission, recover it in mid-air and use it again. The agency wanted to demonstrate a low-cost unmanned vehicle with digital flight controls and navigation, which a modified transport aircraft would take back on board once its task was done. **Dynetics** was one of four companies awarded a Phase I contract in 2016, and won the Phase III contract in April 2018. Its vehicle was designated **X-61A**.\n\n## Design\nThe X-61A is a slender body 4.2 m long with a 3.47 m wingspan, powered by a small **Williams F107** turbofan of 3.1 kN that takes it to Mach 0.6. It can carry 65.7 kg of payload: electro-optical sensors, infrared imagers, electronic warfare systems, even weapons. It was designed to remain compatible with existing launch and ground support equipment. Being semi-autonomous, it lets a single controller, either in the mothership or on the ground, handle up to eight vehicles at once.\n\n## Testing\nFive X-61As were built. On 5 July 2019 an earthquake near China Lake damaged some of the first vehicle''s test equipment and delayed the programme. The first captive flight, under a **Lockheed C-130A Hercules** acting as mothership, took place in November 2019. The first free flight, on 17 January 2020, went well, but the main parachute failed to deploy during recovery and the vehicle was lost. In August 2020 a second flight of more than two hours, including rendezvous and formation flight behind the C-130, ended this time with a successful parachute recovery. In October 2021 DARPA announced that a specially equipped C-130 had recovered an X-61A in mid-air.\n\n## Place in history\nThe X-61A extends an old idea: the **Ryan Firebee** was also designed to be launched and recovered in flight. Its novelty lies in the scale it aims at, that of groups of cheap vehicles, several of them controlled by a single operator, returning to their mothership instead of being expended. The October 2021 recovery provided the demonstration the programme was after: a transport aircraft can take a drone back on board in mid-air.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2016-01-01',
    '2020-01-17',
    NULL,
    637,
    560,
    (SELECT id FROM manufacturer WHERE code = 'DYN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Dynetics X-61 Gremlins'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique')),
((SELECT id FROM airplanes WHERE name = 'Dynetics X-61 Gremlins'), (SELECT id FROM tech WHERE name = 'Récupération en vol'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Dynetics X-61 Gremlins'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 4.2,
  wingspan          = 3.47,
  height            = 0.52,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 680,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Williams F107',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 3.1,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 2019,
  production_end    = NULL,
  units_built       = 5,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **X-61A** : désignation des cinq exemplaires construits pour la DARPA\n- **Premier vol libre** (17 janvier 2020) : engin perdu, parachute principal non déployé\n- **Vol d''août 2020** : plus de deux heures, vol en formation avec le C-130, récupération sous parachute\n- **Récupération en vol** (octobre 2021) : X-61A repris à bord par un C-130 spécialement équipé',
  variants_en       = E'- **X-61A**: designation of the five vehicles built for DARPA\n- **First free flight** (17 January 2020): vehicle lost when the main parachute failed to deploy\n- **August 2020 flight**: more than two hours, formation flight with the C-130, parachute recovery\n- **Mid-air recovery** (October 2021): X-61A taken back on board by a specially equipped C-130',

  -- Strate 4 : qualitatif
  nickname          = 'Gremlins',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Dynetics_X-61_Gremlins',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'DARPA',
  image_licence     = 'Public domain'
WHERE name = 'Dynetics X-61 Gremlins';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Dynetics X-61 Gremlins';
