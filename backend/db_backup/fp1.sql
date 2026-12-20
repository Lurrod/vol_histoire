-- Fire Point FP-1
--
-- Photo : FP1-2 MSPO2026 2.jpg
--   licence CC BY-SA 4.0 — Michał Derela
--   https://commons.wikimedia.org/wiki/File:FP1-2_MSPO2026_2.jpg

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
    'Fire Point FP-1',
    'Fire Point FP-1',
    'Fire Point FP-1',
    'Fire Point FP-1',
    'Le drone d''attaque ukrainien produit à une centaine d''exemplaires par jour, vu sur Omsk à plus de 2 500 km',
    'The Ukrainian attack drone built at around a hundred a day, reported over Omsk more than 2,500 km away',
    '/assets/airplanes/fire-point-fp1.jpg',
    E'## Genèse\nLe **FP-1** est un drone d''attaque à sens unique ukrainien à longue portée, conçu et produit par l''entreprise **Fire Point**. Le programme naît à la mi-2022, chez d''anciens ingénieurs aérospatiaux et analystes de défense, avec un but précis : un drone d''attaque jetable, peu coûteux et performant. Les premiers prototypes opérationnels volent au début de 2024.\n\n## Conception\nLe FP-1 est un engin à fuselage mince, à ailes droites fixes, entraîné par un moteur bicylindre à hélice et lancé par un propulseur à poudre. Il emporte une ogive modulaire de 60 à 120 kg, à fragmentation ou à charge creuse. Sa cellule fait appel à des matériaux absorbant les ondes radar ; sa navigation repose sur des centrales inertielles complétées par un guidage satellite, avec des protections contre le brouillage, et son guidage serait assisté par intelligence artificielle. La portée annoncée est de 1 600 km.\n\n## Carrière opérationnelle\nLa production en série commence en octobre 2024, dans des installations discrètes près de Kyiv. À la mi-2025, Fire Point est passé de 30 à plus de 100 exemplaires par jour et déclare plus de 5 000 drones fabriqués. Le drone est crédité de frappes sur des dépôts de munitions, des postes de commandement et des batteries antiaériennes, à plus de 1 200 km. Le 12 mai 2026, un FP-1/2 attaque un système de défense aérienne en Crimée avec des missiles non guidés, une première ; des images montrent le lancement de l''un des quatre missiles fixés sous ses ailes. Le 6 juillet 2026, des drones rapportés comme des FP-1 parcourent plus de 2 500 km et touchent la raffinerie d''Omsk, la plus grande de Russie.\n\n## Place dans l''histoire\nSelon les analystes, la capacité de l''Ukraine à perturber la logistique russe à l''arrière tient au rapport coût-efficacité du FP-1 : de 55 000 à 75 000 dollars l''unité selon le dirigeant de Fire Point, contre 200 000 dollars pour des systèmes comparables. Les sources divergent sur la portée maximale : un modèle amélioré serait capable de 3 400 km.',
    E'## Genesis\nThe **FP-1** is a Ukrainian long-range one-way attack drone designed and built by the company **Fire Point**. The programme began in mid-2022, with former aerospace engineers and defence analysts, and a precise aim: an expendable, low-cost, high-performance attack drone. The first operational prototypes flew in early 2024.\n\n## Design\nThe FP-1 has a slender fuselage and fixed straight wings, driven by a two-cylinder engine turning a propeller and launched with a solid rocket booster. It carries a modular 60 to 120 kg warhead, fragmentation or shaped-charge. Its airframe uses radar-absorbent materials; navigation relies on inertial systems backed by satellite guidance, with protection against jamming, and its guidance is said to be AI-assisted. The advertised range is 1,600 km.\n\n## Operational career\nSeries production began in October 2024 at discreet facilities near Kyiv. By mid-2025 Fire Point had raised output from 30 to more than 100 a day and reported more than 5,000 drones built. The drone is credited with hitting ammunition depots, command posts and air-defence batteries at ranges above 1,200 km. On 12 May 2026 a Ukrainian FP-1/2 attacked an air-defence system in Crimea with unguided missiles, a first; footage showed it launching one of four missiles attached to its wings. On 6 July 2026 drones reported to be FP-1s flew more than 2,500 km and hit the Omsk refinery, the largest in Russia.\n\n## Place in history\nAnalysts attribute Ukraine''s ability to disrupt Russian rear-area logistics to the FP-1''s cost-effectiveness: US$55,000 to $75,000 a unit according to Fire Point''s chief executive, against $200,000 for comparable systems. Sources differ on its maximum range: an improved model is said to be capable of 3,400 km.',
    (SELECT id FROM countries WHERE code = 'UKR'),
    '2022-07-01',
    '2024-01-01',
    '2024-10-01',
    NULL,
    2500,
    (SELECT id FROM manufacturer WHERE code = 'FIRE'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fire Point FP-1'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fire Point FP-1'), (SELECT id FROM missions WHERE name = 'Frappe stratégique')),
((SELECT id FROM airplanes WHERE name = 'Fire Point FP-1'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Fire Point FP-1'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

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
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur à pistons bicylindre',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 2024,
  production_end    = NULL,
  units_built       = 5000,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **FP-1** : drone d''attaque à sens unique à ogive de 60 à 120 kg, produit en série depuis octobre 2024\n- **FP-1/2** : version à quatre missiles non guidés sous les ailes, employée en Crimée le 12 mai 2026\n- **Version à drones FPV** : emport de deux drones FPV largables sur les ailes\n- **Modèle amélioré** : portée de 3 400 km annoncée par une source',
  variants_en       = E'- **FP-1**: one-way attack drone with a 60 to 120 kg warhead, in series production since October 2024\n- **FP-1/2**: version with four unguided missiles under the wings, used in Crimea on 12 May 2026\n- **FPV-carrying version**: carries two deployable FPV drones on the wings\n- **Improved model**: 3,400 km range reported by one source',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Drone_FP-1',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fire_Point_FP-1',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Michał Derela',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Fire Point FP-1';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fire Point FP-1';
