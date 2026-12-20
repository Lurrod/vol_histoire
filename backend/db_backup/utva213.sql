-- Utva 213 Vihor
--
-- Photo : BAM-44-Utva 213-3 Vihor.jpg
--   licence CC BY 3.0 — Belgade Aviation Museum Photo Archive
--   https://commons.wikimedia.org/wiki/File:BAM-44-Utva_213-3_Vihor.jpg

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
    'Utva 213 Vihor',
    'Utva 213 Vihor',
    'Utva 213 Vihor',
    'Utva 213 Vihor',
    'Entraîneur avancé yougoslave armé de deux mitrailleuses, dont est né le Soko 522',
    'Yugoslav advanced trainer armed with two machine guns, from which the Soko 522 was developed',
    '/assets/airplanes/utva-213-vihor.jpg',
    E'## Genèse\nLe **Vihor**, désigné Type 213, est un entraîneur avancé biplace de la fin des années 1940. Il est dessiné et construit par une usine d''État yougoslave et vole pour la première fois en 1949.\n\n## Conception\nC''est un monoplan cantilever à aile basse, animé par un moteur en V inversé refroidi par air **Ranger SVG-770** de 520 ch. Le prototype a un train classique qui se rétracte vers l''avant ; le second prototype et les appareils de série reçoivent un train à voie plus large, qui se rétracte vers l''intérieur. L''instructeur et l''élève prennent place en tandem dans une cabine fermée, sous une longue verrière vitrée. Pour l''entraînement, le Vihor porte deux mitrailleuses tirant vers l''avant et peut emporter jusqu''à 100 kg de bombes, soit deux bombes de 50 kg ou quatre de 25 kg.\n\n## Carrière opérationnelle\nConstruit de 1952 à 1954 à 196 exemplaires, le Vihor entre en service dans l''armée de l''air yougoslave en 1952 et en sort en 1961.\n\n## Place dans l''histoire\nEn 1957, une version améliorée à moteur en étoile entre en service sous le nom de Type 522 : c''est le **Soko 522**, qui prend la suite du Vihor. Un exemplaire du Vihor est exposé au Musée de l''aviation de Belgrade.',
    E'## Genesis\nThe **Vihor**, designated Type 213, was a two-seat advanced trainer of the late 1940s. It was designed and built by a Yugoslav state factory and first flew in 1949.\n\n## Design\nIt was a cantilever low-wing monoplane powered by a 520 hp air-cooled inverted V12 **Ranger SVG-770** engine. The prototype had a conventional undercarriage retracting forward; the second prototype and the production aircraft received a wider-track undercarriage retracting inwards. The instructor and pupil sat in tandem in an enclosed cockpit under a long glazed canopy. For training the Vihor carried two forward-firing machine guns and could take up to 100 kg of bombs, either two 50 kg bombs or four 25 kg bombs.\n\n## Operational career\nBuilt from 1952 to 1954 to the number of 196, the Vihor entered service with the Yugoslav Air Force in 1952 and left it in 1961.\n\n## Place in history\nIn 1957 an improved radial-engined version entered service as the Type 522: the **Soko 522**, which followed on from the Vihor. One Vihor is displayed at the Museum of Aviation in Belgrade.',
    (SELECT id FROM countries WHERE code = 'YUG'),
    NULL,
    '1949-01-01',
    '1952-01-01',
    362,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'UTVA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Utva 213 Vihor'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.52,
  wingspan          = 11.0,
  height            = 3.58,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2300,
  service_ceiling   = 7000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Ranger SVG-770C-1B (520 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en V',
  engine_type_en    = 'V engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1952,
  production_end    = 1954,
  units_built       = 196,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Prototype** : train rétractable vers l''avant\n- **Vihor de série** : train à voie plus large rétractable vers l''intérieur, deux mitrailleuses et 100 kg de bombes\n- **Type 522** : version à moteur en étoile, devenue le Soko 522',
  variants_en       = E'- **Prototype**: undercarriage retracting forward\n- **Production Vihor**: wider-track inward-retracting undercarriage, two machine guns and 100 kg of bombs\n- **Type 522**: radial-engined version, which became the Soko 522',

  -- Strate 4 : qualitatif
  nickname          = 'Vihor',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Utva_213_Vihor',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Belgrade Aviation Museum Photo Archive',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Utva 213 Vihor';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Utva 213 Vihor';
