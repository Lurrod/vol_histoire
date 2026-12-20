-- Cavalier Mustang (P-51 remanufacturé)
--
-- Photo : Cavalier Mustang II 405 (SE-BIL) (8373584657).jpg
--   licence CC BY-SA 2.0 — Alan Wilson
--   https://commons.wikimedia.org/wiki/File:Cavalier_Mustang_II_405_(SE-BIL)_(8373584657).jpg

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
    'Cavalier Mustang',
    'Cavalier Mustang',
    'Cavalier Mustang (P-51 remanufacturé)',
    'Cavalier Mustang (remanufactured P-51)',
    'Le P-51 Mustang reconstruit en avion d''affaires, puis exporté comme avion d''appui en Bolivie et au Salvador',
    'The P-51 Mustang rebuilt as an executive aircraft, then exported as a ground-attack type to Bolivia and El Salvador',
    '/assets/airplanes/cavalier-mustang.jpg',
    E'## Genèse\nEn 1957, l''éditeur de journaux David Lindsay fonde **Trans Florida Aviation** avec une idée simple : transformer des **P-51 Mustang** des surplus militaires en avions d''affaires rapides. Le premier de ces « Executive Mustang » est construit en 1958 et prend vite le nom de **Cavalier Mustang**. Pendant quelques années, seule une poignée de cellules est produite et vendue.\n\n## Conception\nChaque avion est entièrement démonté, débarrassé de son équipement militaire puis reconstruit avec un deuxième siège, une nouvelle avionique, un intérieur en cuir, des soutes à bagages et une peinture civile. Cinq modèles sont proposés, les **Cavalier 750, 1200, 1500, 2000 et 2500**, dont le nom indique l''autonomie approximative en miles. Une vingtaine d''exemplaires sont construits en une dizaine d''années, avec plusieurs modifications approuvées par la FAA : réservoirs de bout d''aile de 360 litres, porte de soute dans le fuselage, dérive rehaussée de 36 cm.\n\n## Carrière opérationnelle\nEn 1967, l''entreprise devenue **Cavalier Aircraft Corporation** reçoit du Département de la Défense une commande de **F-51D** aux normes militaires pour l''exportation : neuf monoplaces et deux biplaces TF-51D, dont neuf, deux TF-51D compris, vont à la Bolivie dans le programme Peace Condor, et deux à l''US Army comme avions suiveurs. Le **Cavalier Mustang II**, conçu la même année pour l''appui aérien rapproché et la lutte anti-guérilla, reçoit une avionique améliorée, quatre points d''emport supplémentaires et un Merlin V-1650-724A : cinq (dont un TF-51D) sont livrés au Salvador en 1968, puis cinq plus un TF-51D à l''Indonésie en 1972-1973, sans réservoirs de bout d''aile en raison d''une restriction du Département d''État sur le rayon d''action.\n\n## Place dans l''histoire\nEn 1968, Cavalier greffe un turbopropulseur Rolls-Royce Dart 510 sur une cellule de Mustang II. Ce **Turbo Mustang III**, financé sur fonds privés, offre des performances bien supérieures mais ne trouve aucun acheteur militaire. Lindsay vend le projet à **Piper** en 1971, où il devient le **PA-48 Enforcer**, et ferme Cavalier la même année pour s''y consacrer. Beaucoup d''anciens Mustang civils et d''anciens Cavalier militaires réimportés ont depuis été restaurés en P-51D et volent dans les meetings aériens des États-Unis et d''Europe.',
    E'## Genesis\nIn 1957 newspaper publisher David Lindsay founded **Trans Florida Aviation** with a simple idea: to turn surplus military **P-51 Mustangs** into fast executive aircraft. The first of these ''Executive Mustangs'' was built in 1958 and was soon renamed the **Cavalier Mustang**. For several years only a handful of airframes were built and sold.\n\n## Design\nEach aircraft was completely disassembled, stripped of its military equipment and rebuilt with a second seat, new avionics, a leather interior, baggage bays and a civil paint scheme. Five models were offered, the **Cavalier 750, 1200, 1500, 2000 and 2500**, the name giving the approximate range in miles. Nearly twenty were built over about ten years, with several FAA-approved modifications: 96-gallon wingtip tanks, a fuselage baggage door and a fin 14 inches taller.\n\n## Operational career\nIn 1967 the company, by then **Cavalier Aircraft Corporation**, was contracted by the Department of Defense to build military-specification **F-51Ds** for export: nine single-seat aircraft and two dual-control TF-51Ds, of which nine, including both TF-51Ds, went to Bolivia under the Peace Condor programme and two to the US Army as chase aircraft. The **Cavalier Mustang II**, developed the same year for close air support and counter-insurgency, had improved avionics, four additional hardpoints and a Merlin V-1650-724A engine: five (including one TF-51D) were built for El Salvador in 1968, then five plus one TF-51D for Indonesia in 1972-1973, without wingtip tanks because of a State Department restriction on combat radius.\n\n## Place in history\nIn 1968 Cavalier fitted a Rolls-Royce Dart 510 turboprop to a Mustang II airframe. This privately funded **Turbo Mustang III** offered far greater performance but found no military buyer. Lindsay sold the project to **Piper** in 1971, where it became the **PA-48 Enforcer**, and closed Cavalier the same year to work on it. Many former civil Mustangs and re-imported Cavalier military aircraft have since been restored as P-51Ds and fly on the airshow circuits of the United States and Europe.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1957-01-01',
    '1958-01-01',
    NULL,
    708,
    3218,
    (SELECT id FROM manufacturer WHERE code = 'CAV'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Retiré',
    'Retired'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Cavalier Mustang'), (SELECT id FROM armement WHERE name = 'M3 Browning 12,7 mm'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Cavalier Mustang'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.4,
  wingspan          = 12.6,
  height            = 4.0,
  wing_area         = 37.9,
  empty_weight      = NULL,
  mtow              = 6350,
  service_ceiling   = 11465,
  climb_rate        = 12.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Merlin V-1650-724 (1 720 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1958,
  production_end    = 1973,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 4,
  variants          = E'- **Executive Mustang / Cavalier 750 à 2500** : P-51 civils reconstruits, une vingtaine d''exemplaires\n- **Cavalier F-51D / TF-51D** : version d''exportation militaire de 1967, neuf pour la Bolivie, deux pour l''US Army\n- **Cavalier Mustang II** : appui rapproché, quatre points d''emport en plus, Merlin V-1650-724A ; Salvador et Indonésie\n- **Turbo Mustang III** : prototype à turbopropulseur Rolls-Royce Dart 510, 1968, devenu le PA-48 Enforcer chez Piper',
  variants_en       = E'- **Executive Mustang / Cavalier 750 to 2500**: rebuilt civil P-51s, about twenty built\n- **Cavalier F-51D / TF-51D**: 1967 military export version, nine for Bolivia, two for the US Army\n- **Cavalier Mustang II**: close air support, four extra hardpoints, Merlin V-1650-724A; El Salvador and Indonesia\n- **Turbo Mustang III**: 1968 prototype with a Rolls-Royce Dart 510 turboprop, which became the PA-48 Enforcer at Piper',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Cavalier_Mustang',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Cavalier_Mustang',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Cavalier Mustang';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Cavalier Mustang';
