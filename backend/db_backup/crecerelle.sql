-- Sagem Crécerelle
--
-- Photo : Sagem Crécerelle - Musée Safran.jpg
--   licence CC BY-SA 4.0 — Duch
--   https://commons.wikimedia.org/wiki/File:Sagem_Cr%C3%A9cerelle_-_Mus%C3%A9e_Safran.jpg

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
    'Sagem Crécerelle',
    'Sagem Crécerelle',
    'Sagem Crécerelle',
    'Sagem Crécerelle',
    'Le drone tactique français venu d''une cible volante, engagé au Kosovo avant le Sperwer',
    'The French tactical drone derived from a target drone, flown over Kosovo before the Sperwer',
    '/assets/airplanes/sagem-crecerelle.jpg',
    E'## Genèse\nLe **Crécerelle** est un drone de reconnaissance français développé dans les années 1990 par **Sagem**, à partir de la cible volante **Meggitt Banshee**. Il entre en service dans l''armée française entre 1994 et 2004, avant d''être remplacé par le système de drone tactique intérimaire, le **Sagem Sperwer**.\n\n## Conception\nIl garde la formule du Banshee : hélice propulsive, aile delta tronquée et dérive unique, mais son fuselage est plus cylindrique. Un moteur rotatif **WAE 342** de 19 kW l''entraîne. Sans train d''atterrissage, il est récupéré sous parachute, avec des coussins gonflables pour amortir le choc. Un ordinateur le pilote seul à l''aide d''un gyroscope, d''un magnétomètre, d''un récepteur GPS et d''un capteur de pression. Sa charge comprend une caméra panoramique, une caméra et un analyseur infrarouge haute définition, avec un émetteur de données de 50 km de portée. Une section réunit une station au sol, une rampe de lancement mobile, un tracteur et six drones.\n\n## Carrière opérationnelle\nSes missions principales sont l''observation des colonnes de réfugiés, ainsi que la détection et la surveillance des positions ennemies. Les forces françaises l''engagent pendant la campagne du Kosovo, en 1999, dans le cadre de la guerre de Yougoslavie. Deux sections de six drones équipent l''armée française.\n\n## Place dans l''histoire\nLe Crécerelle a ouvert la voie au Sperwer dans l''armée française. Meggitt commercialise une machine très proche sous le nom de **Spectre**.',
    E'## Genesis\nThe **Crécerelle** ("Kestrel") is a French reconnaissance drone developed in the 1990s by **Sagem**, from the **Meggitt Banshee** target drone. It served in the French Army between 1994 and 2004, before being replaced by the interim tactical drone system, the **Sagem Sperwer**.\n\n## Design\nIt keeps the Banshee''s layout: a pusher propeller, a clipped delta wing and a single fin, though its fuselage is more cylindrical. A 19 kW **WAE 342** rotary engine drives it. With no landing gear, it is recovered by parachute, with airbags to cushion the impact. A computer flies it unaided, using a gyroscope, a magnetometer, a GPS receiver and a pressure sensor. Its payload comprises a panoramic camera, a high-definition infrared camera and analyser, and a data transmitter with a 50 km range. A section brings together a ground station, a mobile launch ramp, a tractor and six drones.\n\n## Operational career\nIts main tasks were watching columns of refugees and detecting and monitoring enemy positions. French forces flew it during the Kosovo campaign in 1999, as part of the Yugoslav war. Two sections of six drones equipped the French Army.\n\n## Place in history\nThe Crécerelle paved the way for the Sperwer in the French Army. Meggitt sells a very similar machine under the name **Spectre**.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    NULL,
    NULL,
    '1994-01-01',
    240,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SAF'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'), (SELECT id FROM wars WHERE name = 'Guerre de Yougoslavie'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.4,
  wingspan          = 3.3,
  height            = 0.7,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 120,
  service_ceiling   = 3100,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'WAE 342 (19 kW, 25 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur rotatif',
  engine_type_en    = 'Rotary engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1994,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Crécerelle** : version de l''armée française, deux sections de six drones\n- **Meggitt Spectre** : machine très proche commercialisée par Meggitt\n- **Meggitt Banshee** : cible volante dont il est dérivé',
  variants_en       = E'- **Crécerelle**: French Army version, two sections of six drones\n- **Meggitt Spectre**: very similar machine sold by Meggitt\n- **Meggitt Banshee**: the target drone from which it derives',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Sagem_Cr%C3%A9cerelle',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/SAGEM_Crecerelle',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Duch',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Sagem Crécerelle';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Sagem Crécerelle';
