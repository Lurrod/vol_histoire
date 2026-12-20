-- Northrop Grumman XRQ-73 SHEPARD
--
-- Photo : DARPA’s XRQ-73 SHEPARD hybrid-electric experimental aircraft takes off at Edwards Air Force Base, California.png
--   licence Public domain — Northrop Grumman
--   https://commons.wikimedia.org/wiki/File:DARPA%E2%80%99s_XRQ-73_SHEPARD_hybrid-electric_experimental_aircraft_takes_off_at_Edwards_Air_Force_Base,_California.png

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
    'Northrop Grumman XRQ-73 SHEPARD',
    'Northrop Grumman XRQ-73 SHEPARD',
    'Northrop Grumman XRQ-73 SHEPARD',
    'Northrop Grumman XRQ-73 SHEPARD',
    'Un drone en aile volante à propulsion hybride-électrique, évolution du XRQ-72A Great Horned Owl',
    'A hybrid-electric flying-wing drone, an evolution of the XRQ-72A Great Horned Owl',
    '/assets/airplanes/xrq73-shepard.jpg',
    E'## Genèse\nLe **XRQ-73 SHEPARD**, pour *Series Hybrid Electric Propulsion AiRcraft Demonstration*, est un drone expérimental à propulsion hybride-électrique en série, développé par **Northrop Grumman** pour la DARPA. Il est présenté comme une évolution du **XRQ-72A Great Horned Owl**. Northrop Grumman Aeronautics Systems en est le maître d''œuvre ; Scaled Composites, Cornerstone Research Group, Brayton Energy, PC Krause and Associates et EaglePicher Technologies sont ses fournisseurs.\n\n## Conception\nL''appareil est une aile volante sans empennage, de la classe des drones dits de groupe 3, pour une masse d''environ 570 kg.\n\n## Essais\nLe premier vol a lieu en avril 2026 à Edwards Air Force Base (Californie). La DARPA n''a pas publié la date précise ; selon les informations rapportées, ce serait le 14 avril.\n\n## Place dans l''histoire\nDémonstrateur sans mission opérationnelle, le XRQ-73 poursuit l''étude de la propulsion hybride-électrique sur drone engagée avec le XRQ-72A. Au 8 décembre 2026, aucune autre donnée de performance n''a été rendue publique.',
    E'## Genesis\nThe **XRQ-73 SHEPARD**, for *Series Hybrid Electric Propulsion AiRcraft Demonstration*, is an experimental unmanned aircraft with series hybrid-electric propulsion, developed by **Northrop Grumman** for DARPA. It is presented as an evolution of the **XRQ-72A Great Horned Owl**. Northrop Grumman Aeronautics Systems is the prime contractor; Scaled Composites, Cornerstone Research Group, Brayton Energy, PC Krause and Associates and EaglePicher Technologies are suppliers.\n\n## Design\nThe aircraft is a tailless flying wing in the class known as Group 3 unmanned aircraft, weighing about 570 kg.\n\n## Testing\nThe first flight took place in April 2026 at Edwards Air Force Base, California. DARPA did not release the precise date; reports say it was 14 April.\n\n## Place in history\nA demonstrator with no operational mission, the XRQ-73 continues the study of hybrid-electric propulsion on unmanned aircraft begun with the XRQ-72A. As of 8 December 2026, no further performance data has been made public.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2026-04-01',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NOR'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'En développement',
    'In development'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman XRQ-73 SHEPARD'), (SELECT id FROM tech WHERE name = 'Aile volante'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman XRQ-73 SHEPARD'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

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
  mtow              = 570,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Propulsion hybride-électrique en série',
  engine_count      = NULL,
  engine_type       = 'Propulsion hybride-électrique',
  engine_type_en    = 'Hybrid-electric propulsion',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **XRQ-73 SHEPARD** : démonstrateur hybride-électrique en série, aile volante de groupe 3\n- **XRQ-72A Great Horned Owl** : appareil dont le XRQ-73 est l''évolution\n- **Partenaires** : Scaled Composites, Cornerstone Research Group, Brayton Energy, PC Krause and Associates, EaglePicher Technologies',
  variants_en       = E'- **XRQ-73 SHEPARD**: series hybrid-electric demonstrator, Group 3 flying wing\n- **XRQ-72A Great Horned Owl**: the aircraft of which the XRQ-73 is an evolution\n- **Partners**: Scaled Composites, Cornerstone Research Group, Brayton Energy, PC Krause and Associates, EaglePicher Technologies',

  -- Strate 4 : qualitatif
  nickname          = 'SHEPARD',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Northrop_Grumman_XRQ-73_SHEPARD',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Northrop Grumman',
  image_licence     = 'Public domain'
WHERE name = 'Northrop Grumman XRQ-73 SHEPARD';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Northrop Grumman XRQ-73 SHEPARD';
