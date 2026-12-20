-- VZLU TOM-8 (L-8)
--
-- Photo : VZLU L-8 (TOM-8) OK-08 (8256058338).jpg
--   licence CC BY-SA 2.0 — Alan Wilson
--   https://commons.wikimedia.org/wiki/File:VZLU_L-8_(TOM-8)_OK-08_(8256058338).jpg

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
    'VZLU TOM-8',
    'VZLU TOM-8',
    'VZLU TOM-8 (L-8)',
    'VZLU TOM-8 (L-8)',
    'Entraîneur tchécoslovaque tout métal dessiné pour remplacer le C-11, jamais produit',
    'All-metal Czechoslovak trainer designed to replace the C-11, never put into production',
    '/assets/airplanes/vzlu-tom8.jpg',
    E'## Genèse\nAu milieu des années 1950, l''aviation militaire tchécoslovaque cherche à remplacer ses **Aero C-11**, version construite sous licence du **Yakovlev Yak-11**. L''étude du nouvel avion est confiée à une équipe du VZLÚ, l''institut national de recherche aéronautique, dirigée par **Karel Tomáš**. Il a été chef du bureau d''études aviation de Tatra, puis de Zlín, où il a dessiné l''entraîneur **Zlín Z 26**. L''avion prend son nom : **TOM-8**, aussi appelé L-8.\n\n## Conception\nLe TOM-8 est un monoplan à aile basse, entièrement métallique, animé par un six-cylindres à plat refroidi par air **Praga Doris C** de 235 ch. L''élève et l''instructeur sont assis en tandem, l''élève à l''avant, sous une verrière fermée et munis de doubles commandes. Le train tricycle est rétractable. L''avion atteint 285 km/h, franchit 720 km et plafonne à 6 050 m.\n\n## Essais\nLe premier TOM-8 vole le 23 avril 1956, mais la mise au point est ralentie par des problèmes de moteur. La production, prévue à l''usine Moravan d''Otrokovice où l''on construit les Zlín, est abandonnée en 1960.\n\n## Place dans l''histoire\nLe TOM-8 reste un prototype d''entraînement qui n''a pas pris la place du C-11. Un exemplaire est conservé au musée de l''aviation de Kbely.',
    E'## Genesis\nIn the mid-1950s the Czechoslovak Air Force needed to replace its **Aero C-11** trainers, a licence-built version of the **Yakovlev Yak-11**. The design was given to a team at the VZLÚ, the national aeronautical research institute, led by **Karel Tomáš**. He had been chief designer of Tatra''s aviation department and then of Zlín, where he designed the **Zlín Z 26** trainer. The aircraft took his name: **TOM-8**, also known as the L-8.\n\n## Design\nThe TOM-8 was an all-metal low-wing monoplane powered by a 235 hp air-cooled six-cylinder horizontally opposed **Praga Doris C**. Student and instructor sat in tandem, the student in front, under an enclosed canopy with dual controls. The tricycle landing gear retracted. The aircraft reached 285 km/h, had a range of 720 km and a service ceiling of 6,050 m.\n\n## Testing\nThe first TOM-8 flew on 23 April 1956, but development was slowed by engine problems. Production, planned at the Moravan works in Otrokovice where Zlín aircraft were built, was abandoned in 1960.\n\n## Place in history\nThe TOM-8 remained a trainer prototype that never replaced the C-11. One example is preserved at the Kbely aviation museum.',
    (SELECT id FROM countries WHERE code = 'CSK'),
    NULL,
    '1956-04-23',
    NULL,
    285,
    720,
    (SELECT id FROM manufacturer WHERE code = 'VZLU'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'VZLU TOM-8'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.37,
  wingspan          = 10.93,
  height            = 3.17,
  wing_area         = 17.26,
  empty_weight      = 1060,
  mtow              = 1380,
  service_ceiling   = 6050,
  climb_rate        = 5.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Praga Doris C (235 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = '- **TOM-8 (L-8)** : prototype d''entraîneur biplace en tandem, premier vol le 23 avril 1956',
  variants_en       = '- **TOM-8 (L-8)**: tandem two-seat trainer prototype, first flight on 23 April 1956',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/VZLU_TOM-8',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'VZLU TOM-8';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'VZLU TOM-8';
