-- SAI KZ X
--
-- Photo : SAI KZ X 1.jpg
--   licence CC BY-SA 3.0 — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:SAI_KZ_X_1.jpg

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
    'SAI KZ X',
    'SAI KZ X',
    'SAI KZ X',
    'SAI KZ X',
    'L''avion d''observation de l''armée de terre danoise, retiré après quatre accidents',
    'The Danish Army''s observation aircraft, withdrawn after four crashes',
    '/assets/airplanes/sai-kz-x.jpg',
    E'## Genèse\nAu début des années 1950, la société danoise **Skandinavisk Aero Industri** (SAI) développe le **KZ X** pour la coopération avec l''armée de terre. Il dérive du KZ VII, auquel il ajoute un moteur plus puissant, un Continental C145 de 145 ch.\n\n## Conception\nC''est un monoplan d''observation biplace à aile haute haubanée, de 6,50 m de long pour 9,41 m d''envergure. Il pèse 860 kg au maximum, atteint 215 km/h, franchit 800 km et plafonne à 4 400 m.\n\n## Carrière opérationnelle\nLes livraisons à l''armée de terre danoise commencent en 1952, mais deux appareils sont déjà détruits à l''été. L''enquête, menée avec l''appui technique du Royal Aircraft Establishment britannique, attribue les accidents à la rupture de la gouverne de direction en bois, sans découvrir de défaut de conception. Le prototype reçoit une gouverne à ossature d''acier et devient le KZ X Mk.2, et le type retourne en service. Deux nouveaux accidents en 1954 mettent fin à sa carrière ; les appareils sont ferraillés en 1960.\n\n## Place dans l''histoire\nLe prototype est le seul exemplaire conservé. Exposé au Danmarks Flymuseum, il a été restauré et a volé de nouveau en 2009.',
    E'## Genesis\nIn the early 1950s the Danish company **Skandinavisk Aero Industri** (SAI) developed the **KZ X** for army co-operation. It was derived from the KZ VII, with a more powerful 145 hp Continental C145 engine.\n\n## Design\nIt was a two-seat observation monoplane with a strut-braced high wing, 6.50 m long with a span of 9.41 m. Its maximum weight was 860 kg, it reached 215 km/h, had a range of 800 km and a ceiling of 4,400 m.\n\n## Operational career\nDeliveries to the Danish Army began in 1952, but two aircraft had already crashed by that summer. The investigation, carried out with technical help from Britain''s Royal Aircraft Establishment, put the accidents down to failure of the wooden rudder, without finding any underlying design defect. The prototype was given a steel-framed rudder and became the KZ X Mk.2, and the type returned to service. Two more crashes in 1954 ended its career; the aircraft were scrapped in 1960.\n\n## Place in history\nThe prototype is the only surviving example. Displayed at the Danmarks Flymuseum, it was restored and flew again in 2009.',
    (SELECT id FROM countries WHERE code = 'DNK'),
    NULL,
    NULL,
    '1952-01-01',
    215,
    800,
    (SELECT id FROM manufacturer WHERE code = 'SAI'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SAI KZ X'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.5,
  wingspan          = 9.41,
  height            = 2.2,
  wing_area         = 13,
  empty_weight      = 529,
  mtow              = 860,
  service_ceiling   = 4400,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Continental C145 (145 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **KZ VII** : avion léger dont dérive le KZ X\n- **KZ X** : observation biplace de l''armée de terre, moteur Continental C145 de 145 ch, livré à partir de 1952\n- **KZ X Mk.2** : prototype modifié avec une gouverne de direction à ossature d''acier',
  variants_en       = E'- **KZ VII**: light aircraft from which the KZ X derives\n- **KZ X**: two-seat army observation aircraft, 145 hp Continental C145, delivered from 1952\n- **KZ X Mk.2**: prototype modified with a steel-framed rudder',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/SAI_KZ_X',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'SAI KZ X';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SAI KZ X';
