-- Leduc 0.21
--
-- Photo : Leduc020.jpg
--   licence CC BY 2.5 — Alainh31
--   https://commons.wikimedia.org/wiki/File:Leduc020.jpg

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
    'Leduc 021',
    'Leduc 021',
    'Leduc 0.21',
    'Leduc 0.21',
    'Un avion à statoréacteur qu''il fallait hisser en altitude, et qui a volé 284 fois pour apprivoiser sa poussée',
    'A ramjet aircraft that had to be carried aloft, and flew 284 times to tame its thrust',
    '/assets/airplanes/leduc-021.jpg',
    E'## Genèse\nLe **Leduc 0.21** est un avion de recherche construit en France en 1953 pour mettre au point l''emploi pratique du statoréacteur. Proposé d''abord sous le nom de 0.20, il reprend la formule du **Leduc 0.10** en l''agrandissant d''environ 30 %. Un statoréacteur ne produisant aucune poussée à l''arrêt, l''appareil ne pouvait pas décoller seul : il était emporté en altitude, puis largué.\n\n## Conception\nMonoplace de 12,50 m de long pour 11,60 m d''envergure, le 0.21 est propulsé par un statoréacteur Leduc de 64 kN de poussée. Par rapport au 0.10, sa voilure reçoit des réservoirs en bout d''aile. Conçu pour le seul vol subsonique, il pèse 3 800 kg à vide et 6 000 kg au maximum ; son endurance se compte en minutes, 15 selon les caractéristiques publiées.\n\n## Essais\nDeux exemplaires sont construits ; le premier vol a lieu le 7 août 1953. De 1953 à 1956, ils mènent un programme d''essais très détaillé, soit 284 vols libres au total, pour mettre au point des commandes de poussée automatiques et exploitables en service. Le 0.21 atteint Mach 0,95 ; les caractéristiques publiées donnent Mach 0,87, et les sources divergent donc sur ce point.\n\n## Place dans l''histoire\nLe 0.21 n''était pas le prototype d''un avion de série : sa mission était d''apprendre à régler un statoréacteur, et ses 284 vols y ont servi. Il se place entre le **Leduc 0.10** et le **Leduc 0.22**, ce dernier associant statoréacteur et turboréacteur pour décoller par ses propres moyens.',
    E'## Genesis\nThe **Leduc 0.21** was a research aircraft built in France in 1953 to refine the practicalities of ramjet propulsion. First proposed as the 0.20, it takes the formula of the **Leduc 0.10** and scales it up by about 30%. A ramjet produces no thrust at rest, so the aircraft could not take off on its own: it was carried aloft and released.\n\n## Design\nA single-seater 12.50 m long with a wingspan of 11.60 m, the 0.21 is powered by a Leduc ramjet of 64 kN thrust. Compared with the 0.10, its wings gain tip tanks. Designed for subsonic speeds only, it weighs 3,800 kg empty and 6,000 kg at maximum; its endurance is measured in minutes, 15 according to the published data.\n\n## Testing\nTwo examples were built; the first flew on 7 August 1953. From 1953 to 1956 they carried out a very detailed test programme, 284 free flights in all, to develop automatic throttle controls that could be used in service. The 0.21 reached Mach 0.95; the published specifications give Mach 0.87, so the sources differ on this point.\n\n## Place in history\nThe 0.21 was not the prototype of a production aircraft: its job was to learn how to control a ramjet, and its 284 flights did that. It sits between the **Leduc 0.10** and the **Leduc 0.22**, the latter combining a ramjet with a turbojet so as to take off under its own power.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    NULL,
    '1953-08-07',
    NULL,
    1009,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LED'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Leduc 021'), (SELECT id FROM tech WHERE name = 'Statoréacteur'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Leduc 021'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.5,
  wingspan          = 11.6,
  height            = 2.75,
  wing_area         = 22,
  empty_weight      = 3800,
  mtow              = 6000,
  service_ceiling   = 20000,
  climb_rate        = 200,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Statoréacteur Leduc (64 kN)',
  engine_count      = 1,
  engine_type       = 'Statoréacteur',
  engine_type_en    = 'Ramjet',
  thrust_dry        = 64,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Leduc 0.20** : désignation initiale du projet\n- **Leduc 0.21** : deux exemplaires, 284 vols libres de 1953 à 1956\n- **Leduc 0.10** : appareil plus petit dont il dérive\n- **Leduc 0.22** : successeur associant statoréacteur et turboréacteur',
  variants_en       = E'- **Leduc 0.20**: initial project designation\n- **Leduc 0.21**: two examples, 284 free flights from 1953 to 1956\n- **Leduc 0.10**: the smaller aircraft it derives from\n- **Leduc 0.22**: successor combining a ramjet and a turbojet',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Leduc_0.21',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alainh31',
  image_licence     = 'CC BY 2.5'
WHERE name = 'Leduc 021';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Leduc 021';
