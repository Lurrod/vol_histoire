-- TAI Aksungur
--
-- Photo : TAI Aksungur Teknofest2019 (1).jpg
--   licence CC BY-SA 4.0 — CeeGee
--   https://commons.wikimedia.org/wiki/File:TAI_Aksungur_Teknofest2019_(1).jpg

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
    'TAI Aksungur',
    'TAI Aksungur',
    'TAI Aksungur',
    'TAI Aksungur',
    'Drone bipoutre à moteurs diesel, le plus gros de TAI, chasseur de sous-marins en mer Égée',
    'TAI''s largest drone, a diesel-engined twin-boom that has hunted submarines in the Aegean',
    '/assets/airplanes/tai-aksungur.jpg',
    E'## Genèse\nPour la surveillance de longue durée, **Turkish Aerospace Industries** (TAI) développe à partir de sa famille **Anka** un drone bien plus lourd, d''abord appelé Anka-2 puis **Aksungur**, « gerfaut » en turc. Classé MALE, il reprend les systèmes de commande de l''Anka mais reçoit une cellule, une aile et un train neufs, conçus en 18 mois. Deux prototypes sont construits ; le premier vole le 20 mars 2019 pendant quatre heures et vingt minutes, décollage et atterrissage automatiques compris, et un second vol de trois heures suit le 3 avril.\n\n## Conception\nLe plus gros drone du constructeur adopte une formule bipoutre : sous l''aile haute de 24 m d''envergure, terminée par des ailettes, chaque nacelle moteur se prolonge en poutre de queue, et un plan horizontal relie les deux dérives. Deux moteurs diesel suralimentés **TEI-PD170** de 170 à 220 ch, conçus par Tusaş Engine Industries, entraînent des hélices tripales. Selon le constructeur, il emporte 750 kg à 7 600 m, pour 3 300 kg au décollage, et tient l''air 12 heures en mission d''attaque ou de patrouille maritime, 24 heures en renseignement électromagnétique. Six points d''emport de 150, 300 et 500 kg reçoivent munitions **MAM-L**, roquettes **Cirit**, bombes guidées **Teber** ou bouées acoustiques, et une liaison satellite permet d''opérer au-delà de l''horizon radio.\n\n## Carrière opérationnelle\nPrésenté au salon IDEF d''Istanbul le 30 avril 2019, l''Aksungur est livré pour la première fois à la marine turque le 20 octobre 2021. En octobre 2022, la Turquie le déploie en mer Égée pour larguer des bouées acoustiques à la recherche de sous-marins grecs. Il vole aussi au-dessus du nord de l''Irak dans le **conflit contre le PKK** : un appareil de la marine s''y écrase en novembre 2023, et en mai 2024 un Aksungur de l''armée de terre est abattu par le PKK dans la région des monts Qandil, pendant une opération antiterroriste. En août 2024, un autre est détruit près de Kirkouk par un système **Pantsir** de l''armée irakienne.\n\n## Place dans l''histoire\nEn mars 2023, douze exemplaires sont construits. Outre la marine, l''armée de l''air et la police turques, l''Aksungur équipe les gardes-frontières du Kirghizistan et l''armée de l''air tchadienne, qui en reçoivent deux chacun ; l''Algérie en commande six en octobre 2022, et l''Angola, le Niger et l''Ouzbékistan figurent parmi les clients annoncés. Il partage son avionique et son segment sol avec l''Anka et l''**Anka-3**, mais sa charge utile, 375 % plus lourde que celle de son prédécesseur, lui permet d''emporter à la fois capteurs, armes et équipements de guerre électronique.',
    E'## Genesis\nFor long-endurance surveillance, **Turkish Aerospace Industries** (TAI) developed from its **Anka** family a much heavier drone, first called Anka-2 and then **Aksungur**, Turkish for gyrfalcon. Classed as a MALE aircraft, it kept the Anka''s control systems but received a new airframe, wing and landing gear, designed in 18 months. Two prototypes were built; the first flew on 20 March 2019 for four hours and twenty minutes, including automatic take-off and landing, and a second three-hour flight followed on 3 April.\n\n## Design\nThe manufacturer''s largest drone uses a twin-boom layout: under the 24 m high-mounted wing, which ends in small winglets, each engine nacelle extends into a tail boom, and a horizontal tailplane joins the two fins. Two turbocharged **TEI-PD170** diesel engines of 170 to 220 hp, developed by Tusaş Engine Industries, drive three-bladed propellers. According to the manufacturer it carries 750 kg to 7,600 m, at a maximum take-off weight of 3,300 kg, and stays aloft 12 hours on attack or maritime patrol missions and 24 hours on signals intelligence. Six hardpoints rated at 150, 300 and 500 kg take **MAM-L** munitions, **Cirit** rockets, **Teber** guided bombs or sonobuoys, and a satellite link allows operation beyond line of sight.\n\n## Operational career\nUnveiled at the IDEF show in Istanbul on 30 April 2019, the Aksungur was first delivered to the Turkish Navy on 20 October 2021. In October 2022 Turkey deployed it over the Aegean Sea to drop sonobuoys in search of Greek submarines. It has also flown over northern Iraq in the **conflict with the PKK**: a navy example crashed there in November 2023, and in May 2024 an army Aksungur was shot down by the PKK in the Qandil Mountains region during a counter-terrorism operation. In August 2024 another was brought down near Kirkuk by an Iraqi Army **Pantsir** system.\n\n## Place in history\nBy March 2023 twelve had been built. Besides the Turkish navy, air force and police, the Aksungur equips the Kyrgyz Border Guard and the Chadian Air Force, which received two each; Algeria ordered six in October 2022, and Angola, Niger and Uzbekistan are among the announced customers. It shares its avionics and ground segment with the Anka and the **Anka-3**, but its payload, 375 per cent greater than its predecessor''s, lets it carry sensors, weapons and electronic warfare equipment at once.',
    (SELECT id FROM countries WHERE code = 'TUR'),
    NULL,
    '2019-03-20',
    '2021-10-20',
    NULL,
    6500,
    (SELECT id FROM manufacturer WHERE code = 'TAI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'TAI Aksungur'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'TAI Aksungur'), (SELECT id FROM armement WHERE name = 'MAM-L'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'TAI Aksungur'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'TAI Aksungur'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'TAI Aksungur'), (SELECT id FROM wars WHERE name = 'Conflit turco-kurde (PKK)'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.5,
  wingspan          = 24.2,
  height            = 3.84,
  wing_area         = NULL,
  empty_weight      = 1800,
  mtow              = 3300,
  service_ceiling   = 12192,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'TEI-PD170 (170 à 220 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 2019,
  production_end    = NULL,
  units_built       = 12,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **Prototypes** : deux exemplaires, premier vol le 20 mars 2019, présentés au salon IDEF le 30 avril 2019\n- **Version navale** : première livraison à la marine turque le 20 octobre 2021, patrouille maritime et largage de bouées acoustiques\n- **Versions terrestres** : armée de l''air, armée de terre et police turques, surveillance et frappe\n- **Export** : Kirghizistan et Tchad (deux chacun), six commandés par l''Algérie en octobre 2022',
  variants_en       = E'- **Prototypes**: two built, first flight on 20 March 2019, shown at the IDEF show on 30 April 2019\n- **Naval version**: first delivered to the Turkish Navy on 20 October 2021, maritime patrol and sonobuoy dropping\n- **Land versions**: Turkish air force, army and police, surveillance and strike\n- **Export**: Kyrgyzstan and Chad (two each), six ordered by Algeria in October 2022',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/TAI_Aksungur',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/TAI_Aksungur',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'CeeGee',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'TAI Aksungur';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'TAI Aksungur';
