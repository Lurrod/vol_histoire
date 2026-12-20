-- NCSIST Chien Hsiang (劍翔)
--
-- Photo : Chien hsiang loitering munition.jpg
--   licence CC BY-SA 4.0 — Kenchen945
--   https://commons.wikimedia.org/wiki/File:Chien_hsiang_loitering_munition.jpg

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
    'NCSIST Chien Hsiang',
    'NCSIST Chien Hsiang',
    'NCSIST Chien Hsiang (劍翔)',
    'NCSIST Chien Hsiang (劍翔)',
    'La munition rôdeuse antiradar de Taïwan, tirée depuis des remorques à douze caissons',
    'Taiwan''s anti-radiation loitering munition, fired from trailers carrying twelve box launchers',
    '/assets/airplanes/ncsist-chien-hsiang.jpg',
    E'## Genèse\nLe **Chien Hsiang** (劍翔, « Épée qui s''élève ») est une munition rôdeuse antiradar taïwanaise, développée et produite par le **NCSIST**, l''Institut national de science et de technologie Chung-Shan. Son rôle principal est de frapper les radars, les émetteurs et les systèmes associés de l''adversaire. Il est comparable au **IAI Harpy** israélien, mais le NCSIST affirme que la ressemblance est fortuite et que la plate-forme est entièrement nationale.\n\n## Conception\nLe drone mesure 1,2 m de long pour 2 m d''envergure, avec une aile delta et une hélice propulsive. Sa vitesse maximale rapportée est de 185 km/h. Une version à boule optique sous le nez a été exposée. Le lanceur principal est une remorque à douze caissons ; le tir est aussi possible depuis des positions fixes et des navires.\n\n## Carrière opérationnelle\nLe Chien Hsiang est exposé pour la première fois en 2017 au salon aérospatial et de défense de Taipei. En 2019, le commandement de la défense aérienne et des missiles de l''armée de l''air taïwanaise annonce un programme de cinq ans, de 80 milliards de dollars taïwanais (environ 2,54 milliards de dollars américains), pour constituer une force complète de drones antiradar. En 2022, la production aurait de l''avance sur le calendrier, et les premières commandes devaient s''achever en 2024 ou 2025.\n\n## Place dans l''histoire\nDeux dérivés à ogive plus grosse, antinavires, sont présentés en 2023, ainsi qu''une version leurre conçue pour tromper les défenses antiaériennes en accompagnant les munitions d''attaque. Le Chien Hsiang montre la volonté de Taïwan de se doter d''une arme de frappe contre les radars qui repose sur son propre institut de recherche.',
    E'## Genesis\nThe **Chien Hsiang** (劍翔, ''Rising Sword'') is a Taiwanese anti-radiation loitering munition developed and built by the **NCSIST**, the National Chung-Shan Institute of Science and Technology. Its main role is to strike enemy radars, transmitters and associated systems. It is comparable to the Israeli **IAI Harpy**, but the NCSIST says the resemblance is coincidental and that the platform is entirely indigenous.\n\n## Design\nThe drone is 1.2 m long with a 2 m wingspan, a delta wing and a pusher propeller. Its reported top speed is 185 km/h. A version with a sensor ball under the nose has been displayed. The main launcher is a trailer with twelve box launchers; firing is also possible from fixed positions and from ships.\n\n## Operational career\nThe Chien Hsiang was first exhibited in 2017 at the Taipei Aerospace and Defence Technology Exhibition. In 2019 the Taiwanese air force''s Air Defence and Missile Command announced a five-year project worth NT$80 billion (about US$2.54 billion) to build a full force of anti-radiation drones. In 2022 production was reported ahead of schedule, with initial procurement expected to be completed by 2024 or 2025.\n\n## Place in history\nTwo anti-ship derivatives with larger warheads were shown in 2023, along with a decoy version designed to confuse air defences when flown with the strike munitions. The Chien Hsiang shows Taiwan''s wish to field a weapon against radars resting on its own research institute.',
    (SELECT id FROM countries WHERE code = 'TWN'),
    NULL,
    NULL,
    NULL,
    185,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NCSI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'NCSIST Chien Hsiang'), (SELECT id FROM tech WHERE name = 'Aile delta'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'NCSIST Chien Hsiang'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.2,
  wingspan          = 2,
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
  variants          = E'- **Chien Hsiang antiradar** : version d''origine, tirée depuis une remorque à douze caissons\n- **Version à boule optique** : capteur sous le nez, exposée\n- **Version leurre** : conçue pour tromper les défenses aériennes avec les munitions d''attaque\n- **Versions antinavires** : deux dérivés à ogive plus grosse, présentés en 2023',
  variants_en       = E'- **Anti-radiation Chien Hsiang**: original version, fired from a trailer with twelve box launchers\n- **Sensor-ball version**: sensor under the nose, displayed\n- **Decoy version**: designed to confuse air defences alongside the strike munitions\n- **Anti-ship versions**: two derivatives with larger warheads, shown in 2023',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/NCSIST_Chien_Hsiang',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Kenchen945',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'NCSIST Chien Hsiang';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'NCSIST Chien Hsiang';
