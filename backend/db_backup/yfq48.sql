-- Northrop Grumman YFQ-48A Talon Blue
--
-- Photo : YFQ-48.png
--   licence Public domain — Northrop Grumman
--   https://commons.wikimedia.org/wiki/File:YFQ-48.png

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
    'Northrop Grumman YFQ-48 Talon Blue',
    'Northrop Grumman YFQ-48 Talon Blue',
    'Northrop Grumman YFQ-48A Talon Blue',
    'Northrop Grumman YFQ-48A Talon Blue',
    'Le drone d''accompagnement de Northrop, avec moitié moins de pièces que sa première offre',
    'Northrop''s loyal wingman, with half the parts of its first bid',
    '/assets/airplanes/yfq48-talon-blue.jpg',
    E'## Genèse\nLe **YFQ-48 Talon Blue** naît d''un échec : la proposition de **Northrop Grumman** pour l''incrément I du programme *Collaborative Combat Aircraft* (CCA) de l''US Air Force était plus grande et plus chère que les deux dessins retenus pour le développement, le **General Atomics YFQ-42** et l''**Anduril YFQ-44**. Tirant la leçon de ces retours, Northrop et sa filiale **Scaled Composites** lancent sous le nom de code « Project Lotus » un drone plus petit, plus simple et moins coûteux, avec 50 % de pièces en moins et 454 kg de moins. « Lotus » devient « Talon » ; l''US Air Force attribue la désignation YFQ-48 en décembre 2025.\n\n## Conception\nLe YFQ-48 est un drone au fuselage long et élancé, aux ailes en flèche en forme de lambda et à l''empennage en V, avec une prise d''air posée sur le dessus du fuselage. Il est propulsé par une variante du PW500. Son train principal, très écarté, se rétracte dans les ailes.\n\n## Essais\nLe YFQ-48A effectue son premier vol d''essai le 3 octobre 2026. Il concourt pour l''incrément II du programme CCA ; au 8 décembre 2026, il reste en développement.\n\n## Place dans l''histoire\nLe YFQ-48 est conçu comme un ailier fidèle (*loyal wingman*) destiné à épauler des chasseurs pilotés tels que le **F-15EX Eagle II**, le **F-22 Raptor**, le **F-35 Lightning II** et le futur chasseur de supériorité aérienne de nouvelle génération (NGAD), pour des missions air-air menées en équipe avion piloté – drone. Il n''est pas encore entré en service.',
    E'## Genesis\nThe **YFQ-48 Talon Blue** was born of a setback: **Northrop Grumman**''s proposal for Increment I of the US Air Force''s *Collaborative Combat Aircraft* (CCA) programme was larger and more expensive than the two designs selected for development, the **General Atomics YFQ-42** and the **Anduril YFQ-44**. Learning from this feedback, Northrop and its subsidiary **Scaled Composites** began, under the codename "Project Lotus", a smaller, simpler and cheaper unmanned aircraft with 50% fewer parts and 454 kg less weight. "Lotus" was renamed "Talon"; the US Air Force assigned the designation YFQ-48 in December 2025.\n\n## Design\nThe YFQ-48 is an unmanned aircraft with a long, slender fuselage, lambda-shaped swept wings and V-tails, with an air inlet mounted on top of the fuselage. It is powered by a PW500 variant. Its widely spaced main landing gear retracts into the wings.\n\n## Testing\nThe YFQ-48A made its first test flight on 3 October 2026. It is competing for Increment II of the CCA programme; as of 8 December 2026 it remains in development.\n\n## Place in history\nThe YFQ-48 is designed as a loyal wingman to support crewed fighters such as the **F-15EX Eagle II**, the **F-22 Raptor**, the **F-35 Lightning II** and the planned Next Generation Air Dominance fighter, for air-to-air missions flown through manned-unmanned teaming. It has not yet entered service.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2026-10-03',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NOR'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En développement',
    'In development'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman YFQ-48 Talon Blue'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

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
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Canada PW500 (variante)',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **YFQ-48A** : prototype d''essais de l''US Air Force, premier vol le 3 octobre 2026\n- **Project Lotus / Project Talon** : noms de code du programme mené avec Scaled Composites\n- **Concurrents de l''incrément II** : le programme CCA oppose le drone de Northrop à d''autres projets d''ailiers fidèles',
  variants_en       = E'- **YFQ-48A**: US Air Force test prototype, first flown on 3 October 2026\n- **Project Lotus / Project Talon**: codenames of the programme run with Scaled Composites\n- **Increment II competitors**: the CCA programme pits Northrop''s unmanned aircraft against other loyal wingman projects',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Northrop_Grumman_YFQ-48',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Northrop_Grumman_YFQ-48_Talon_Blue',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Northrop Grumman',
  image_licence     = 'Public domain'
WHERE name = 'Northrop Grumman YFQ-48 Talon Blue';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Northrop Grumman YFQ-48 Talon Blue';
