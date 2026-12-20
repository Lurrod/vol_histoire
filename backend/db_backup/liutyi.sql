-- Antonov An-196 Liutyi
--
-- Photo : Liutyi long-range strike UAV, side view - MSPO 2026, Poland, Kielce.jpg
--   licence CC BY 4.0 — Krzysztof Popławski
--   https://commons.wikimedia.org/wiki/File:Liutyi_long-range_strike_UAV,_side_view_-_MSPO_2026,_Poland,_Kielce.jpg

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
    'Antonov An-196 Liutyi',
    'Antonov An-196 Liutyi',
    'Antonov An-196 Liutyi',
    'Antonov An-196 Liutyi',
    'Le drone d''attaque ukrainien conçu comme réponse au Shahed 136, qui frappe des cibles à plus de 1 000 km',
    'The Ukrainian one-way attack drone built as an answer to the Shahed 136, striking targets over 1,000 km away',
    '/assets/airplanes/antonov-an196-liutyi.jpg',
    E'## Genèse\nL''**An-196 Liutyi** (« Féroce » en ukrainien, aussi écrit Lyutyi) est un drone d''attaque à sens unique mis au point par **Ukroboronprom** en octobre 2022. Il est conçu comme l''équivalent ukrainien du **Shahed 136** iranien, que la Russie emploie contre les villes et les infrastructures ukrainiennes : frapper en profondeur sans risquer de pilote, avec un engin bien moins coûteux qu''un missile.\n\n## Conception\nLes données techniques publiques restent rares. Le Liutyi se définit surtout par sa portée et sa charge : un exemplaire doté d''une ogive améliorée de 75 kg a été utilisé en novembre 2024, et une version **AN-196 RS** à longue portée est annoncée pour des cibles situées à 2 500 km.\n\n## Carrière opérationnelle\nPendant l''invasion russe de l''Ukraine, le Liutyi sert à frapper le territoire russe : raffineries, sites industriels, aérodromes militaires. Le 25 novembre 2024, un exemplaire à ogive de 75 kg touche une raffinerie de Saratov, à plus de 600 km de la frontière ukrainienne. Le 5 juillet 2025, au moins deux drones attaquent l''usine VNIIR-Progress de Tcheboksary, à environ 975 km, qui fabrique des composants pour les **Su-34**, les systèmes **S-300** et les chars T-90M et T-14. En décembre 2025, une plate-forme pétrolière de Lukoil en mer Caspienne est visée ; en février 2026, la raffinerie de Lukoil à Oukhta, à environ 1 700 km de la frontière ; le 5 mai 2026, deux Liutyi, accompagnés d''un missile **Flamingo**, visent de nouveau Tcheboksary.\n\n## Place dans l''histoire\nLe 21 juillet 2026, une variante à aller-retour, équipée de missiles air-sol de la taille de bombes MAM, est présentée au salon de Farnborough : le Liutyi y devient un drone de combat polyvalent, comparable au **Bayraktar TB2** employé plus tôt dans la guerre. Du drone jetable au drone réutilisable armé, l''évolution suit celle des besoins de l''armée ukrainienne, qui a fait de la frappe en profondeur par drone l''un de ses moyens d''action réguliers.',
    E'## Genesis\nThe **An-196 Liutyi** (Ukrainian for ''fierce'', also spelled Lyutyi) is a Ukrainian one-way attack drone developed by **Ukroboronprom** in October 2022. It was conceived as the Ukrainian counterpart of the Iranian **Shahed 136**, which Russia uses against Ukrainian cities and infrastructure: striking deep without risking a pilot, with a machine far cheaper than a missile.\n\n## Design\nPublic technical data remain scarce. The Liutyi is defined above all by its reach and payload: an example fitted with an upgraded 75 kg warhead was used in November 2024, and a long-range **AN-196 RS** version is advertised for targets 2,500 km away.\n\n## Operational career\nDuring the Russian invasion of Ukraine the Liutyi is used to strike Russian territory: refineries, industrial sites and military airfields. On 25 November 2024 an example with a 75 kg warhead hit a refinery at Saratov, more than 600 km from the Ukrainian border. On 5 July 2025 at least two drones attacked the VNIIR-Progress plant in Cheboksary, about 975 km away, which makes components for the **Su-34**, **S-300** systems and T-90M and T-14 tanks. In December 2025 a Lukoil offshore platform in the Caspian Sea was targeted; in February 2026 the Lukoil refinery at Ukhta, about 1,700 km from the border; on 5 May 2026 two Liutyi, together with a **Flamingo** missile, struck Cheboksary again.\n\n## Place in history\nOn 21 July 2026 a two-way variant fitted with air-to-surface missiles the size of MAM bombs was unveiled at the Farnborough air show: the Liutyi becomes a multi-purpose combat drone, comparable to the **Bayraktar TB2** used earlier in the war. From expendable drone to armed, reusable one, its evolution follows the needs of the Ukrainian army, for which deep strike by drone has become a regular means of action.',
    (SELECT id FROM countries WHERE code = 'UKR'),
    '2022-10-01',
    NULL,
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ANT'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Antonov An-196 Liutyi'), (SELECT id FROM missions WHERE name = 'Frappe stratégique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Antonov An-196 Liutyi'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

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
  engine_count      = 1,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **An-196 Liutyi** : drone d''attaque à sens unique, ogive améliorée de 75 kg employée dès novembre 2024\n- **AN-196 RS** : version à longue portée annoncée pour des cibles à 2 500 km\n- **Version à aller-retour** : variante armée de missiles air-sol, présentée à Farnborough le 21 juillet 2026',
  variants_en       = E'- **An-196 Liutyi**: one-way attack drone, upgraded 75 kg warhead used from November 2024\n- **AN-196 RS**: long-range version advertised for targets 2,500 km away\n- **Two-way variant**: version armed with air-to-surface missiles, unveiled at Farnborough on 21 July 2026',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Liutyi',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Krzysztof Popławski',
  image_licence     = 'CC BY 4.0'
WHERE name = 'Antonov An-196 Liutyi';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Antonov An-196 Liutyi';
