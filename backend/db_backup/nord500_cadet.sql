-- Nord Aviation N.500 Cadet
--
-- Photo : Nord Aviation N 500 Cadet.png
--   licence Public domain — Autor nieznany
--   https://commons.wikimedia.org/wiki/File:Nord_Aviation_N_500_Cadet.png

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
    'Nord Aviation N 500 Cadet',
    'Nord Aviation N 500 Cadet',
    'Nord Aviation N.500 Cadet',
    'Nord Aviation N 500 Cadet',
    'Monoplace à deux hélices carénées basculantes, démonstrateur de décollage vertical de Nord Aviation',
    'Single-seat demonstrator with two tilting ducted fans, Nord Aviation''s vertical take-off research aircraft',
    '/assets/airplanes/nord-n500-cadet.jpg',
    E'## Genèse\nLe **N.500 Cadet** est un appareil expérimental à décollage et atterrissage verticaux construit par la société nationale des constructions aéronautiques du Nord, devenue **Nord Aviation**. Son but est d''éprouver la technologie des hélices carénées à rotors basculants. Une maquette présentant le concept est montrée au salon du Bourget en 1965, avant la construction de deux prototypes.\n\n## Conception\nLa machine est un monoplace de 6,58 m de long. Deux hélices carénées à trois pales, montées sur de courtes ailes pivotantes, fournissent tour à tour la poussée verticale et la poussée horizontale : l''orientation des ailes fait passer l''appareil du vol stationnaire au vol d''avancement. Un seul turbomoteur **Allison T63** de 236 kW l''anime, pour une masse maximale de 1 250 kg, une envergure de 6,14 m et une vitesse maximale de 350 km/h.\n\n## Essais\nDeux prototypes sont construits. L''un d''eux effectue son premier vol, retenu au sol, en juillet 1968. Le déroulement ultérieur des essais n''est pas documenté.\n\n## Place dans l''histoire\nLe Cadet reste un démonstrateur de recherche : aucune version de série n''est connue. Il illustre la tentative de Nord Aviation de réunir, sur un même appareil, le décollage vertical et le vol d''avancement grâce à l''hélice carénée basculante.',
    E'## Genesis\nThe **N 500 Cadet** was an experimental vertical take-off and landing aircraft built by the Société nationale des constructions aéronautiques du Nord, later **Nord Aviation**. Its aim was to test the technology of ducted propellers on tilting rotors. A model kit presenting the concept was shown at the Paris Air Show at Le Bourget in 1965, before two prototypes were built.\n\n## Design\nThe machine was a single-seater 6.58 m long. Two three-bladed ducted fans, mounted on short pivoting wings, provided vertical and horizontal thrust in turn: tilting the wings took the aircraft from hover to forward flight. A single 236 kW **Allison T63** turboshaft drove it, for a maximum weight of 1,250 kg, a span of 6.14 m and a top speed of 350 km/h.\n\n## Testing\nTwo prototypes were constructed. One made its first flight, tethered, in July 1968. The later course of the tests is not documented.\n\n## Place in history\nThe Cadet remained a research demonstrator: no production version is known. It illustrates Nord Aviation''s attempt to combine vertical take-off and forward flight in one aircraft through the tilting ducted fan.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1965-01-01',
    '1968-07-01',
    NULL,
    350,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NRD'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Nord Aviation N 500 Cadet'), (SELECT id FROM tech WHERE name = 'Hélices basculantes'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Nord Aviation N 500 Cadet'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.58,
  wingspan          = 6.14,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 1250,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Allison T63 (236 kW)',
  engine_count      = 1,
  engine_type       = 'Turbomoteur',
  engine_type_en    = 'Turboshaft',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **N.500 Cadet** : démonstrateur monoplace à deux hélices carénées basculantes\n- **Deux prototypes** construits, dont l''un a volé retenu au sol en juillet 1968\n- **Maquette** de 1965 : présentée au Bourget avant la construction',
  variants_en       = E'- **N 500 Cadet**: single-seat demonstrator with two tilting ducted fans\n- **Two prototypes** built, one of which flew tethered in July 1968\n- **1965 model**: shown at Le Bourget before construction',

  -- Strate 4 : qualitatif
  nickname          = 'Cadet',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Nord_Aviation_N.500_Cadet',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Nord_Aviation_N_500_Cadet',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Nord Aviation N 500 Cadet';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Nord Aviation N 500 Cadet';
