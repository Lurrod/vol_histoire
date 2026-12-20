-- General Atomics XQ-67A (Off-Board Sensing Station)
--
-- Photo : XQ-67A Off Board Sensing Station maiden flight over Palmdale California.jpg
--   licence Public domain — Unknown authorUnknown author
--   https://commons.wikimedia.org/wiki/File:XQ-67A_Off_Board_Sensing_Station_maiden_flight_over_Palmdale_California.jpg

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
    'General Atomics XQ-67A',
    'General Atomics XQ-67A',
    'General Atomics XQ-67A (Off-Board Sensing Station)',
    'General Atomics XQ-67A (Off-Board Sensing Station)',
    'Un ailier fidèle sans pilote, le châssis commun dont est sorti le YFQ-42',
    'An uncrewed loyal wingman, the common chassis from which the YFQ-42 emerged',
    '/assets/airplanes/ga-xq67a.jpg',
    E'## Genèse\nEn février 2023, l''**Air Force Research Laboratory** (AFRL) annonce que **General Atomics** (GA-ASI) est retenue pour construire et essayer un drone dans le programme **Off-Board Sensing Station** (OBSS). L''appareil doit voler en avant des avions pilotés et leur transmettre des données. Le prototype est présenté au public par GA-ASI le 8 février 2024.\n\n## Conception\nSelon l''AFRL, le XQ-67A est le premier d''une seconde génération de plateformes autonomes collaboratives, après le **XQ-58 Valkyrie**. Il illustre une approche de cellule commune, dite « genre » : un châssis standard, comparable à celui d''une voiture, sur lequel on monte des kits différents, par exemple une station de détection hors bord ou une station d''armement hors bord. On ignore s''il peut emporter des armes.\n\n## Essais\nLe XQ-67A effectue son premier vol le 28 février 2024 depuis le centre d''opérations de GA-ASI à Grey Butte, près de Palmdale, en Californie.\n\n## Place dans l''histoire\nEn avril 2024, après l''attribution de l''incrément I du programme d''avion de combat collaboratif (**CCA**), GA-ASI annonce que le XQ-67A en est un prototype et que son candidat officiel, désigné plus tard **YFQ-42**, en dérivera avec un système de base commun. Certains y voient le « Gambit 1 », première version de la famille Gambit de General Atomics, mais le constructeur n''a établi aucun lien précis entre le XQ-67A, le programme CCA et Gambit.',
    E'## Genesis\nIn February 2023 the **Air Force Research Laboratory** (AFRL) announced that **General Atomics** (GA-ASI) had been selected to build and test a drone for the **Off-Board Sensing Station** (OBSS) programme. The aircraft is meant to fly ahead of crewed aircraft and pass data back to them. The prototype was publicly unveiled by GA-ASI on 8 February 2024.\n\n## Design\nAccording to the AFRL, the XQ-67A is the first of a second generation of autonomous collaborative platforms, following the **XQ-58 Valkyrie**. It illustrates a common-airframe approach, called the "genus": a standard chassis, comparable to a vehicle frame, onto which different kits are fitted, for example an off-board sensing station or an off-board weapon station. It is unclear whether it can carry weapons.\n\n## Testing\nThe XQ-67A made its first flight on 28 February 2024 from GA-ASI''s Grey Butte flight operations facility near Palmdale, California.\n\n## Place in history\nIn April 2024, after the award of Increment I of the collaborative combat aircraft (**CCA**) programme, GA-ASI announced that the XQ-67A was a prototype for it and that its official entry, later designated **YFQ-42**, would derive from it with a common core system. Some see it as "Gambit 1", the first iteration of General Atomics'' Gambit family, but the manufacturer has made no specific link between the XQ-67A, the CCA programme and Gambit.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2023-02-01',
    '2024-02-28',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'GA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'En développement',
    'In development'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'General Atomics XQ-67A'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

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
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XQ-67A** : démonstrateur OBSS d''avion collaboratif sans pilote, premier vol le 28 février 2024\n- Approche « genre » : cellule commune adaptable en station de détection ou d''armement hors bord\n- Prototype du **YFQ-42** du programme CCA',
  variants_en       = E'- **XQ-67A**: OBSS uncrewed collaborative aircraft demonstrator, first flight on 28 February 2024\n- "Genus" approach: common airframe adaptable as an off-board sensing or weapon station\n- Prototype for the CCA programme''s **YFQ-42**',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/General_Atomics_XQ-67A',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/General_Atomics_XQ-67A',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'General Atomics XQ-67A';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'General Atomics XQ-67A';
