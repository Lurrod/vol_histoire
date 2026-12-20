-- RTAF-5 (B.ThO.5)
--
-- Photo : RTAF-5 (7880743608).jpg
--   licence CC BY-SA 3.0 — Aeroprints.com
--   https://commons.wikimedia.org/wiki/File:RTAF-5_(7880743608).jpg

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
    'RTAF-5',
    'RTAF-5',
    'RTAF-5 (B.ThO.5)',
    'RTAF-5 (B.ThO.5)',
    'Un biplace thaïlandais à double fuseau et turbopropulseur propulsif, resté prototype',
    'A Thai twin-boom two-seater with a pusher turboprop, which never left prototype stage',
    '/assets/airplanes/rtaf5.jpg',
    E'## Genèse\nEn 1976, le Centre de développement des sciences et des systèmes d''armes de l''armée de l''air royale thaïlandaise, installé à la base de Don Muang (Bangkok), entreprend un avion d''entraînement et de contrôle aérien avancé, le **RTAF-5** (**B.ThO.5**).\n\n## Conception\nC''est un monoplan à aile haute, tout métal, à double poutre de queue, dont le fuselage rappelle celui de l''**OV-10 Bronco**. Il est mû par un seul turbopropulseur **Allison 250** monté à l''arrière du fuselage, avec un train rétractable à roulette avant, quatre points d''emport sous les ailes et des réservoirs en bouts d''ailes.\n\n## Essais\nLe prototype vole pour la première fois le 5 octobre 1984, train sorti pour les premiers essais. Un second exemplaire sert aux essais statiques.\n\n## Place dans l''histoire\nLe développement est retardé par la fabrication sous licence du **RFB Fantrainer** par la RTAF, puis abandonné. Seul le prototype a volé ; il est conservé au musée de l''armée de l''air royale thaïlandaise.',
    E'## Genesis\nIn 1976 the Science and Weapon Systems Development Centre of the Royal Thai Air Force, based at Don Muang Air Base, Bangkok, began work on a trainer and forward air control aircraft, the **RTAF-5** (**B.ThO.5**).\n\n## Design\nIt was an all-metal, high-wing, twin-boom monoplane whose fuselage resembled that of the **OV-10 Bronco**. It was powered by a single **Allison 250** turboprop at the rear of the fuselage, with a retractable nosewheel undercarriage, four underwing hardpoints and wingtip fuel tanks.\n\n## Testing\nThe prototype first flew on 5 October 1984, with the undercarriage fixed for the early tests. A second example was used for static testing.\n\n## Place in history\nDevelopment was delayed by the RTAF''s licence production of the **RFB Fantrainer**, and eventually abandoned. Only the prototype flew; it is preserved at the Royal Thai Air Force Museum.',
    (SELECT id FROM countries WHERE code = 'THA'),
    '1976-01-01',
    '1984-10-05',
    NULL,
    333,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'RTAF'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'RTAF-5'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'RTAF-5'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.96,
  wingspan          = 9.55,
  height            = 3.05,
  wing_area         = 15.67,
  empty_weight      = 1645,
  mtow              = 2154,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Allison 250-B17-C (420 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1984,
  production_end    = 1984,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **RTAF-5 (B.ThO.5)** : prototype volant, 1984\n- **Cellule d''essais statiques** : second exemplaire, jamais volé\n- **Emport** : quatre points sous les ailes, jusqu''à 68 kg à l''intérieur et 45 kg à l''extérieur',
  variants_en       = E'- **RTAF-5 (B.ThO.5)**: flying prototype, 1984\n- **Static test airframe**: second example, never flown\n- **Load**: four underwing points, up to 68 kg inboard and 45 kg outboard',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/RTAF-5',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Aeroprints.com',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'RTAF-5';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'RTAF-5';
