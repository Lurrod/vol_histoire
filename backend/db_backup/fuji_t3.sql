-- Fuji T-3
--
-- Photo : JASDF T-3(81-5501) left side view at Shizuhama Air Base September 25, 2016.jpg
--   licence CC BY-SA 4.0 — Hunini
--   https://commons.wikimedia.org/wiki/File:JASDF_T-3(81-5501)_left_side_view_at_Shizuhama_Air_Base_September_25,_2016.jpg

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
    'Fuji T-3',
    'Fuji T-3',
    'Fuji T-3',
    'Fuji T-3',
    'Entraîneur de base à hélice de l''armée de l''air japonaise, dérivé du T-34 Mentor et resté en service près de trente ans',
    'Propeller-driven basic trainer of the Japanese air force, derived from the T-34 Mentor and flown for nearly thirty years',
    '/assets/airplanes/fuji-t3.jpg',
    E'## Genèse\nLa Force aérienne d''autodéfense japonaise cherche un avion d''entraînement de base à hélice. **Fuji Heavy Industries** part du **Fuji KM-2**, lui-même une évolution à quatre places du **T-34 Mentor** dotée d''un moteur plus puissant. Le projet porte d''abord le nom de **KM-2B**.\n\n## Conception\nLe KM-2B associe la structure et le moteur du KM-2 à la cabine en tandem du T-34 Mentor, avec un élève et un instructeur. Le moteur est un **Lycoming IGSO-480** à six cylindres à plat de 254 kW (341 ch), qui entraîne une hélice tripale à vitesse constante. L''avion vole pour la première fois le 17 janvier 1978.\n\n## Carrière opérationnelle\nLa Force aérienne d''autodéfense en commande cinquante exemplaires, désignés **T-3**, et la production se poursuit jusqu''en 1982. Ils équipent les 11e et 12e Hiko-Kyoikudan, les groupes d''instruction en vol. Le T-3 est retiré du service en 2007.\n\n## Place dans l''histoire\nSon remplaçant est le **Fuji T-7**, une variante à turbopropulseur du T-3 équipée d''un Allison 250 de 400 ch. Le T-3 aura formé les élèves-pilotes japonais pendant près de trente ans.',
    E'## Genesis\nThe Japan Air Self-Defense Force was looking for a propeller-driven basic trainer. **Fuji Heavy Industries** started from the **Fuji KM-2**, itself a four-seat development of the **T-34 Mentor** with a more powerful engine. The project was first known as the **KM-2B**.\n\n## Design\nThe KM-2B combined the structure and engine of the KM-2 with the tandem cockpit of the T-34 Mentor, seating a student and an instructor. The engine was a six-cylinder flat **Lycoming IGSO-480** of 254 kW (341 hp), driving a three-bladed constant-speed propeller. The aircraft first flew on 17 January 1978.\n\n## Operational career\nThe Air Self-Defense Force ordered fifty, designated **T-3**, and production continued until 1982. They equipped the 11th and 12th Hiko-Kyoikudan, the flying training groups. The T-3 was retired from service in 2007.\n\n## Place in history\nIts replacement was the **Fuji T-7**, a turboprop variant of the T-3 fitted with a 400 shp Allison 250. The T-3 trained Japanese student pilots for nearly thirty years.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    NULL,
    '1978-01-17',
    NULL,
    377,
    1038,
    (SELECT id FROM manufacturer WHERE code = 'FUJ'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fuji T-3'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.04,
  wingspan          = 10,
  height            = 3.02,
  wing_area         = 16.5,
  empty_weight      = 1120,
  mtow              = 1510,
  service_ceiling   = 8170,
  climb_rate        = 7.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming IGSO-480 (341 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1978,
  production_end    = 1982,
  units_built       = 50,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **KM-2B** : désignation du projet, qui associe la structure et le moteur du KM-2 à la cabine en tandem du T-34\n- **T-3** : version de série de la Force aérienne d''autodéfense japonaise, cinquante exemplaires jusqu''en 1982\n- **T-7** : variante à turbopropulseur Allison 250 de 400 ch, qui remplace le T-3 à partir de 2007',
  variants_en       = E'- **KM-2B**: project designation, combining the structure and engine of the KM-2 with the tandem cockpit of the T-34\n- **T-3**: production version for the Japan Air Self-Defense Force, fifty built until 1982\n- **T-7**: turboprop variant with a 400 shp Allison 250, replacing the T-3 from 2007',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fuji_T-3',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Hunini',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Fuji T-3';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fuji T-3';
