-- Harbin BZK-005
--
-- Photo : 2025-02-26 PLA BZK-005.jpg
--   licence CC BY 4.0 — Japan Ministry of Defense / Japan Air Self Defense Force
--   https://commons.wikimedia.org/wiki/File:2025-02-26_PLA_BZK-005.jpg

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
    'Harbin BZK-005',
    'Harbin BZK-005',
    'Harbin BZK-005',
    'Harbin BZK-005',
    'Quarante heures d''autonomie et un dôme satellite sur le dos, le guetteur chinois de la mer de Chine orientale',
    'Forty hours aloft and a satellite dome on its back, China''s watcher over the East China Sea',
    '/assets/airplanes/harbin-bzk005.jpg',
    E'## Genèse\nLe **BZK-005** est un drone de reconnaissance à moyenne altitude et longue endurance conçu par le groupe aéronautique de **Harbin**. Il est dévoilé au salon de Zhuhai en 2006, où le constructeur présente au public des maquettes et des vidéos de l''appareil. Il entre ensuite en service dans la marine et dans l''armée de l''air chinoises, qui en font un outil de surveillance à longue distance.\n\n## Conception\nLe drone intègre quelques dispositifs de réduction de signature. Le grand dôme qui bombe le dessus du fuselage abriterait l''antenne de sa liaison de données par satellite, tandis qu''une tourelle électro-optique est placée sous le fuselage. Pour 9 m de long, il déploie 19 m d''envergure ; sa masse au décollage avoisine 1 250 kg, pour plus de 150 kg de charge utile. Il croise entre 150 et 180 km/h, plafonne à 8 000 m et peut tenir l''air 40 heures.\n\n## Carrière opérationnelle\nEn août 2011, un BZK-005 s''écrase dans un champ près de Xingtai, dans le Hebei. En avril 2019, l''armée chinoise confirme l''emploi du drone pour la surveillance maritime au-dessus de la mer de Chine orientale ; l''un d''eux provoque alors le décollage d''urgence de chasseurs de la Force aérienne d''autodéfense japonaise. En août 2021, un BZK-005 est repéré au même endroit aux côtés de deux **Shaanxi Y-9** ; il s''agirait d''une version de surveillance étendue, dotée d''un radôme de radar à synthèse d''ouverture sous le nez et d''une tourelle électro-optique et infrarouge ventrale. On lui prête 84 exemplaires dans l''armée de l''air et 21 dans l''aéronavale.\n\n## Place dans l''histoire\nLe BZK-005 a fait souche : le **BZK-005C**, révélé le 11 novembre 2018, ajoute la frappe à la reconnaissance avec plus de 300 kg de bombes ou de missiles, et le **BZK-005E**, version d''exportation commercialisée par Norinco sous le nom de Sky Saker FX1000A, porte la masse au décollage à 1 500 kg. Le 10 juin 2024, l''armée mauritanienne annonce en avoir reçu ; elle en aligne huit. Né comme simple drone de surveillance, le BZK-005 est devenu en une douzaine d''années l''un des yeux de la Chine au-dessus des mers qui la bordent.',
    E'## Genesis\nThe **BZK-005** is a medium-altitude, long-endurance reconnaissance drone designed by the **Harbin** aircraft group. It was unveiled at the 2006 Zhuhai Airshow, where the manufacturer showed models and videos of the aircraft to the public. It then entered service with the Chinese navy and air force, which use it as a long-range surveillance tool.\n\n## Design\nThe drone incorporates a few signature-reduction features. The large dome bulging from the top of the fuselage is thought to house its satellite data link antenna, while an electro-optical turret sits under the fuselage. For a length of 9 m it spans 19 m; its take-off weight is around 1,250 kg, with a payload of over 150 kg. It cruises at 150 to 180 km/h, has a ceiling of 8,000 m and can stay aloft for 40 hours.\n\n## Operational career\nIn August 2011 a BZK-005 crashed into a field near Xingtai, in Hebei province. In April 2019 its use by the Chinese military for maritime surveillance over the East China Sea was confirmed; one of them prompted a scramble by Japan Air Self-Defense Force fighters. In August 2021 a BZK-005 was spotted in the same area alongside two **Shaanxi Y-9s**; it was thought to be a wide-area surveillance version, with a synthetic-aperture radar radome under the nose and a ventral electro-optical and infrared turret. It is credited with 84 aircraft in the air force and 21 in naval aviation.\n\n## Place in history\nThe BZK-005 spawned a family: the **BZK-005C**, revealed on 11 November 2018, adds strike to reconnaissance with more than 300 kg of bombs or missiles, and the **BZK-005E**, an export version marketed by Norinco as the Sky Saker FX1000A, raises take-off weight to 1,500 kg. On 10 June 2024 the Mauritanian armed forces announced they had received some; they field eight. Born as a simple surveillance drone, the BZK-005 has become in a dozen years one of China''s eyes over its surrounding seas.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'HAMC'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Harbin BZK-005'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Harbin BZK-005'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique')),
((SELECT id FROM airplanes WHERE name = 'Harbin BZK-005'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9,
  wingspan          = 19,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 1250,
  service_ceiling   = 8000,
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
  operators_count   = 3,
  variants          = E'- **BZK-005** : version de reconnaissance non armée, dévoilée à Zhuhai en 2006\n- **Version de surveillance étendue** : radôme de radar à synthèse d''ouverture sous le nez, repérée en août 2021\n- **BZK-005C** : version de reconnaissance et d''attaque, plus de 300 kg d''armement, révélée le 11 novembre 2018\n- **BZK-005E (Sky Saker FX1000A)** : version d''exportation de 1 500 kg, 370 kg de charge utile, jusqu''à 40 heures d''endurance',
  variants_en       = E'- **BZK-005**: unarmed reconnaissance version, unveiled at Zhuhai in 2006\n- **Wide-area surveillance version**: synthetic-aperture radar radome under the nose, spotted in August 2021\n- **BZK-005C**: reconnaissance and attack version, over 300 kg of weapons, revealed on 11 November 2018\n- **BZK-005E (Sky Saker FX1000A)**: 1,500 kg export version, 370 kg payload, up to 40 hours'' endurance',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Harbin_BZK-005',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Japan Ministry of Defense / Japan Air Self-Defense Force',
  image_licence     = 'CC BY 4.0'
WHERE name = 'Harbin BZK-005';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Harbin BZK-005';
