-- IAR-811
--
-- Photo : IAR 811.png
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:IAR_811.png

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
    'IAR-811',
    'IAR-811',
    'IAR-811',
    'IAR-811',
    'Biplace d''école entièrement en bois, premier avion conçu en Roumanie après la guerre',
    'All-wooden two-seat trainer, the first aircraft designed in Romania after the war',
    '/assets/airplanes/iar-811.jpg',
    E'## Genèse\nEn 1949, une équipe de concepteurs de l''usine de tracteurs Sovromtractor de Brașov, installée dans l''ancienne usine d''aviation de l''**Industria Aeronautică Română**, dessine l''**IAR-811**, un avion d''entraînement. C''est le premier appareil conçu et construit en Roumanie depuis la fin de la Seconde Guerre mondiale.\n\n## Conception\nL''IAR-811 est un monoplan monomoteur à aile basse, de construction entièrement en bois. Les deux occupants sont assis côte à côte sous une verrière fermée. Un six-cylindres en ligne inversé **Train 6T** refroidi par air, de 60 ch, lui donne 150 km/h en pointe et 450 km de distance franchissable. Il décolle en 180 m, se pose en 140 m et plafonne à 3 700 m.\n\n## Essais\nL''unique exemplaire vole le 12 mai 1949. L''avion passe pour très maniable et agréable à piloter, et une mise en production est envisagée, mais le moteur n''est alors plus fabriqué : l''idée est abandonnée.\n\n## Place dans l''histoire\nLe projet se prolonge avec l''**IAR-813**, qui reprend la formule en la dotant d''un **Walter Minor 4**, disponible et plus puissant. L''IAR-811 reste ainsi le point de départ de la reprise de la construction aéronautique roumaine après 1945.',
    E'## Genesis\nIn 1949 a team of designers at the Sovromtractor tractor factory in Brașov, housed in the former **Industria Aeronautică Română** aircraft works, drew up the **IAR-811**, a trainer. It was the first aircraft designed and built in Romania since the end of the Second World War.\n\n## Design\nThe IAR-811 was a single-engined low-wing monoplane of all-wooden construction. The two occupants sat side by side under an enclosed canopy. An air-cooled, six-cylinder inverted in-line **Train 6T** of 60 hp gave it a top speed of 150 km/h and a range of 450 km. It took off in 180 m, landed in 140 m and had a service ceiling of 3,700 m.\n\n## Testing\nThe only example first flew on 12 May 1949. The aircraft was reported to be very manoeuvrable with good handling, and production was considered, but the engine was no longer being made, so the idea was dropped.\n\n## Place in history\nThe design was carried on by the **IAR-813**, which kept the layout but used the available and more powerful **Walter Minor 4**. The IAR-811 thus remained the starting point of Romania''s return to aircraft building after 1945.',
    (SELECT id FROM countries WHERE code = 'ROU'),
    '1949-01-01',
    '1949-05-12',
    NULL,
    150,
    450,
    (SELECT id FROM manufacturer WHERE code = 'IAR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAR-811'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAR-811'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.25,
  wingspan          = 10.4,
  height            = 2.2,
  wing_area         = 17.3,
  empty_weight      = 420,
  mtow              = 650,
  service_ceiling   = 3700,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Train 6T (60 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **IAR-811** : prototype unique, premier vol le 12 mai 1949\n- **IAR-813** : développement avec un Walter Minor 4 plus puissant',
  variants_en       = E'- **IAR-811**: sole prototype, first flight on 12 May 1949\n- **IAR-813**: development with a more powerful Walter Minor 4',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/IAR_811',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'IAR-811';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAR-811';
