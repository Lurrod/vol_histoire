-- ZALA Lancet (Izdeliye 51 / 52)
--
-- Photo : Army-2020-314.JPG
--   licence CC0 — Nickel nitride
--   https://commons.wikimedia.org/wiki/File:Army-2020-314.JPG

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
    'ZALA Lancet',
    'ZALA Lancet',
    'ZALA Lancet (Izdeliye 51 / 52)',
    'ZALA Lancet (Izdeliye 51 / 52)',
    'La munition rôdeuse russe à ailes en croix, chasseuse d''artillerie ukrainienne depuis 2022',
    'The Russian cruciform-winged loitering munition that has hunted Ukrainian artillery since 2022',
    '/assets/airplanes/zala-lancet.jpg',
    E'## Genèse\nLe **Lancet** est une munition rôdeuse développée par **ZALA Aero Group**, filiale du groupe **Kalachnikov**, pour les forces armées russes, sous les désignations officielles Izdeliye 51 et Izdeliye 52. Il prolonge le **Koub-BLA**, une munition rôdeuse en aile volante du même constructeur. Ses essais s''achèvent en 2019, année où il est dévoilé, en juin, au salon Armée-2019 de Moscou. Son concepteur en chef, **Alexandre Zakharov**, lui prête aussi un rôle de « mine aérienne », capable de plonger sur un drone adverse en vol.\n\n## Conception\nAvec son fuselage de missile et ses deux paires d''ailes en croix montées en tandem, le Lancet est poussé par une hélice bipale et un moteur électrique, et décolle d''une catapulte, à terre comme depuis un navire. Guidé par une caméra montée dans le nez, il reste piloté jusqu''au bout : il plonge à 300 km/h et l''opérateur vise la partie la plus vulnérable de la cible. Le Lancet-3 pèse 12 kg au décollage, emporte 3 kg d''explosif, vole 40 minutes et frappe jusqu''à 40 km. Estimé à environ 3 millions de roubles (35 000 dollars), il dépend d''électronique occidentale, dont un module **Nvidia Jetson TX2**.\n\n## Carrière opérationnelle\nTesté au combat en **Syrie** au moins depuis novembre 2020, le Lancet y frappe en avril 2021 les positions de Hayat Tahrir al-Cham dans le gouvernorat d''Idlib. Le 8 juin 2022, Rostec annonce son engagement dans l''**invasion de l''Ukraine**, où il devient une arme de précision contre les cibles de valeur, souvent repérées au préalable par un drone **Orlan** : systèmes antiaériens **S-300** et **Bouk**, obusiers **M777** ou **CAESAR**, chars et, le 4 novembre 2022, une canonnière de la classe Gyurza-M, sa première cible navale. En septembre 2023, des sources russes lui attribuent un **MiG-29** frappé au sol à Dolgintsevo, à quelque 70 km du front. Au 28 février 2024, le site russe LostArmour recense 1 163 frappes depuis juillet 2022, dont 363 cibles détruites et 615 gravement endommagées.\n\n## Place dans l''histoire\nLe 1er novembre 2023, le ministère britannique de la Défense le range parmi les nouvelles capacités russes les plus efficaces de l''année, et le général ukrainien **Valeri Zaloujny** le juge difficile à contrer. L''Ukraine lui oppose des cages grillagées autour de ses canons, des leurres puis, à partir de 2024, des drones d''interception. La production aurait triplé en 2023, et la version **Izdeliye 53**, lancée d''un tube et capable de choisir seule ses cibles, entre en action en octobre 2023. Le Lancet reçoit enfin une autorisation d''exportation en février 2026.',
    E'## Genesis\nThe **Lancet** is a loitering munition developed by **ZALA Aero Group**, part of the **Kalashnikov Concern**, for the Russian Armed Forces, under the official designations Izdeliye 51 and Izdeliye 52. It follows on from the **Kub-BLA**, a flying-wing loitering munition from the same maker. Its trials ended in 2019, the year it was unveiled, in June, at the ARMY-2019 expo in Moscow. Its chief designer, **Alexander Zakharov**, also gives it an ''air mining'' role, diving onto an enemy drone in flight.\n\n## Design\nWith its missile-like fuselage and two sets of cruciform wings mounted in tandem, the Lancet is driven by a two-bladed propeller and an electric motor, and is launched from a catapult, on land or from a ship. Guided by a nose-mounted camera, it remains under control until the end: it dives at 300 km/h and the operator aims at the most vulnerable part of the target. The Lancet-3 weighs 12 kg at take-off, carries 3 kg of explosive, flies for 40 minutes and strikes out to 40 km. Estimated at about 3 million roubles ($35,000), it relies on Western electronics, including an **Nvidia Jetson TX2** module.\n\n## Operational career\nCombat-tested in **Syria** since at least November 2020, the Lancet struck Tahrir al-Sham positions in Idlib Governorate in April 2021. On 8 June 2022 Rostec announced its deployment in the **invasion of Ukraine**, where it became a precision weapon against high-value targets, often located beforehand by an **Orlan** drone: **S-300** and **Buk** air defence systems, **M777** or **CAESAR** howitzers, tanks and, on 4 November 2022, a Gyurza-M-class gunboat, its first naval target. In September 2023 Russian sources credited it with a **MiG-29** hit on the ground at Dolgintsevo, some 70 km from the front. By 28 February 2024 the Russian website LostArmour counted 1,163 strikes since July 2022, with 363 targets destroyed and 615 badly damaged.\n\n## Place in history\nOn 1 November 2023 the British Ministry of Defence ranked it among Russia''s most effective new capabilities of the year, and Ukrainian commander-in-chief **Valerii Zaluzhnyi** judged it hard to counter. Ukraine answered with wire cages around its guns, decoys and, from 2024, interceptor drones. Production reportedly tripled in 2023, and the **Izdeliye 53** version, tube-launched and able to choose its own targets, went into action in October 2023. The Lancet finally received export authorisation in February 2026.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    NULL,
    '2020-11-01',
    110,
    40,
    (SELECT id FROM manufacturer WHERE code = 'ZALA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA Lancet'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'ZALA Lancet'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA Lancet'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'ZALA Lancet'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA Lancet'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne')),
((SELECT id FROM airplanes WHERE name = 'ZALA Lancet'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 12,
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
  unit_cost_usd     = 35000,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Lancet-1** : version initiale, 5 kg au décollage, 1 kg de charge, 30 minutes d''autonomie, ailes toutes de même taille\n- **Lancet-3** : version agrandie, 12 kg au décollage, 3 kg de charge, 40 minutes d''autonomie, jusqu''à 110 km/h\n- **Izdeliye 51 / 52** : désignations de la grande version et de la petite à charge de 3 kg, cette dernière dotée en mars 2023 d''une charge plus lourde et d''un nouveau guidage optronique\n- **Izdeliye 53** : lancement par tube contenant jusqu''à quatre munitions, choix autonome des cibles, 5 kg de charge, engagé à partir d''octobre 2023\n- **Lanceur portable jetable** : en production en série en janvier 2026, il permet à un seul homme de lancer la munition',
  variants_en       = E'- **Lancet-1**: initial version, 5 kg at take-off, 1 kg payload, 30 minutes'' endurance, all wings the same size\n- **Lancet-3**: enlarged version, 12 kg at take-off, 3 kg payload, 40 minutes'' endurance, up to 110 km/h\n- **Izdeliye 51 / 52**: designations of the larger version and of the smaller one with a 3 kg warhead, the latter given a heavier warhead and new electro-optical guidance in March 2023\n- **Izdeliye 53**: tube launcher holding up to four munitions, autonomous target selection, 5 kg payload, in action from October 2023\n- **Disposable portable launcher**: in series production in January 2026, it lets a single soldier launch the munition',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/ZALA_Lancet',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/ZALA_Lancet',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Nickel nitride',
  image_licence     = 'CC0'
WHERE name = 'ZALA Lancet';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'ZALA Lancet';
