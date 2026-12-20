-- ZALA 421-08
--
-- Photo : ZALA 421-08 ISSE-2012.jpg
--   licence CC BY-SA 4.0 — Vitaly V. Kuzmin
--   https://commons.wikimedia.org/wiki/File:ZALA_421-08_ISSE-2012.jpg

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
    'ZALA 421-08',
    'ZALA 421-08',
    'ZALA 421-08',
    'ZALA 421-08',
    'Le micro-drone russe lancé à la main et posé sous parachute, qui tient dans un sac à dos',
    'The Russian micro drone launched by hand and landed by parachute, light enough for a backpack',
    '/assets/airplanes/zala-421-08.jpg',
    E'## Genèse\nLe **ZALA 421-08** est un micro-drone mis au point et produit par **ZALA Aero**, à Ijevsk, en Russie. C''est une plate-forme petite et portable, pensée pour la reconnaissance de première ligne et la surveillance au-dessus du sol comme de la mer. Un ensemble complet pèse environ 9 kg et comprend deux drones, une petite station de contrôle au sol, deux jeux d''alimentation de rechange et un sac à dos de transport.\n\n## Conception\nLe drone mesure 0,41 m de long pour 0,8 m d''envergure et 1,7 kg. Il se lance à la main, de façon autonome, et se pose sous parachute. Un moteur électrique lui donne jusqu''à 90 minutes de vol, à une vitesse de 65 à 150 km/h, jusqu''à 3 600 m d''altitude, avec une liaison radio de 15 km. Il se guide par GLONASS et GPS et porte une caméra vidéo couleur de 550 lignes, une caméra infrarouge et un appareil photo de 10 mégapixels.\n\n## Carrière opérationnelle\nUn système se prépare en trois minutes et s''emploie en mode autonome ou semi-autonome. Les engagements précis de ce petit système ne sont pas détaillés ici.\n\n## Place dans l''histoire\nLe 421-08 fait partie de la famille de micro-drones de ZALA Aero, qui s''étend ensuite aux munitions rôdeuses comme le **ZALA Kub-BLA**. Une version améliorée, le **421-08M**, reçoit une liaison radio de plus longue portée.',
    E'## Genesis\nThe **ZALA 421-08** is a micro air vehicle developed and built by **ZALA Aero** of Izhevsk, Russia. It is a small, portable platform designed for front-line reconnaissance and for surveillance over land and sea. A complete set weighs about 9 kg and includes two aircraft, a small ground control station, two spare power-supply kits and a backpack for transport.\n\n## Design\nThe drone is 0.41 m long with a 0.8 m wingspan and weighs 1.7 kg. It is launched by hand, autonomously, and lands by parachute. An electric motor gives up to 90 minutes of flight at 65 to 150 km/h, up to 3,600 m altitude, with a 15 km radio link. It is guided by GLONASS and GPS and carries a 550-line colour video camera, an infrared camera and a 10-megapixel still camera.\n\n## Operational career\nA system takes three minutes to prepare and is operated in autonomous or semi-autonomous mode. The precise engagements of this small system are not detailed here.\n\n## Place in history\nThe 421-08 belongs to ZALA Aero''s family of micro drones, which later extends to loitering munitions such as the **ZALA Kub-BLA**. An improved version, the **421-08M**, gets a longer-range radio link.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    NULL,
    NULL,
    150,
    15,
    (SELECT id FROM manufacturer WHERE code = 'ZALA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA 421-08'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA 421-08'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 0.41,
  wingspan          = 0.8,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = 3600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique',
  engine_count      = 1,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **ZALA 421-08** : version d''origine, deux drones, station et sac à dos de transport\n- **ZALA 421-08M** : version améliorée, liaison radio de plus longue portée',
  variants_en       = E'- **ZALA 421-08**: original version, two drones, station and transport backpack\n- **ZALA 421-08M**: improved version, longer-range radio link',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/ZALA_421-08',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Vitaly V. Kuzmin',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'ZALA 421-08';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'ZALA 421-08';
