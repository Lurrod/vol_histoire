-- AVIC WZ-8 (Wu Zhen-8)
--
-- Photo : WZ-8 at Airshow China Zhuhai 2022.jpg
--   licence CC BY-SA 4.0 — Infinty 0
--   https://commons.wikimedia.org/wiki/File:WZ-8_at_Airshow_China_Zhuhai_2022.jpg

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
    'AVIC WZ-8',
    'AVIC WZ-8',
    'AVIC WZ-8 (Wu Zhen-8)',
    'AVIC WZ-8 (Wu Zhen-8)',
    'Largué sous le ventre d''un H-6M, le drone-fusée chinois de reconnaissance stratégique',
    'Dropped from beneath an H-6M, China''s rocket-powered strategic reconnaissance drone',
    '/assets/airplanes/avic-wz8.jpg',
    E'## Genèse\nRepéré par des analystes sur des images satellites de bases d''essais de l''armée de l''air chinoise, le **WZ-8** (*Wu Zhen*, « reconnaissance sans pilote ») est révélé au public le 1er octobre 2019, lors du défilé du 70e anniversaire de la République populaire, puis exposé au salon de Zhuhai en 2021. Produit par **AVIC**, il est destiné à la reconnaissance stratégique au-dessus de l''Asie orientale, Taïwan, la Corée du Sud et le Japon en tête. Un tel appareil, capable de survoler à répétition une zone d''intérêt à grande vitesse et très haute altitude, doit répondre aux besoins de renseignement là où l''appui des satellites ne peut être assuré.\n\n## Conception\nLe WZ-8 ne décolle pas par ses propres moyens : un bombardier **Xian H-6M** l''emporte sous son fuselage et le largue une fois atteintes la vitesse et l''altitude voulues. Ses deux moteurs-fusées YF50 s''allument alors et le portent jusqu''à son régime de croisière. Sa silhouette rappelle de loin le planeur hypersonique DF-ZF et le drone américain **Lockheed D-21**, dont il diffère par les dimensions, la propulsion et la vitesse. Ses capteurs comprennent l''imagerie électro-optique et un radar à synthèse d''ouverture. Ses performances restent incertaines : le constructeur annonce une croisière supersonique à 50 000 m, quand un document du renseignement américain le représente à Mach 3 et 30 000 m au-dessus de Taïwan ou de la mer Jaune.\n\n## Carrière opérationnelle\nLe drone aurait été déployé sur la base d''Anqing en 2021. Un rapport américain de janvier 2023, rendu public par une fuite de documents classifiés, estime que la Chine a « presque certainement » créé sa première unité de drones supersoniques sur la base de Liu''an, dans l''Anhui, sous l''autorité du commandement du théâtre Est, chargé des opérations face à Taïwan et en mer de Chine orientale. Le WZ-8 et ses H-6M porteurs relèveraient de la 10e division de bombardement.\n\n## Place dans l''histoire\nLe WZ-8 renoue avec une formule déjà explorée par le D-21 américain : un drone de reconnaissance rapide largué par un avion porteur. Pour les analystes taïwanais, sa cible première ne serait pas Taïwan mais les bases américaines du Pacifique, au service d''une stratégie de déni d''accès ; d''autres estiment que le Japon, l''Inde et toute l''Asie du Sud-Est doivent aussi s''en inquiéter.',
    E'## Genesis\nSpotted by analysts on satellite images of Chinese air force test bases, the **WZ-8** (*Wu Zhen*, "unmanned reconnaissance") was revealed to the public on 1 October 2019, at the parade for the 70th anniversary of the People''s Republic, then displayed at the Zhuhai Airshow in 2021. Produced by **AVIC**, it is intended for strategic reconnaissance over East Asia, Taiwan, South Korea and Japan above all. Such an aircraft, able to fly repeatedly over an area of interest at high speed and very high altitude, is meant to meet intelligence needs where satellite support cannot be sustained.\n\n## Design\nThe WZ-8 cannot take off under its own power: a **Xian H-6M** bomber carries it under its fuselage and releases it once the required speed and altitude are reached. Its two YF50 rocket motors then ignite and take it to its operating speed. Its shape loosely recalls the DF-ZF hypersonic glide vehicle and the American **Lockheed D-21** drone, from which it differs in size, propulsion and speed. Its sensors include electro-optical imaging and synthetic-aperture radar. Its performance remains uncertain: the manufacturer claims supersonic cruise at 50,000 m, while a US intelligence document showed it at Mach 3 and 30,000 m over Taiwan or the Yellow Sea.\n\n## Operational career\nThe drone was reportedly deployed at Anqing Airbase in 2021. A US report of January 2023, made public by a leak of classified documents, judged that China had "almost certainly" established its first supersonic drone unit at Liu''an Airbase in Anhui, under the Eastern Theater Command, which is responsible for operations against Taiwan and in the East China Sea. The WZ-8 and its H-6M carriers are reported to belong to the 10th Bomber Division.\n\n## Place in history\nThe WZ-8 returns to a formula already explored by the American D-21: a fast reconnaissance drone launched from a carrier aircraft. For Taiwanese analysts its primary target would not be Taiwan but US bases in the Pacific, as part of an anti-access strategy; others argue that Japan, India and all of Southeast Asia should also worry about it.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AVIC'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'AVIC WZ-8'), (SELECT id FROM tech WHERE name = 'Moteur-fusée'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'AVIC WZ-8'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.5,
  wingspan          = 6.7,
  height            = 2.2,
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
  engine_name       = 'YF50',
  engine_count      = 2,
  engine_type       = 'Moteur-fusée',
  engine_type_en    = 'Rocket engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **WZ-8** : drone de reconnaissance stratégique largué par avion porteur, dévoilé le 1er octobre 2019\n- **Porteur Xian H-6M** : bombardier qui emporte le drone sous son fuselage jusqu''au point de largage\n- **Propulsion** : deux moteurs-fusées YF50 allumés après le largage\n- **Capteurs** : imagerie électro-optique et radar à synthèse d''ouverture',
  variants_en       = E'- **WZ-8**: strategic reconnaissance drone launched from a carrier aircraft, unveiled on 1 October 2019\n- **Xian H-6M carrier**: bomber that carries the drone under its fuselage to the release point\n- **Propulsion**: two YF50 rocket motors ignited after release\n- **Sensors**: electro-optical imaging and synthetic-aperture radar',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/AVIC_WZ-8',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Infinty 0',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'AVIC WZ-8';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'AVIC WZ-8';
