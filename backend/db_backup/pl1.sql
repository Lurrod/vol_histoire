-- Pazmany PL-1 Laminar / AIDC PL-1B Chien Shou
--
-- Photo : ROCAF PL-1B(5843)介壽號.jpg
--   licence CC0 — 廢柴老闆
--   https://commons.wikimedia.org/wiki/File:ROCAF_PL-1B(5843)介壽號.jpg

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
    'Pazmany PL-1',
    'Pazmany PL-1',
    'Pazmany PL-1 Laminar / AIDC PL-1B Chien Shou',
    'Pazmany PL-1 Laminar / AIDC PL-1B Chien Shou',
    'Un biplace de loisir américain devenu l''entraîneur élémentaire de l''aviation taïwanaise',
    'An American homebuilt two-seater that became the elementary trainer of the Taiwanese air force',
    '/assets/airplanes/pazmany-pl1b.jpg',
    E'## Genèse\nLe PL-1 Laminar est la première conception de Ladislao Pazmany, destinée au marché de la construction amateur et commercialisée par sa société, la **Pazmany Aircraft Corporation**. Le prototype vole pour la première fois le 23 mars 1962. C''est un monoplan à aile basse cantilever, à train tricycle fixe et à deux places côte à côte, mû par un **Continental C-90** de 95 ch.\n\n## Conception\nL''**Aerospace Industrial Development Corporation** (AIDC) de Taïwan acquiert les plans et construit un PL-1 pour évaluation, qui vole le 26 octobre 1968. Elle produit ensuite 58 **PL-1B** pour l''armée de l''air de la République de Chine, équipés d''un **Avco Lycoming O-320** de 150 ch ; le nom de l''appareil s''écrit Chien-Shou, Chieh Shou ou Cheinshou selon les sources.\n\n## Carrière opérationnelle\nLe PL-1B sert d''entraîneur élémentaire à l''armée de l''air et aussi à l''armée de terre de la République de Chine. La construction en série est située de 1968 à 1974 et le retrait du service en 1982, des dates que toutes les sources ne reprennent pas.\n\n## Place dans l''histoire\nPazmany dessine peu après une version améliorée, le **PL-2**, au poste de pilotage un peu plus large et à la structure plus facile à construire en amateur. Évalué par plusieurs forces aériennes d''Asie du Sud-Est, il est construit sous licence en Indonésie sous le nom de LIPNUR LT-200. Un exemplaire de la famille sert aussi dans l''armée de l''air sud-vietnamienne, sous le nom de Tien Phong, « pionnier » ; d''autres sont prévus, mais le projet est annulé en 1972.',
    E'## Genesis\nThe PL-1 Laminar was the first design by Ladislao Pazmany, intended for the homebuilt market and marketed by his company, the **Pazmany Aircraft Corporation**. The prototype first flew on 23 March 1962. It is a cantilever low-wing monoplane with a fixed tricycle undercarriage and side-by-side seating for two, powered by a 95 hp **Continental C-90**.\n\n## Design\nTaiwan''s **Aerospace Industrial Development Corporation** (AIDC) acquired the plans and built one PL-1 for evaluation, which flew on 26 October 1968. It then built 58 **PL-1Bs** for the Republic of China Air Force, fitted with a 150 hp **Avco Lycoming O-320**; the aircraft''s name is spelt Chien-Shou, Chieh Shou or Cheinshou depending on the source.\n\n## Operational career\nThe PL-1B served as an elementary trainer with the air force and also with the Republic of China Army. Series production is placed between 1968 and 1974 and withdrawal from service in 1982, dates that not every source repeats.\n\n## Place in history\nSoon afterwards Pazmany drew up an improved version, the **PL-2**, with a slightly wider cockpit and a structure easier for amateurs to build. Evaluated by several South-East Asian air forces, it was built under licence in Indonesia as the LIPNUR LT-200. One aircraft of the family also served with the South Vietnamese air force under the name Tien Phong, "Pioneer"; more were planned, but the project was cancelled in 1972.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1962-03-23',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'PAZ'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Pazmany PL-1'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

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
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Avco Lycoming O-320 (150 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1968,
  production_end    = 1974,
  units_built       = 58,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **PL-1** : version d''origine, avion léger de construction amateur, Continental C-90 de 95 ch\n- **PL-1B / Chien Shou** : version construite sous licence par AIDC, Lycoming O-320 de 150 ch ; 58 exemplaires\n- **PL-2** : cockpit plus large et plus arrondi, dièdre accru, construit en Indonésie sous le nom de LT-200',
  variants_en       = E'- **PL-1**: original design, light aircraft for amateur construction, 95 hp Continental C-90\n- **PL-1B / Chien Shou**: licence-built version by AIDC, 150 hp Lycoming O-320; 58 built\n- **PL-2**: wider, more rounded cockpit, increased dihedral, built in Indonesia as the LT-200',

  -- Strate 4 : qualitatif
  nickname          = 'Chien Shou',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/AIDC_PL-1_Chien-Shou',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Pazmany_PL-1',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = '廢柴老闆',
  image_licence     = 'CC0'
WHERE name = 'Pazmany PL-1';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Pazmany PL-1';
