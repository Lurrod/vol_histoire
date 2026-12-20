-- Fiat G.46
--
-- Photo : Fiat G-46 I-AEKA 5D4 0753 (53075670131).jpg
--   licence CC BY 2.0 — Ronnie Macdonald from Chelmsford, United Kingdom
--   https://commons.wikimedia.org/wiki/File:Fiat_G-46_I-AEKA_5D4_0753_(53075670131).jpg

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
    'Fiat G.46',
    'Fiat G.46',
    'Fiat G.46',
    'Fiat G.46',
    'Entraîneur italien d''après-guerre à moteur Alfa Romeo, exporté en Argentine, en Autriche et en Syrie',
    'Post-war Italian trainer with an Alfa Romeo engine, exported to Argentina, Austria and Syria',
    '/assets/airplanes/fiat-g46.jpg',
    E'## Genèse\nPeu après la Seconde Guerre mondiale, Fiat met au point le **G.46**, un entraîneur militaire destiné à la jeune Aeronautica Militare. Le premier prototype, équipé d''un moteur Alfa Romeo 115-Ibis de 205 ch, effectue son vol inaugural le 25 juin 1947.\n\n## Conception\nC''est un monoplan classique à aile basse, à train à roulette de queue dont les jambes principales se rétractent vers l''intérieur. Le pilote et l''instructeur prennent place en tandem sous une longue verrière. Les essais montrent d''excellentes qualités de vol et une bonne aptitude à la voltige : le type est commandé en série. Les versions se distinguent surtout par le moteur, un Alfa Romeo 115 pour l''Italie ou un de Havilland Gipsy Queen pour l''Argentine, et par la cabine : le G.46-4A est un monoplace.\n\n## Carrière opérationnelle\nL''Aeronautica Militare commande 150 appareils et en exploite 141 de 1949 à 1960. Le type est aussi exporté : l''Argentine reçoit 70 G.46-2B à moteur Gipsy Queen, la Syrie en prend 12, et l''Autriche exploite cinq G.46B d''origine italienne. Le G.46-5B, un biplace d''entraînement à la navigation, n''a jamais dépassé le stade du prototype.\n\n## Place dans l''histoire\nAvec quelque 220 exemplaires, le G.46 appartient à la première génération d''entraîneurs de l''Italie d''après-guerre. Un exemplaire argentin est exposé au Museo Nacional de Aeronáutica, à Morón, et un autre sur la Plaza de los Aviadores, à Buenos Aires. Un G.46-3B transformé en monoplace et resté en état de vol se trouve au Frasca Air Museum, dans l''Illinois.',
    E'## Genesis\nShortly after the Second World War, Fiat developed the **G.46**, a military trainer for the young Aeronautica Militare. The first prototype, powered by a 205 hp Alfa Romeo 115-Ibis engine, made its maiden flight on 25 June 1947.\n\n## Design\nIt was a conventional low-wing monoplane with a tailwheel undercarriage whose main legs retracted inwards. The pilot and instructor sat in tandem under a long canopy. Testing showed excellent flying characteristics and a good aptitude for aerobatics: the type was ordered into production. The versions differ mainly in their engine, an Alfa Romeo 115 for Italy or a de Havilland Gipsy Queen for Argentina, and in the cabin: the G.46-4A is a single-seater.\n\n## Operational career\nThe Aeronautica Militare ordered 150 aircraft and operated 141 of them from 1949 to 1960. The type was also exported: Argentina received 70 G.46-2Bs with Gipsy Queen engines, Syria took 12, and Austria operated five G.46Bs formerly of the Italian service. The G.46-5B, a two-seat navigation trainer, never went beyond the prototype stage.\n\n## Place in history\nWith some 220 built, the G.46 belongs to the first generation of Italian post-war trainers. An Argentine example is displayed at the Museo Nacional de Aeronáutica at Morón and another in the Plaza de los Aviadores in Buenos Aires. A G.46-3B converted to a single-seater and still airworthy is at the Frasca Air Museum in Illinois.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1947-06-25',
    '1949-01-01',
    311,
    900,
    (SELECT id FROM manufacturer WHERE code = 'FIAT'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fiat G.46'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.48,
  wingspan          = 10.4,
  height            = 2.4,
  wing_area         = 16.0,
  empty_weight      = 1110,
  mtow              = 1410,
  service_ceiling   = 5300,
  climb_rate        = 1.8,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Alfa Romeo 115-1ter (225 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 220,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 4,
  variants          = E'- **G.46-1B** : biplace à moteur Alfa Romeo 115bis, un prototype et 25 de série\n- **G.46-2B** : biplace à moteur Gipsy Queen, 70 pour l''Argentine et 12 pour la Syrie\n- **G.46-3B / 4B** : biplaces à moteur Alfa Romeo 115ter pour l''Italie, 25 et 55 exemplaires\n- **G.46-4A** : monoplace à moteur Alfa Romeo 115ter, 35 exemplaires\n- **G.46-5B** : biplace d''entraînement à la navigation, prototype seulement',
  variants_en       = E'- **G.46-1B**: two-seater with Alfa Romeo 115bis engine, one prototype and 25 production\n- **G.46-2B**: two-seater with Gipsy Queen engine, 70 for Argentina and 12 for Syria\n- **G.46-3B / 4B**: two-seaters with Alfa Romeo 115ter engine for Italy, 25 and 55 built\n- **G.46-4A**: single-seater with Alfa Romeo 115ter engine, 35 built\n- **G.46-5B**: two-seat navigation trainer, prototype only',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Fiat_G.46',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fiat_G.46',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Ronnie Macdonald',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Fiat G.46';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fiat G.46';
