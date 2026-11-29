-- STC Orlan-10
--
-- Photo : Integrated Safety and Security Exhibition 2013 (500-45).jpg
--   licence CC BY-SA 4.0 — Vitaly V. Kuzmin
--   https://commons.wikimedia.org/wiki/File:Integrated_Safety_and_Security_Exhibition_2013_(500-45).jpg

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
    'Orlan-10',
    'Orlan-10',
    'STC Orlan-10',
    'STC Orlan-10',
    'Drone russe bon marché à appareil photo reflex, l''œil de l''artillerie du Donbass à l''invasion de l''Ukraine',
    'Cheap Russian drone with an SLR camera, the artillery''s eye from Donbas to the invasion of Ukraine',
    '/assets/airplanes/orlan-10.jpg',
    E'## Genèse\nL''Orlan-10 est un drone de reconnaissance développé pour les forces armées russes par le **Special Technology Center** (STC) de Saint-Pétersbourg. Il n''a rien de sophistiqué, et c''est sa force : bon marché et simple à mettre en œuvre, il vole trop haut pour les défenses antiaériennes à courte portée et coûte trop peu pour justifier l''emploi de coûteux missiles à longue portée. En 2013, un système de deux drones, avec catapulte, station de contrôle et rechanges, se vendait environ 5 millions de roubles, soit 150 000 dollars.\n\n## Conception\nSon fuselage en matériaux composites réduit sa signature radar. Lancé par une catapulte pliante et récupéré sous parachute, il emporte 6 kg de charge utile pour 15 kg au décollage, mû par un petit moteur à quatre temps **Saito FA-62B** de 0,71 kW. Il atteint 150 km/h, monte à 5 000 m, tient 16 heures et opère à 110 km de son poste. Son œil principal est un appareil photo reflex Canon du commerce, complété d''une caméra thermique. Les Orlan volent par deux ou trois : l''un observe entre 1 000 et 1 500 m, le deuxième brouille, le troisième relaie les données ; associés au système **Leer-3**, ils mènent aussi la guerre électronique contre les réseaux de téléphonie mobile.\n\n## Carrière opérationnelle\nPendant la **guerre du Donbass**, où les accords de Minsk interdisent la reconnaissance par drone, l''Ukraine en abat plusieurs : deux en juillet 2014 près de Zelenopillia et d''Amvrossiïvka, un autre le 13 octobre 2018 au canon d''un hélicoptère Mi-24 près de Lyssytchansk. En **Syrie**, l''armée de terre russe l''emploie pour la reconnaissance et la cartographie ; en novembre 2015, un Orlan-10 retrouve le survivant d''un Su-24M2 abattu. Au **Mali**, le 16 juillet 2022, l''État islamique au Grand Sahara abat dans la région de Ménaka un exemplaire du groupe Wagner. Lors de l''**invasion de l''Ukraine**, il règle les tirs de l''artillerie russe ; le site Oryx recense au moins 208 Orlan-10 abattus au 12 février 2025, dont un par un missile Martlet fourni par le Royaume-Uni.\n\n## Place dans l''histoire\nPlus de 1 000 Orlan-10 avaient été construits en 2018, en onze variantes, et le constructeur revendique en février 2024 une production de plus de 1 000 exemplaires par an. Les puces américaines, suisses et européennes retrouvées dans les épaves ont montré les limites des sanctions. L''Orlan-10 illustre le drone de guerre de masse : assez bon marché pour être perdu par centaines, assez utile pour que sa pénurie gêne l''artillerie russe, selon l''armée ukrainienne en décembre 2022.',
    E'## Genesis\nThe Orlan-10 is a reconnaissance drone developed for the Russian Armed Forces by the **Special Technology Center** (STC) in Saint Petersburg. There is nothing sophisticated about it, and that is its strength: cheap and simple to operate, it flies too high for short-range air defences and costs too little to justify expensive long-range missiles. In 2013 a system of two drones, with catapult, control station and spares, reportedly sold for 5 million roubles, about $150,000.\n\n## Design\nIts composite fuselage reduces its radar signature. Launched from a folding catapult and recovered by parachute, it carries a 6 kg payload for a 15 kg take-off weight, driven by a small **Saito FA-62B** four-stroke engine of 0.71 kW. It reaches 150 km/h, climbs to 5,000 m, stays aloft for 16 hours and operates 110 km from its station. Its main eye is an off-the-shelf Canon SLR camera, backed by a thermal camera. Orlans fly in twos or threes: one observes at 1,000 to 1,500 m, the second jams, the third relays the data; paired with the **Leer-3** system, they also wage electronic warfare against mobile phone networks.\n\n## Operational career\nIn the **war in Donbas**, where the Minsk agreements banned drone reconnaissance, Ukraine shot down several: two in July 2014 near Zelenopillia and Amvrosiivka, another on 13 October 2018 with the gun of a Mi-24 helicopter near Lysychansk. In **Syria** the Russian Ground Forces used it for reconnaissance and mapping; in November 2015 an Orlan-10 located the survivor of a downed Su-24M2. In **Mali**, on 16 July 2022, Islamic State in the Greater Sahara shot down a Wagner Group example in the Ménaka region. In the **invasion of Ukraine** it spots for Russian artillery; the Oryx website counted at least 208 Orlan-10s shot down by 12 February 2025, one of them by a British-supplied Martlet missile.\n\n## Place in history\nMore than 1,000 Orlan-10s had been built by 2018, in eleven variants, and in February 2024 the manufacturer claimed annual production of over 1,000. The American, Swiss and European chips found in wrecks exposed the limits of sanctions. The Orlan-10 epitomises the mass-produced war drone: cheap enough to be lost by the hundred, useful enough that a shortage hampered Russian artillery, according to the Ukrainian army in December 2022.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    NULL,
    NULL,
    150,
    600,
    (SELECT id FROM manufacturer WHERE code = 'STC'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique')),
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM missions WHERE name = 'Guerre électronique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM wars WHERE name = 'Guerre du Donbass')),
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne')),
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM wars WHERE name = 'Guerre du Sahel')),
((SELECT id FROM airplanes WHERE name = 'Orlan-10'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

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
  mtow              = 15,
  service_ceiling   = 5000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 110,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Saito FA-62B (0,71 kW, 0,95 ch)',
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
  variants          = E'- **Orlan-10** : drone de reconnaissance de base, 15 kg, 16 heures d''endurance, onze variantes en 2018\n- **Version d''attaque** : emporte quatre projectiles explosifs à fragmentation, signalée en Ukraine en 2022\n- **Moskit** : version de guerre électronique\n- **Complexe Leer-3** : véhicule de guerre électronique contrôlant jusqu''à trois Orlan-10 contre les réseaux GSM\n- **Orlan-30** : version agrandie de 2020 à désignateur laser, présentée à l''export en août 2023',
  variants_en       = E'- **Orlan-10**: basic reconnaissance drone, 15 kg, 16 hours'' endurance, eleven variants by 2018\n- **Strike version**: carries four high-explosive fragmentation projectiles, reported in Ukraine in 2022\n- **Moskit**: electronic warfare version\n- **Leer-3 complex**: electronic warfare vehicle controlling up to three Orlan-10s against GSM networks\n- **Orlan-30**: larger 2020 version with a laser designator, offered for export from August 2023',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Orlan-10',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/STC_Orlan-10',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Vitaly V. Kuzmin',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Orlan-10';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Orlan-10';
