-- Yakovlev Pchela-1T
--
-- Photo : Yakolev Pchela-1K ‘521’ (37814022104).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Stilton, Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Yakolev_Pchela-1K_%E2%80%98521%E2%80%99_(37814022104).jpg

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
    'Yakovlev Pchela',
    'Yakovlev Pchela',
    'Yakovlev Pchela-1T',
    'Yakovlev Pchela-1T',
    'Drone de reconnaissance de Yakovlev lancé par fusées et récupéré sous parachute, l''abeille du champ de bataille',
    'Yakovlev reconnaissance drone launched by rockets and recovered by parachute, the battlefield bee',
    '/assets/airplanes/yakovlev-pchela.jpg',
    E'## Genèse\nLe **Pchela** (« abeille » en russe) est un drone de reconnaissance du bureau **Yakovlev**, dont le programme a volé dès 1986. Il est destiné à la surveillance du champ de bataille en temps réel : une caméra de télévision embarquée transmet l''image à un poste de commande, jusqu''à 60 km. Il peut aussi servir à la désignation d''objectifs et, avec un équipement optionnel, de cible d''entraînement aérienne.\n\n## Conception\nLe **Pchela-1T** est le cœur d''un système mobile et autonome, capable de lancer depuis des terrains non préparés : une station de commande et une rampe de lancement sur un véhicule blindé aérolargable BTR-D, dix drones équipés de fusées de lancement, un véhicule de maintenance dérivé de l''Ural-4320 et un véhicule de chargement dérivé du GAZ-66. Le drone décolle grâce à deux fusées d''appoint à poudre ; il revient se poser sous parachute, avec des jambes d''amortissement. Il vole entre 100 et 2 500 m à 120-180 km/h, pèse au plus 138 kg et tient environ deux heures en l''air. Le système en commande deux à la fois, et sa conception modulaire permet d''adapter la charge utile à la mission.\n\n## Carrière opérationnelle\nFabriqué depuis les années 1990, le Pchela est utilisé par la Russie et par la Corée du Nord, après avoir équipé l''Union soviétique. Une version **Pchela-1K**, qui a volé pour la première fois en 1990, est signalée en service dans l''armée russe. Aucun engagement précis n''est documenté.\n\n## Place dans l''histoire\nLe Pchela appartient à la famille des drones de reconnaissance tactique lancés par fusées et récupérés au parachute, qui n''ont besoin d''aucune piste : tout le système tient sur quelques véhicules et peut être déployé au plus près des troupes. Conçu à la fin de la période soviétique, il est resté en service dans la Russie d''aujourd''hui.',
    E'## Genesis\nThe **Pchela** (Russian for ''bee'') is a reconnaissance drone from the **Yakovlev** bureau, whose programme flew as early as 1986. It is meant for real-time battlefield surveillance: an on-board television camera sends the picture to a control station up to 60 km away. It can also be used for target designation and, with optional equipment, as an aerial training target.\n\n## Design\nThe **Pchela-1T** is the heart of a mobile, self-contained system able to launch from unprepared ground: a control station and launch ramp on an air-droppable BTR-D armoured vehicle, ten drones fitted with launch rockets, a maintenance vehicle derived from the Ural-4320 and a loading vehicle derived from the GAZ-66. The drone takes off with two solid-propellant booster rockets and comes back down under a parachute, with shock-absorbing legs. It flies between 100 and 2,500 m at 120-180 km/h, weighs at most 138 kg and stays up for about two hours. The system controls two at a time, and its modular design lets the payload be matched to the mission.\n\n## Operational career\nBuilt since the 1990s, the Pchela is used by Russia and North Korea, after serving the Soviet Union. A **Pchela-1K** version, which first flew in 1990, is reported in Russian Army service. No specific engagement is documented.\n\n## Place in history\nThe Pchela belongs to the family of tactical reconnaissance drones launched by rockets and recovered by parachute, which need no runway: the whole system fits on a few vehicles and can be deployed close to the troops. Designed at the end of the Soviet period, it has remained in service in present-day Russia.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    '1986-01-01',
    NULL,
    180,
    60,
    (SELECT id FROM manufacturer WHERE code = 'YAK'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Yakovlev Pchela'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Yakovlev Pchela'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Yakovlev Pchela'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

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
  mtow              = 138,
  service_ceiling   = 2500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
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
  operators_count   = 2,
  variants          = E'- **Pchela-1T** : version de reconnaissance par caméra de télévision, liaison jusqu''à 60 km\n- **Pchela-1K** : version signalée en service dans l''armée russe, premier vol en 1990\n- **Cible d''entraînement** : équipement optionnel de simulation de cible aérienne',
  variants_en       = E'- **Pchela-1T**: television-camera reconnaissance version, link range up to 60 km\n- **Pchela-1K**: version reported in Russian Army service, first flight in 1990\n- **Training target**: optional aerial target simulation equipment',

  -- Strate 4 : qualitatif
  nickname          = 'Pchela (l''abeille)',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Yakovlev_Ptchela-1T',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Yakovlev_Pchela',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Yakovlev Pchela';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Yakovlev Pchela';
