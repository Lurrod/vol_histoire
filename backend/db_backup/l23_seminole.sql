-- Beechcraft L-23 Seminole
--
-- Photo : Beechcraft U-8D Seminole US Army in flight.jpg
--   licence Public domain — U.S. Army; original uploader was Twinbopilot at en.wikipedia 2 September 2006 (original upload date)
--   https://commons.wikimedia.org/wiki/File:Beechcraft_U-8D_Seminole_US_Army_in_flight.jpg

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
    'L-23 Seminole',
    'L-23 Seminole',
    'Beechcraft L-23 Seminole',
    'Beechcraft L-23 Seminole',
    'Version militaire du bimoteur Twin Bonanza, avion de liaison de l''US Army pendant près de quarante ans',
    'Military version of the Twin Bonanza twin, a US Army liaison aircraft for nearly forty years',
    '/assets/airplanes/beechcraft-l23.jpg',
    E'## Genèse\nEn 1951, l''US Army évalue un **Twin Bonanza** Model 50 à Fort Bragg, en Caroline du Nord, puis en commande quatre exemplaires de série, désignés **YL-23** et livrés début 1952. Le **L-23 Seminole** est la désignation militaire de l''avion d''affaires de **Beechcraft**. Les L-23A et L-23B qui suivent représentent la majorité de la production du Twin Bonanza en 1952 et 1953.\n\n## Conception\nLe premier L-23A est livré en février 1953 et le dernier L-23B en avril 1954, peu avant la fin de la guerre de Corée. En 1958, les appareils restants sont renvoyés à l''usine et reconstruits au standard du **L-23D**, version issue du Model E50, qui devient la variante principale. Le **RL-23D** y ajoute un radar ventral, soit un AN/APS-85 dans une grande nacelle, soit un AN/APQ-86 dans une nacelle longue et fine. Le L-23D emporte deux pilotes et cinq ou six passagers avec deux moteurs **Lycoming GSO-480** de 340 ch.\n\n## Carrière opérationnelle\nLes premiers L-23A entrent en service en 1953, et le type sert l''US Army pendant près de quarante ans. En 1962, une révision des désignations militaires américaines fait des L-23D, RL-23D, L-23E et L-23F les U-8D, RU-8D, U-8E et U-8F. Un seul exemplaire part à l''étranger, une cellule livrée à l''armée de terre pakistanaise. Les derniers U-8F sont retirés en 1992, et beaucoup d''appareils passent ensuite au registre civil.\n\n## Place dans l''histoire\nEn 1958, l''US Army demande à Beechcraft une version à cabine plus grande, capable d''accueillir jusqu''à dix personnes. Le **L-23F**, qui reprend l''aile et l''empennage, devient le Model 65 civil baptisé **Queen Air**. Le **Model 87**, démonstrateur à turbopropulseurs qui prépare le **King Air**, est livré à l''US Army en 1964 sous le nom de NU-8F.',
    E'## Genesis\nIn 1951 the US Army evaluated a Model 50 **Twin Bonanza** at Fort Bragg, North Carolina, and then ordered four off-the-shelf examples as **YL-23s**, delivered in early 1952. The **L-23 Seminole** was the military designation of the **Beechcraft** business twin. The L-23As and L-23Bs that followed accounted for most of Twin Bonanza production in 1952 and 1953.\n\n## Design\nThe first L-23A was delivered in February 1953 and the last L-23B in April 1954, shortly before the end of the Korean War. In 1958 the remaining aircraft were returned to the factory and rebuilt to the standard of the **L-23D**, derived from the Model E50, which became the main variant. The **RL-23D** added a belly-mounted radar, either an AN/APS-85 in a large pod or an AN/APQ-86 in a long narrow pod. The L-23D carried two pilots and five or six passengers on two **Lycoming GSO-480** engines of 340 hp.\n\n## Operational career\nThe first L-23As entered service in 1953, and the type served the US Army for almost forty years. In 1962 a revision of US military designations turned the L-23D, RL-23D, L-23E and L-23F into the U-8D, RU-8D, U-8E and U-8F. Only one airframe went abroad, delivered to the Pakistan Army. The last U-8Fs were retired in 1992, and many aircraft then joined the civil register.\n\n## Place in history\nIn 1958 the US Army asked Beechcraft for a version with a larger cabin, able to seat up to ten. The **L-23F**, which kept the wing and tail, became the civil Model 65 christened **Queen Air**. The **Model 87**, a turboprop demonstrator preparing the **King Air**, was delivered to the US Army in 1964 as the NU-8F.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1949-01-01',
    '1953-02-01',
    375,
    2170,
    (SELECT id FROM manufacturer WHERE code = 'BEE'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'L-23 Seminole'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'L-23 Seminole'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.6,
  wingspan          = 13.79,
  height            = 3.51,
  wing_area         = 25.7,
  empty_weight      = 2254,
  mtow              = 3311,
  service_ceiling   = 8200,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming GSO-480-A1A6 (340 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1952,
  production_end    = 1963,
  units_built       = 288,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **L-23A / L-23B** : versions de série livrées à l''US Army en 1953-1954, 55 et 40 exemplaires, presque tous reconstruits au standard L-23D\n- **L-23D / U-8D** : version principale issue du Model E50, 100 neufs plus 93 reconstruits\n- **RL-23D / RU-8D** : version à radar ventral, onze neufs et 29 convertis\n- **L-23F / U-8F** : version à cabine agrandie dérivée du Queen Air, 24 puis 46 exemplaires neufs\n- **U-8G** : appareils à moteurs plus puissants et cabine agrandie pour six passagers',
  variants_en       = E'- **L-23A / L-23B**: production versions delivered to the US Army in 1953-1954, 55 and 40 examples, nearly all rebuilt to L-23D standard\n- **L-23D / U-8D**: main version derived from the Model E50, 100 new plus 93 rebuilt\n- **RL-23D / RU-8D**: belly-radar version, eleven new and 29 converted\n- **L-23F / U-8F**: enlarged-cabin version derived from the Queen Air, 24 then 46 new examples\n- **U-8G**: aircraft with more powerful engines and an enlarged cabin for six passengers',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Beechcraft_L-23_Seminole',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Beechcraft_L-23_Seminole',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Army',
  image_licence     = 'Public domain'
WHERE name = 'L-23 Seminole';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'L-23 Seminole';
