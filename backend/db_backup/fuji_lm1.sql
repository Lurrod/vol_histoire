-- Fuji LM-1 Nikko
--
-- Photo : Fuji LM-1 Nikko (N8020K, cn 14) (4-10-2024).jpg
--   licence CC BY-SA 4.0 — ZLEA
--   https://commons.wikimedia.org/wiki/File:Fuji_LM-1_Nikko_(N8020K,_cn_14)_(4-10-2024).jpg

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
    'Fuji LM-1 Nikko',
    'Fuji LM-1 Nikko',
    'Fuji LM-1 Nikko',
    'Fuji LM-1 Nikko',
    'Un Mentor rallongé à quatre places, l''avion de liaison des forces d''autodéfense japonaises',
    'A stretched four-seat Mentor, the liaison aircraft of Japan''s Self-Defense Forces',
    '/assets/airplanes/fuji-lm1-nikko.jpg',
    E'## Genèse\nAu début des années 1950, **Fuji Heavy Industries** construit sous licence 176 biplaces d''entraînement **Beechcraft T-34 Mentor**. Le constructeur en tire un avion de liaison à quatre places, le **LM-1**, qui reçoit le nom de Nikko et effectue son premier vol le 6 juin 1955.\n\n## Conception\nFuji conserve l''aile, le train d''atterrissage et l''empennage du Mentor, mais leur associe un tronçon central de fuselage rallongé, capable d''accueillir un pilote et trois passagers. Un moteur à plat Continental O-470 de six cylindres et 225 ch entraîne l''hélice ; l''avion atteint 298 km/h et croise à 253 km/h, avec un plafond de 5 300 m.\n\n## Carrière opérationnelle\nVingt-sept LM-1 sont produits en 1955 et 1956 et livrés aux forces d''autodéfense pour la liaison et les missions générales. Les sources divergent sur l''arme utilisatrice : certaines citent la Force aérienne d''autodéfense, mais les exemplaires préservés portent les marques de la Force terrestre d''autodéfense. Une version plus puissante à moteur Lycoming, le **LM-2**, n''est construite qu''à deux exemplaires. Retirés du service, plusieurs LM-1 sont vendus sur le marché civil américain, où ils volent encore comme avions de collection.\n\n## Place dans l''histoire\nLe Nikko montre comment Fuji, après avoir appris son métier en construisant le Mentor sous licence, sait déjà l''adapter à un autre usage que l''entraînement. La même cellule de Mentor donnera encore le **KM-2**, et en Thaïlande le RTAF-2.',
    E'## Genesis\nIn the early 1950s **Fuji Heavy Industries** licence-built 176 **Beechcraft T-34 Mentor** two-seat trainers for the Japanese forces. The manufacturer then derived from it a four-seat liaison aircraft, the **LM-1**, named Nikko, which made its first flight on 6 June 1955.\n\n## Design\nFuji kept the Mentor''s wing, undercarriage and tail assembly, but combined them with a new, lengthened centre fuselage able to carry a pilot and three passengers. A 225 hp six-cylinder Continental O-470 flat engine drove the propeller; the aircraft reached 298 km/h and cruised at 253 km/h, with a ceiling of 5,300 m.\n\n## Operational career\nTwenty-seven LM-1s were built in 1955 and 1956 and delivered to the Self-Defense Forces for liaison and general duties. Sources differ on the service that used them: some name the Air Self-Defense Force, but the preserved examples wear Ground Self-Defense Force markings. A more powerful Lycoming-engined version, the **LM-2**, was built in only two examples. Once withdrawn, several LM-1s were sold on the US civil market, where they still fly as warbirds.\n\n## Place in history\nThe Nikko shows how Fuji, having learned its trade by licence-building the Mentor, was already able to adapt it to a role other than training. The same Mentor airframe would go on to produce the **KM-2**, and in Thailand the RTAF-2.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    NULL,
    '1955-06-06',
    NULL,
    298,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'FUJ'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fuji LM-1 Nikko'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.9,
  wingspan          = 9.98,
  height            = 3.63,
  wing_area         = 16.5,
  empty_weight      = 1013,
  mtow              = 1531,
  service_ceiling   = 5300,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Continental O-470 (225 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1955,
  production_end    = 1956,
  units_built       = 27,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **LM-1 Nikko** : avion de liaison à quatre places, moteur Continental de 225 ch, 27 exemplaires\n- **LM-11 Supernikko** : projet plus puissant à moteur Lycoming GSO-480, devenu le LM-2\n- **LM-2** : version à moteur Lycoming, deux exemplaires\n- **RTAF-2** : dérivé développé en Thaïlande',
  variants_en       = E'- **LM-1 Nikko**: four-seat liaison aircraft, 225 hp Continental engine, 27 built\n- **LM-11 Supernikko**: more powerful project with a Lycoming GSO-480 engine, which became the LM-2\n- **LM-2**: Lycoming-engined version, two built\n- **RTAF-2**: derivative developed in Thailand',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fuji_LM-1_Nikko',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'ZLEA',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Fuji LM-1 Nikko';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fuji LM-1 Nikko';
