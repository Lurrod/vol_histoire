-- PZL M26 Iskierka
--
-- Photo : Jakowlew Jak-18, SP-YYY i PZL M-26 Iskierka SP-DIC, podczas Święta Lotnictwa Polskiego 2026 w Krakowie, 20260830 1733 0332.jpg
--   licence CC BY 4.0 — Jakub Hałun
--   https://commons.wikimedia.org/wiki/File:Jakowlew_Jak-18,_SP-YYY_i_PZL_M-26_Iskierka_SP-DIC,_podczas_%C5%9Awi%C4%99ta_Lotnictwa_Polskiego_2026_w_Krakowie,_20260830_1733_0332.jpg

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
    'PZL M26 Iskierka',
    'PZL M26 Iskierka',
    'PZL M26 Iskierka',
    'PZL M26 Iskierka',
    'L''« Étincelle » polonaise, un entraîneur de voltige monomoteur tiré d''un bimoteur de tourisme',
    'The Polish "Sparklet", a single-engine aerobatic trainer drawn from a light twin',
    '/assets/airplanes/pzl-m26-iskierka.jpg',
    E'## Genèse\nL''**M26 Iskierka** (« petite étincelle ») est conçu à l''usine **PZL Mielec** comme un avion économique pour la formation des pilotes civils et la présélection des pilotes militaires. Il permet de s''entraîner au vol à vue comme aux instruments, et à la voltige. Son concepteur principal est Krzysztof Piwek.\n\n## Conception\nSa construction s''inspire en partie du bimoteur utilitaire **PZL M-20 Mewa**, dérivé du Piper PA-34 Seneca II construit sous licence à Mielec, dont il reprend la dérive, la gouverne de direction et le train principal. C''est un monoplan à aile basse tout métal, répondant à la norme américaine FAR-23. Les deux pilotes sont assis en tandem sous une verrière commune, l''élève devant et l''instructeur derrière, sur un siège surélevé de 15 cm ; la verrière peut être larguée en urgence. Le train est tricycle escamotable et l''hélice tripale mesure 1,9 m. L''avion peut recevoir une caméra de tir et deux petits supports de bombes.\n\n## Essais et carrière\nLe premier prototype, le M26-00, équipé d''un moteur à plat PZL-Franklin de 205 ch, vole le 15 juillet 1986. Le second, le M26-01, reçoit un Lycoming AEIO-540-L1B5D de 300 ch et vole le 24 juin 1987 ; il est essayé en 1992 à l''école d''aviation militaire de Dęblin. Seuls neuf appareils sont construits, dont un reste en Pologne. Huit partent aux États-Unis à partir de 1996, sous le nom d''**Airwolf**, et deux sont livrés en 1998 à la Garde nationale vénézuélienne. Un projet de turbopropulseur Walter M601 est abandonné, car il aurait exigé de profondes modifications de la cellule.\n\n## Place dans l''histoire\nL''Iskierka n''a pas dépassé la petite série, et sa carrière tient en peu de lignes. Il reste pourtant proposé par PZL Mielec, certifié aux États-Unis, en Australie et en Europe (EASA). Il se range parmi les entraîneurs à hélice de sa génération, comme l''Epsilon français ou le SF.260 italien.',
    E'## Genesis\nThe **M26 Iskierka** ("little spark") was designed at **PZL Mielec** as an economical aircraft for training civil pilots and for the primary selection of military pilots. It allows training in visual and instrument flying, and in aerobatics. Its chief designer was Krzysztof Piwek.\n\n## Design\nIts construction is partly based on the twin-engine utility aircraft **PZL M-20 Mewa**, a derivative of the Piper PA-34 Seneca II built under licence at Mielec, from which it takes the fin, rudder and main landing gear. It is an all-metal low-wing monoplane built to the American FAR-23 standard. The two pilots sit in tandem under a common canopy, the student in front and the instructor behind on a seat raised by 15 cm; the canopy can be jettisoned in an emergency. The landing gear is a retractable tricycle and the three-bladed propeller is 1.9 m across. The aircraft can carry a camera gun and racks for two small bombs.\n\n## Testing and career\nThe first prototype, the M26-00, fitted with a 205 hp PZL-Franklin flat-six engine, flew on 15 July 1986. The second, the M26-01, received a 300 hp Lycoming AEIO-540-L1B5D and flew on 24 June 1987; it was tested in 1992 at the military flying school at Dęblin. Only nine aircraft were built, one of which remains in Poland. Eight went to the United States from 1996 under the name **Airwolf**, and two were delivered in 1998 to the Venezuelan National Guard. A plan to fit a Walter M601 turboprop was abandoned, as it would have required significant airframe changes.\n\n## Place in history\nThe Iskierka never went beyond a small series, and its career can be summed up in a few lines. It is nevertheless still offered by PZL Mielec, certified in the United States, Australia and Europe (EASA). It sits among the piston-engine trainers of its generation, such as the French Epsilon or the Italian SF.260.',
    (SELECT id FROM countries WHERE code = 'POL'),
    NULL,
    '1986-07-15',
    NULL,
    330,
    1410,
    (SELECT id FROM manufacturer WHERE code = 'PZL'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'PZL M26 Iskierka'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.295,
  wingspan          = 8.6,
  height            = 2.96,
  wing_area         = 14.0,
  empty_weight      = 1040,
  mtow              = 1315,
  service_ceiling   = NULL,
  climb_rate        = 7.5,
  g_limit_pos       = 6.0,
  g_limit_neg       = -3.0,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Textron Lycoming AEIO-540-L1B5 (300 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 9,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **M26-00** : premier prototype, moteur PZL-Franklin 6A-350C1 de 205 ch, premier vol le 15 juillet 1986\n- **M26-01** : second prototype, Lycoming AEIO-540-L1B5D de 300 ch, premier vol le 24 juin 1987\n- **Airwolf** : nom des huit appareils exportés aux États-Unis à partir de 1996\n- **Garde nationale vénézuélienne** : deux appareils livrés en 1998',
  variants_en       = E'- **M26-00**: first prototype, 205 hp PZL-Franklin 6A-350C1 engine, first flew on 15 July 1986\n- **M26-01**: second prototype, 300 hp Lycoming AEIO-540-L1B5D, first flew on 24 June 1987\n- **Airwolf**: name of the eight aircraft exported to the United States from 1996\n- **Venezuelan National Guard**: two aircraft delivered in 1998',

  -- Strate 4 : qualitatif
  nickname          = 'Airwolf',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/PZL_M26_Iskierka',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Jakub Hałun',
  image_licence     = 'CC BY 4.0'
WHERE name = 'PZL M26 Iskierka';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'PZL M26 Iskierka';
