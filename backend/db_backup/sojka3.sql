-- Sojka III
--
-- Photo : Sojka III-TV Czech air force 102 pic1.JPG
--   licence CC0 — AlfvanBeem
--   https://commons.wikimedia.org/wiki/File:Sojka_III-TV_Czech_air_force_102_pic1.JPG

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
    'Sojka III',
    'Sojka III',
    'Sojka III',
    'Sojka III',
    'Le drone tchèque lancé par fusée, retiré de l''armée en décembre 2011',
    'The Czech rocket-launched drone, withdrawn from the army in December 2011',
    '/assets/airplanes/sojka-iii.jpg',
    E'## Genèse\nLe **Sojka** (« geai ») est un drone tchèque employé par l''armée tchèque jusqu''à son retrait du service, en décembre 2011. La version décrite ici est le **Sojka III**. Sa mission est la reconnaissance aérienne et radio, l''observation des tirs d''artillerie et la guerre électronique, ou le lancement de cibles infrarouges pour l''entraînement de la défense aérienne.\n\n## Conception\nLe Sojka III mesure 3,78 m de long pour 4,12 m d''envergure et pèse au plus 145 kg au décollage, pour une charge de 20 à 30 kg. Sa vitesse maximale est de 180 km/h, sa vitesse de croisière de 130 km/h et sa portée de 100 km. Une rampe le lance avec un dispositif à fusée qui lui donne sa vitesse de décollage ; le vent ne doit pas dépasser 12 m/s de face ou 3 m/s de travers. Il se pose sous parachute ou sous la conduite de l''opérateur.\n\n## Carrière opérationnelle\nUne unité compte en général trois ou quatre drones, un camion de transport, un camion de lancement, un véhicule de contrôle et de suivi, et un véhicule tout-terrain pour rapporter l''appareil posé. L''opérateur choisit entre un mode semi-automatique, où il modifie l''altitude et la direction, et un mode automatique, où il fixe jusqu''à huit points de virage ; il peut reprendre la main ou ordonner le retour au point de départ à tout moment.\n\n## Place dans l''histoire\nLe Sojka III a servi l''armée tchèque jusqu''à son retrait, en décembre 2011. Un exemplaire est conservé au musée de l''aviation de Kbely, près de Prague.',
    E'## Genesis\nThe **Sojka** ("jaybird") is a Czech drone operated by the Czech Army until it was withdrawn from service in December 2011. The version described here is the **Sojka III**. Its role is aerial and radio reconnaissance, artillery fire observation and electronic warfare, or launching infrared targets for air defence training.\n\n## Design\nThe Sojka III is 3.78 m long with a 4.12 m wingspan and weighs at most 145 kg at take-off, with a payload of 20 to 30 kg. Its top speed is 180 km/h, its cruising speed 130 km/h and its range 100 km. A ramp launches it with a rocket-assisted device that gives it take-off speed; the wind must not exceed 12 m/s head-on or 3 m/s crosswind. It lands by parachute or under the operator''s control.\n\n## Operational career\nA unit usually has three or four drones, a transport truck, a launch truck, a control and monitoring vehicle, and an off-road vehicle to bring back the landed aircraft. The operator chooses between a semi-automatic mode, in which he changes altitude and heading, and an automatic mode, in which he sets up to eight turning points; he can take over or order a return to the starting point at any time.\n\n## Place in history\nThe Sojka III served the Czech Army until its withdrawal in December 2011. One example is preserved at the Kbely aviation museum near Prague.',
    (SELECT id FROM countries WHERE code = 'CSK'),
    NULL,
    NULL,
    NULL,
    180,
    100,
    (SELECT id FROM manufacturer WHERE code = 'VTUL'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Sojka III'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Sojka III'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.78,
  wingspan          = 4.12,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 145,
  service_ceiling   = NULL,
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
  operators_count   = 1,
  variants          = E'- **Sojka III** : version décrite ici, lancée par fusée d''appoint et récupérée sous parachute\n- **Sojka III/TV** : exemplaire du musée de Kbely, désigné ainsi sur son cartel',
  variants_en       = E'- **Sojka III**: the version described here, rocket-assisted launch and parachute recovery\n- **Sojka III/TV**: the example in the Kbely museum, so designated on its label',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sojka_III',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'AlfvanBeem',
  image_licence     = 'CC0'
WHERE name = 'Sojka III';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Sojka III';
