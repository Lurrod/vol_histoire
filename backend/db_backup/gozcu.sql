-- TAI Gözcü
--
-- Photo : GozcuIHA01.JPG
--   licence CC BY-SA 3.0 — KIZILSUNGUR at Turkish Wikipedia
--   https://commons.wikimedia.org/wiki/File:GozcuIHA01.JPG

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
    'TAI Gözcü',
    'TAI Gözcü',
    'TAI Gözcü',
    'TAI Gözcü',
    'Drone tactique d''observation turc à aile delta, lancé à la catapulte et récupéré sous parachute',
    'Turkish tactical observation drone with a delta wing, catapult-launched and parachute-recovered',
    '/assets/airplanes/tai-gozcu.jpg',
    E'## Genèse\nLe **Gözcü** (« observateur » en turc) est un drone tactique radiocommandé à courte portée, conçu, développé et construit par **TAI**, l''industrie aérospatiale turque. Il est destiné aux forces armées turques pour le renseignement, la surveillance, l''acquisition d''objectifs et la reconnaissance. Son emploi prévu est un service permanent contre les infiltrations et les activités terroristes dans le sud-est de la Turquie.\n\n## Conception\nEntièrement en composites, le drone a une aile delta et un empennage en V, et son moteur Wankel de 38 ch (28 kW) pousse l''appareil depuis l''arrière. Il est lancé à la catapulte et récupéré par parachute. Il pèse 85 kg au décollage au plus, emporte 8 kg de charge utile, dont un capteur électro-optique et infrarouge, et transmet des images en temps réel jusqu''à 50 km. Il navigue par points de passage et sait voler de façon autonome ; sa vitesse maximale est de 170 km/h, son autonomie de plus de deux heures et son plafond de 3 700 m.\n\n## Essais\nLe premier vol a lieu le 6 mars 2007 et le premier vol avec caméra le 4 avril. Le prototype est présenté au public au salon de l''industrie de défense IDEF en mai 2007, puis défile pour la fête de la Victoire à la fin d''août. Les essais de septembre 2007 montrent que l''appareil, trop rapide, ne parvient pas d''abord à suivre les véhicules au sol qu''il survole : à la différence des cibles volantes, reconnaissent les responsables de TAI, un drone de surveillance doit voler plus lentement. Il est présenté pour la première fois à un exercice militaire lors d''EFES-2010.\n\n## Place dans l''histoire\nLe Gözcü est présenté comme un drone en service dans les forces armées turques. Il fait partie des drones tactiques turcs des années 2000, comme le Bayraktar Mini, avant les grands drones d''endurance Anka et Aksungur de TAI.',
    E'## Genesis\nThe **Gözcü** (''observer'' in Turkish) is a short-range radio-controlled tactical drone designed, developed and built by **TAI**, the Turkish aerospace industry. It is intended for the Turkish armed forces for intelligence, surveillance, target acquisition and reconnaissance. Its planned use is nonstop service against infiltration and terrorist activity in south-eastern Turkey.\n\n## Design\nBuilt entirely of composites, the drone has a delta wing and a V-tail, and its 38 hp (28 kW) Wankel engine pushes the aircraft from the rear. It is catapult-launched and recovered by parachute. It weighs at most 85 kg at take-off, carries an 8 kg payload that includes an electro-optical and infrared sensor, and sends real-time images up to 50 km. It navigates by waypoints and can fly autonomously; its maximum speed is 170 km/h, its endurance over two hours and its ceiling 3,700 m.\n\n## Testing\nThe first flight took place on 6 March 2007 and the first flight with a camera on 4 April. The prototype was shown to the public at the IDEF defence industry fair in May 2007, then took part in the Victory Day parade at the end of August. Flight tests in September 2007 showed that the aircraft, being too fast, was at first unable to follow the vehicles on the ground beneath it: unlike target drones, TAI officials admitted, a surveillance drone must fly slower. It was shown at a military exercise for the first time during EFES-2010.\n\n## Place in history\nThe Gözcü is presented as a drone in service with the Turkish armed forces. It is one of the Turkish tactical drones of the 2000s, like the Bayraktar Mini, before TAI''s large endurance drones Anka and Aksungur.',
    (SELECT id FROM countries WHERE code = 'TUR'),
    NULL,
    '2007-03-06',
    NULL,
    170,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'TAI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'TAI Gözcü'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'TAI Gözcü'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'TAI Gözcü'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.45,
  wingspan          = 3.75,
  height            = 0.66,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 85,
  service_ceiling   = 3700,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur Wankel (38 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur rotatif',
  engine_type_en    = 'Rotary engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Gözcü-002** : prototype présenté à l''IDEF en mai 2007\n- **Gözcü de série** : exemplaires en service dans les forces armées turques pour le renseignement et la reconnaissance',
  variants_en       = E'- **Gözcü-002**: prototype shown at IDEF in May 2007\n- **Production Gözcü**: examples in Turkish armed forces service for intelligence and reconnaissance',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/TAI_G%C3%B6zc%C3%BC',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'KIZILSUNGUR',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'TAI Gözcü';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'TAI Gözcü';
