-- LIPNUR NU-200 Sikumbang
--
-- Photo : NU-200-Si-Kumbang (cropped).jpg
--   licence CC BY-SA 4.0 — Museum Pusat TNI AU Dirgantara Mandala, Yogyakarta, Indonesia
--   https://commons.wikimedia.org/wiki/File:NU-200-Si-Kumbang_(cropped).jpg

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
    'LIPNUR Sikumbang',
    'LIPNUR Sikumbang',
    'LIPNUR NU-200 Sikumbang',
    'LIPNUR NU-200 Sikumbang',
    'Avion indonésien de contre-insurrection, bâti sur leur temps libre par le major Nurtanio et deux techniciens',
    'Indonesian counter-insurgency aircraft built in their spare time by Major Nurtanio and two technicians',
    '/assets/airplanes/lipnur-sikumbang.jpg',
    E'## Genèse\nLes rébellions internes qui secouent l''Indonésie au début des années 1950 inspirent au major **Nurtanio Pringgoadisuryo**, chef du dépôt de recherche, de développement et de production de l''armée de l''air indonésienne, l''idée d''un avion léger de contre-insurrection. Avec deux techniciens, les sous-lieutenants Achmad et Tosin, il le construit sur leur temps libre, avec peu de crédits de l''armée de l''air et avec l''outillage, les pièces et les matériaux disponibles au dépôt de l''aérodrome d''Andir, à Bandung.\n\n## Conception\nMonoplan à aile basse de configuration classique, le **Sikumbang** (« scarabée ») reçoit un moteur de Havilland Gipsy Six de 200 ch, en ligne inversé, à hélice bipale à pas fixe. Le fuselage est en acier 4130 soudé, à revêtement métallique, tandis que l''aile, monobloc à deux longerons recouverts de contreplaqué, et les empennages sont en bois. Les volets sont électriques, le train tricycle fixe est à jambes oléopneumatiques et le pilote est assis sous une verrière en bulle. « NU » est l''initiale de Nurtanio, et « 200 » la puissance du moteur.\n\n## Essais\nLe NU-200 vole pour la première fois le 1er août 1954, piloté par le capitaine Powers, instructeur et pilote d''essai américain engagé par l''armée de l''air. Nurtanio devait lui-même effectuer ce vol, mais le chef d''état-major, le maréchal Soerjadi Soerjadarma, le lui interdit. Le vol dure 15 minutes ; Powers loue les commandes, mais le refroidissement du moteur pose problème et l''oblige à réduire la puissance. En février 1955, l''avion est convoyé à l''aéroport de Kemayoran pour une exposition. Nurtanio voudrait survoler le sommet du Merapi, à 2 900 m, mais le maréchal refuse de nouveau ; il vole donc au-dessus de Bandung, et le moteur s''arrête en toussant à l''atterrissage.\n\n## Place dans l''histoire\nUn second appareil, le **NU-225**, version de pré-série améliorée, est construit en 1957, avec un Continental O-470-A de 225 ch, une hélice métallique Hartzell et un train rentrant ; il est immobilisé en 1967. Un **NU-260 Kumbang** à quatre places, destiné à la liaison et au marché civil, est abandonné en cours de construction. Deux appareils auront été construits ; le NU-200 est exposé au musée de l''armée de l''air indonésienne Dirgantara Mandala, à Yogyakarta.',
    E'## Genesis\nThe internal rebellions that shook Indonesia in the early 1950s inspired Major **Nurtanio Pringgoadisuryo**, head of the Indonesian Air Force''s Research, Development and Production Depot, to design a light counter-insurgency aircraft. With two technicians, Second Lieutenants Achmad and Tosin, he built it in their spare time, with little money from the Air Force and with the tooling, parts and materials available at the depot at Andir airfield in Bandung.\n\n## Design\nA conventional low-wing monoplane, the **Sikumbang** (''beetle'') had a 200 hp de Havilland Gipsy Six inverted inline engine with a two-bladed fixed-pitch propeller. The fuselage was welded 4130 steel with a metal skin, while the one-piece two-spar wing, plywood-covered, and the tail surfaces were of wood. The flaps were electric, the fixed tricycle undercarriage had oleo struts, and the pilot sat under a bubble canopy. ''NU'' stands for Nurtanio, and ''200'' for the engine power.\n\n## Testing\nThe NU-200 first flew on 1 August 1954, piloted by Captain Powers, an American flight instructor and test pilot hired by the Air Force. Nurtanio was supposed to make the flight himself, but the Chief of Staff, Marshal Soerjadi Soerjadarma, forbade it. The flight lasted 15 minutes; Powers praised the controls, but the engine cooling was a problem and forced him to reduce power. In February 1955 the aircraft was flown to Kemayoran Airport for an exhibition. Nurtanio wanted to fly it over the 2,900 m summit of Mount Merapi, but the Marshal again refused; he flew over Bandung instead, and the engine spluttered to a halt on landing.\n\n## Place in history\nA second aircraft, the **NU-225**, an improved pre-production version, was built in 1957, with a 225 hp Continental O-470-A, a Hartzell metal propeller and retractable undercarriage; it was grounded in 1967. A four-seat **NU-260 Kumbang**, intended for liaison and the civil market, was abandoned during construction. Two aircraft were built; the NU-200 is on display at the Indonesian Air Force''s Dirgantara Mandala Museum in Yogyakarta.',
    (SELECT id FROM countries WHERE code = 'IDN'),
    NULL,
    '1954-08-01',
    NULL,
    256,
    960,
    (SELECT id FROM manufacturer WHERE code = 'LIPN'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'LIPNUR Sikumbang'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.16,
  wingspan          = 10.61,
  height            = 3.35,
  wing_area         = 16.9,
  empty_weight      = 795,
  mtow              = 1090,
  service_ceiling   = 5030,
  climb_rate        = 5.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'de Havilland Gipsy Six (200 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1954,
  production_end    = 1957,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **NU-200** : premier prototype (1954), moteur Gipsy Six de 200 ch, train fixe, exposé à Yogyakarta\n- **NU-225** : pré-série améliorée (1957), Continental O-470-A de 225 ch, hélice métallique, train rentrant\n- **NU-260 Kumbang** : version de liaison à quatre places, abandonnée en cours de construction',
  variants_en       = E'- **NU-200**: first prototype (1954), 200 hp Gipsy Six engine, fixed undercarriage, displayed at Yogyakarta\n- **NU-225**: improved pre-production aircraft (1957), 225 hp Continental O-470-A, metal propeller, retractable undercarriage\n- **NU-260 Kumbang**: four-seat liaison version, abandoned during construction',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/LIPNUR_Sikumbang',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Museum Pusat TNI AU Dirgantara Mandala',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'LIPNUR Sikumbang';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'LIPNUR Sikumbang';
