-- UTVA Gavran 145
--
-- Photo : Gavran 145.jpg
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:Gavran_145.jpg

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
    'UTVA Gavran 145',
    'UTVA Gavran 145',
    'UTVA Gavran 145',
    'UTVA Gavran 145',
    'La munition rôdeuse serbe qui peut tourner dix heures au-dessus de sa cible',
    'The Serbian loitering munition that can circle its target for ten hours',
    '/assets/airplanes/utva-gavran-145.jpg',
    E'## Genèse\nLe **Gavran 145** (« corbeau » en serbe) est une munition rôdeuse serbe conçue par l''**Institut technique militaire** et fabriquée par **Utva**. Son premier vol date de 2021 d''après les données disponibles ; il est présenté au salon d''armement Eurosatory en 2022 et accepté en service dans l''armée de terre serbe en 2025.\n\n## Conception\nC''est un système entièrement autonome de surveillance à longue portée et de frappe de précision. Il est lancé depuis des conteneurs posés sur des camions ou des remorques, ce qui le rend très mobile. Long de 2,2 m pour 2,4 m d''envergure et 50 kg, il vole à 160 km/h, jusqu''à 2 000 m, sur 50 à 150 km, grâce à un moteur électrique. Il peut rôder jusqu''à dix heures au-dessus de la zone avant de frapper, ce qui limite les dommages collatéraux et permet d''annuler l''attaque. Sa caméra électro-optique suit la cible, et son ogive de 8 à 15 kg peut percer 1 000 mm de blindage homogène laminé. Selon ses concepteurs, il offre le meilleur rapport entre masse de l''engin et masse de charge de sa catégorie (30 à 50 kg).\n\n## Carrière opérationnelle\nL''armée de terre serbe, seul opérateur connu, l''accepte en service en 2025. Aucun emploi au combat n''est documenté. Les sources divergent sur plusieurs points : constructeur (Yugoimport SDPR dans certaines), motorisation (moteur à pistons et fusée de lancement dans d''autres), endurance (de 30 minutes à 5 heures selon les versions décrites) et filiation avec un missile baptisé NOVA-145.\n\n## Place dans l''histoire\nLe Gavran 145 place la Serbie parmi les pays qui disposent de leur propre munition rôdeuse, catégorie que la guerre en Ukraine a rendue banale. Il est entré en service la même année que le drone armé **Pegaz**, fruit du même institut et du même constructeur.',
    E'## Genesis\nThe **Gavran 145** (''raven'' in Serbian) is a Serbian loitering munition designed by the **Military Technical Institute** and built by **Utva**. Its first flight dates from 2021 according to the available data; it was shown at the Eurosatory arms fair in 2022 and accepted into Serbian Army service in 2025.\n\n## Design\nIt is a fully autonomous system for long-range surveillance and precision strikes. It is launched from canisters on trucks or trailers, which makes it highly mobile. Measuring 2.2 m long with a 2.4 m span and weighing 50 kg, it flies at 160 km/h, up to 2,000 m, over 50 to 150 km, on an electric motor. It can loiter for up to ten hours over the area before striking, which limits collateral damage and allows the attack to be called off. Its electro-optical camera tracks the target, and its 8 to 15 kg warhead can penetrate 1,000 mm of rolled homogeneous armour. According to its designers it has the best ratio of aircraft mass to payload mass in its class (30 to 50 kg).\n\n## Operational career\nThe Serbian Army, the only known operator, accepted it into service in 2025. No combat use is documented. Sources diverge on several points: the manufacturer (Yugoimport SDPR in some), the powerplant (piston engine and a launch rocket in others), the endurance (from 30 minutes to 5 hours depending on the version described) and a link to a missile called NOVA-145.\n\n## Place in history\nThe Gavran 145 puts Serbia among the countries with their own loitering munition, a category the war in Ukraine has made commonplace. It entered service the same year as the armed drone **Pegaz**, the product of the same institute and the same manufacturer.',
    (SELECT id FROM countries WHERE code = 'SRB'),
    NULL,
    '2021-01-01',
    '2025-01-01',
    160,
    150,
    (SELECT id FROM manufacturer WHERE code = 'UTVA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Gavran 145'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Gavran 145'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'UTVA Gavran 145'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.2,
  wingspan          = 2.4,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 50,
  service_ceiling   = 2000,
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
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Gavran 145** : version de base, ogive de 8 à 15 kg, 50 kg\n- **Gavran-2** : version à ogive plus lourde, jusqu''à 20 kg, d''après certaines sources\n- **Lancement par conteneurs** : jusqu''à 18 conteneurs sur un châssis de camion TAM, d''après certaines sources',
  variants_en       = E'- **Gavran 145**: base version, 8 to 15 kg warhead, 50 kg\n- **Gavran-2**: heavier-warhead version, up to 20 kg, according to some sources\n- **Canister launch**: up to 18 canisters on a TAM truck chassis, according to some sources',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Gavran-145',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Gavran_145',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'UTVA Gavran 145';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'UTVA Gavran 145';
