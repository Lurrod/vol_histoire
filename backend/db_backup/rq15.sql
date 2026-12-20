-- DRS RQ-15 Neptune
--
-- Photo : RQ-15 Neptune.jpg
--   licence Public domain — 2nd Class Daniel J. McLain
--   https://commons.wikimedia.org/wiki/File:RQ-15_Neptune.jpg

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
    'DRS RQ-15 Neptune',
    'DRS RQ-15 Neptune',
    'DRS RQ-15 Neptune',
    'DRS RQ-15 Neptune',
    'Un drone de reconnaissance à coque d''hydravion, pensé pour décoller et se poser sur l''eau',
    'A reconnaissance drone with a flying-boat hull, designed to operate from and land on water',
    '/assets/airplanes/drs-rq15-neptune.jpg',
    E'## Genèse\nLe RQ-15 Neptune est un drone de reconnaissance mis au point aux États-Unis au début des années 2000 par **DRS Technologies**. Il est optimisé pour les opérations au-dessus de l''eau et vole pour la première fois en janvier 2002. Son principal utilisateur est l''**US Navy**.\n\n## Conception\nSa coque ressemble à celle d''un hydravion et lui permet de se poser sur l''eau. Le moteur à pistons à deux temps de 15 ch (11 kW) entraîne une hélice propulsive montée haut, pour rester au sec au décollage et à l''amerrissage. Il est logé entre deux dérives, disposition qui réduit la signature infrarouge vue de côté et de l''arrière. Le drone peut aussi être lancé par une catapulte pneumatique et se poser sur un patin. Il mesure 1,83 m de long pour 2,13 m d''envergure, pèse 36 kg et emporte 9 kg de charge utile.\n\n## Essais\nLe Neptune est présenté au Naval UAV Air Demo de 2005. En 2007, un exemplaire lancé depuis l''**USS Nashville** (LPD-13) tombe à l''eau moins de deux secondes après avoir quitté le pont : l''essai est un échec.\n\n## Place dans l''histoire\nPeu d''éléments sont documentés sur sa carrière. Le Neptune reste connu pour son parti pris maritime : un petit drone de 36 kg qui vole jusqu''à 160 km/h pendant quatre heures, avec 2 400 m de plafond, et qui se lance et se récupère aussi bien depuis un bâtiment que sur l''eau.',
    E'## Genesis\nThe RQ-15 Neptune is a reconnaissance drone developed in the United States in the early 2000s by **DRS Technologies**. It is optimised for operations over water and first flew in January 2002. Its main user is the **US Navy**.\n\n## Design\nIts hull resembles that of a flying boat and allows it to land on water. The 15 hp (11 kW) two-stroke piston engine drives a pusher propeller mounted high to stay dry on take-off and alighting. It sits between twin fins, an arrangement that reduces the infrared signature seen from the side and rear. The drone can also be launched from a pneumatic catapult and land on a skid. It is 1.83 m long with a 2.13 m span, weighs 36 kg and carries a 9 kg payload.\n\n## Testing\nThe Neptune was shown at the 2005 Naval UAV Air Demo. In 2007 one launched from the **USS Nashville** (LPD-13) fell into the water less than two seconds after leaving the deck: the test was a failure.\n\n## Place in history\nLittle of its career is documented. The Neptune is remembered for its maritime approach: a small 36 kg drone that flies at up to 160 km/h for four hours, with a 2,400 m ceiling, and is launched and recovered from a ship or on the water.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2002-01-01',
    NULL,
    160,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'DRS'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'DRS RQ-15 Neptune'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.83,
  wingspan          = 2.13,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 36,
  service_ceiling   = 2400,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur à pistons à deux temps (15 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **RQ-15 Neptune** : drone de reconnaissance maritime, seule version décrite\n- Lancement par catapulte pneumatique ou depuis l''eau ; récupération sur patin ou par amerrissage',
  variants_en       = E'- **RQ-15 Neptune**: maritime reconnaissance drone, only version described\n- Launched by pneumatic catapult or from the water; recovered on a skid or by alighting',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/DRS_RQ-15_Neptune',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Photographer''s Mate 2nd Class Daniel J. McLain, U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'DRS RQ-15 Neptune';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'DRS RQ-15 Neptune';
