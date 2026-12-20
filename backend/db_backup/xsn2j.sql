-- North American XSN2J-1
--
-- Photo : North American XSN2J-1 in flight 1947.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:North_American_XSN2J-1_in_flight_1947.jpg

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
    'North American XSN2J',
    'North American XSN2J',
    'North American XSN2J-1',
    'North American XSN2J-1',
    'Le successeur raté du SNJ Texan, prototype d''entraîneur avancé à moteur Cyclone de la Navy',
    'The failed successor to the SNJ Texan, a Navy advanced trainer prototype with a Cyclone engine',
    '/assets/airplanes/north-american-xsn2j.jpg',
    E'## Genèse\nLe **North American XSN2J-1**, désigné NA-142 par la firme, est développé pour la **Navy** américaine afin de remplacer le SNJ Texan comme entraîneur avancé de type éclaireur (*scout-trainer*). Il est conçu en concurrence avec le **Fairchild XNQ**.\n\n## Conception\nC''est un biplace en tandem, instructeur et élève, propulsé par un moteur en étoile **Wright R-1820-78 Cyclone** de 1 100 ch entraînant une hélice tripale Hamilton Standard à vitesse constante. L''appareil mesure 9,8 m de long pour 12,5 m d''envergure.\n\n## Essais\nL''XSN2J-1 vole pour la première fois le 15 février 1947, et deux appareils sont évalués par la Navy. Aucun des deux n''est jugé satisfaisant lors des évaluations.\n\n## Place dans l''histoire\nLes restrictions du budget de la Navy empêchent par ailleurs de le commander, et le programme est annulé en 1948. Le **T-28 Trojan**, un appareil voisin, est commandé plus tard pour répondre au besoin d''un nouvel entraîneur.',
    E'## Genesis\nThe **North American XSN2J-1**, known by the company designation NA-142, was developed for the US **Navy** as a replacement for the SNJ Texan as an advanced scout-trainer. It was designed in competition with the **Fairchild XNQ**.\n\n## Design\nIt is a tandem two-seater for instructor and student, powered by a 1,100 hp **Wright R-1820-78 Cyclone** radial engine driving a three-bladed Hamilton Standard constant-speed propeller. The aircraft is 9.8 m long with a 12.5 m wingspan.\n\n## Testing\nThe XSN2J-1 first flew on 15 February 1947, and two aircraft were evaluated by the Navy. Neither was considered satisfactory in the evaluations.\n\n## Place in history\nRestrictions on the Navy''s budget also meant it could not be ordered at the time, and the programme was cancelled in 1948. The similar **T-28 Trojan** was later ordered to fill the Navy''s requirement for a new trainer.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1947-02-15',
    NULL,
    430,
    2600,
    (SELECT id FROM manufacturer WHERE code = 'NAA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'North American XSN2J'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'North American XSN2J'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.8,
  wingspan          = 12.5,
  height            = NULL,
  wing_area         = 21.9,
  empty_weight      = 2495,
  mtow              = 3402,
  service_ceiling   = 9100,
  climb_rate        = 10.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Wright R-1820-78 Cyclone (1 100 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XSN2J-1 (NA-142)** : deux prototypes évalués par la Navy en 1947-1948\n- **T-28 Trojan** : appareil voisin retenu ensuite pour le besoin de la Navy',
  variants_en       = E'- **XSN2J-1 (NA-142)**: two prototypes evaluated by the Navy in 1947-1948\n- **T-28 Trojan**: similar aircraft later chosen for the Navy''s requirement',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/North_American_XSN2J',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'North American XSN2J';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'North American XSN2J';
