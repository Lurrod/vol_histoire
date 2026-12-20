-- AISA I-115 Garrapata
--
-- Photo : AISA I-115 "GARRAPATA" E.9.JPG
--   licence CC BY-SA 4.0 — Smolik
--   https://commons.wikimedia.org/wiki/File:AISA_I-115_%22GARRAPATA%22_E.9.JPG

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
    'AISA I-115',
    'AISA I-115',
    'AISA I-115 Garrapata',
    'AISA I-115 Garrapata',
    'Entraîneur tout en bois de l''armée de l''air espagnole, surnommé Garrapata, la tique',
    'All-wood trainer of the Spanish Air Force, nicknamed Garrapata, the tick',
    '/assets/airplanes/aisa-i115.jpg',
    E'## Genèse\nL''**I-115** est le développement militaire de l''I-11, avion civil monomoteur à sièges côte à côte qui a volé en 1951. Celui-ci avait été conçu par Iberavia et construit par **AISA** (*Aeronáutica Industrial S.A.*), qui a ensuite absorbé Iberavia. L''armée de l''air espagnole veut pour ses entraîneurs des sièges en tandem.\n\n## Conception\nL''I-115 garde le train à roulette de queue de l''I-11B, mais il est plus long, d''envergure un peu plus grande et nettement plus lourd : il faut plus de puissance, d''où un moteur en ligne inversé **ENMA Tigre** de 150 ch. Comme l''I-11, c''est un avion entièrement en bois : voilure à deux longerons revêtue de contreplaqué, dièdre de 6°, ailerons et volets entoilés, volets à fente, ailerons différentiels qui s''abaissent avec les volets, fuselage monocoque en bois. Les deux cockpits en tandem sont abrités sous une longue verrière aux sections coulissantes indépendantes ; les doubles commandes et l''instrumentation prévoient le vol sans visibilité. Le train est fixe et non caréné, avec une roulette de queue orientable. Le premier prototype vole le 20 juin 1952.\n\n## Carrière opérationnelle\nEnviron 200 I-115 sont livrés à l''armée de l''air espagnole, dont 150 au printemps 1956, date à laquelle 150 autres sont commandés. Ils portent d''abord la désignation EE.6, pour *Escuela Elemental* (instruction élémentaire), puis E.9 (*Entrenamiento*) quand cette catégorie disparaît. Le type sert de 1956 à 1976. On lui reproche son comportement en vrille et son poids ; son surnom non officiel de **Garrapata** (la tique) viendrait de sa réticence à quitter le sol. La plupart ont le Tigre, quelques appareils de fin de série un de Havilland Gipsy Major de 145 ch, d''autres un Lycoming O-435-A de 190 ch.\n\n## Place dans l''histoire\nBeaucoup d''I-115 ont été vendus à des civils après leur carrière militaire. En 2014, sept figuraient encore sur le registre civil espagnol ; trois d''entre eux, conservés dans des musées, ont volé jusqu''en 2009 au moins.',
    E'## Genesis\nThe **I-115** was the military development of the I-11, a single-engined civil aircraft with side-by-side seats that first flew in 1951. The I-11 had been designed by Iberavia and built by **AISA** (*Aeronáutica Industrial S.A.*), which later took Iberavia over. The Spanish Air Force wanted tandem seating for its trainers.\n\n## Design\nThe I-115 kept the tailwheel undercarriage of the I-11B, but it was longer, slightly greater in span and considerably heavier: more power was needed, hence a 150 hp inverted inline **ENMA Tigre** engine. Like the I-11 it was an all-wood aircraft: a two-spar wing with plywood skin, 6° dihedral, fabric-covered ailerons and flaps, slotted flaps, differential ailerons that drooped with the flaps, and a wooden monocoque fuselage. The two tandem cockpits were enclosed by a long glazed cover with independent sliding sections; dual controls and instrumentation included provision for blind flying. The undercarriage was fixed and unfaired, with a steerable tailwheel. The first prototype flew on 20 June 1952.\n\n## Operational career\nAbout 200 I-115s were delivered to the Spanish Air Force, 150 of them by the spring of 1956, when another 150 were ordered. They were first designated EE.6, for *Escuela Elemental* (elementary training), then E.9 (*Entrenamiento*) when that category was dropped. The type served from 1956 to 1976. It was criticised for its spinning behaviour and its weight; its unofficial nickname **Garrapata** (the tick) is said to describe its reluctance to leave the ground. Most had the Tigre, some late-production aircraft a 145 hp de Havilland Gipsy Major, others a 190 hp Lycoming O-435-A.\n\n## Place in history\nMany I-115s were sold to civilians at the end of their military service. In 2014 seven were still on the Spanish civil register; three of them, kept in museums, had flown until at least 2009.',
    (SELECT id FROM countries WHERE code = 'ESP'),
    NULL,
    '1952-06-20',
    '1956-01-01',
    240,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AISA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'AISA I-115'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.35,
  wingspan          = 9.54,
  height            = 2.1,
  wing_area         = 14.0,
  empty_weight      = 612,
  mtow              = 900,
  service_ceiling   = 4400,
  climb_rate        = 3.48,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'ENMA Tigre G-IV-B (150 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 200,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **I-115 (EE.6, puis E.9)** : version de série à moteur ENMA Tigre de 150 ch\n- **Fin de série** : moteur de Havilland Gipsy Major de 145 ch pour certains, Lycoming O-435-A de 190 ch pour d''autres',
  variants_en       = E'- **I-115 (EE.6, later E.9)**: production version with 150 hp ENMA Tigre engine\n- **Late production**: 145 hp de Havilland Gipsy Major for some, 190 hp Lycoming O-435-A for others',

  -- Strate 4 : qualitatif
  nickname          = 'Garrapata',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/AISA_I-115',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Smolik',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'AISA I-115';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'AISA I-115';
