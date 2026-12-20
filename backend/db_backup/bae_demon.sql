-- BAE Systems Demon
--
-- Photo : BAE-DEMON-UAV-FAR14-3764.JPG
--   licence CC BY-SA 4.0 — MilborneOne
--   https://commons.wikimedia.org/wiki/File:BAE-DEMON-UAV-FAR14-3764.JPG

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
    'BAE Systems Demon',
    'BAE Systems Demon',
    'BAE Systems Demon',
    'BAE Systems Demon',
    'Drone démonstrateur britannique qui a volé sans gouverne mobile grâce au soufflage d''air',
    'British demonstrator drone that flew without moving control surfaces by blowing air',
    '/assets/airplanes/bae-demon.jpg',
    E'## Genèse\nAu début des années 2000, **BAE Systems** lance un programme de recherche de cinq ans, **FLAVIIR** (*flapless air vehicle integrated industrial research*), doté de 6,5 millions de livres financées par l''industriel et par le conseil britannique de recherche en ingénierie. Son but : piloter un avion en jouant sur la circulation de l''air plutôt qu''avec des gouvernes, en réunissant les technologies en un système complet et non en éléments isolés. L''université de **Cranfield** et neuf autres universités britanniques y participent. Un brevet américain est déposé en août 2007, puis accordé en juillet 2011.\n\n## Conception\nPour la démonstration, l''équipe choisit un drone existant, le **BAE Systems Eclipse**. Le **Demon** est une aile volante de 2,5 m d''envergure pour 90 kg, qui peut atteindre 150 nœuds. Il garde un système de gouvernes classique, que l''on peut couper en vol pour basculer vers le système expérimental : les gaz d''échappement, déviés par une tuyère à poussée vectorielle, et de l''air prélevé sur le moteur, soufflés sur les surfaces par effet Coandă, remplacent volets, ailerons et gouverne de profondeur. L''appareil sert aussi à essayer une structure entièrement collée, qui aurait coûté environ moitié moins cher à fabriquer.\n\n## Essais\nAprès des essais en soufflerie et au sol, le Demon vole sur deux ans. Le 17 septembre 2010, depuis l''aéroport de Barrow/Walney Island, il accomplit au large de la Cumbria son premier vol dont une partie se déroule avec toutes les gouvernes conventionnelles désactivées. Le directeur du programme, Richard Williams, déclare avoir assisté à « un moment important de l''histoire de l''aviation ».\n\n## Place dans l''histoire\nFin 2010, BAE Systems précise que le Demon n''aura pas de successeur direct : sa technologie doit irriguer d''autres appareils. La presse spécialisée évoque des ailes d''avions de ligne plus petites, un bruit et une consommation réduits, voire une meilleure furtivité pour de futurs avions de combat. Ce ne sont que des perspectives : le Demon reste un exemplaire unique.',
    E'## Genesis\nIn the early 2000s **BAE Systems** launched a five-year research programme, **FLAVIIR** (flapless air vehicle integrated industrial research), with a budget of £6.5 million funded by the company and by the UK''s Engineering and Physical Sciences Research Council. Its aim was to fly an aircraft by manipulating airflow rather than with control surfaces, bringing the technologies together into a working system instead of isolated elements. **Cranfield** University and nine other British universities took part. A US patent was filed in August 2007 and granted in July 2011.\n\n## Design\nFor the demonstration the team chose an existing drone, the **BAE Systems Eclipse**. The **Demon** is a flying wing with a 2.5 m span, weighing 90 kg and capable of 150 knots. It keeps a conventional control-surface system that can be switched off in flight to move to the experimental one: exhaust gas, redirected by a thrust-vectoring nozzle, and bleed air blown over the surfaces through the Coandă effect replace flaps, ailerons and elevators. The aircraft also trialled a fully bonded structure, which would have cost about half as much to manufacture.\n\n## Testing\nAfter wind-tunnel and ground tests, the Demon flew over a two-year programme. On 17 September 2010, from Barrow/Walney Island airport, it made its first flight, part of it flown with all conventional control surfaces deactivated, off the coast of Cumbria. Programme director Richard Williams said he had witnessed "a significant moment in aviation history".\n\n## Place in history\nIn late 2010 BAE Systems stated that the Demon would have no direct successor: its technology was to filter through to other platforms. The trade press speculated about smaller airliner wings, lower noise and fuel burn, and even better stealth for future combat aircraft. These are only prospects: the Demon remains a one-off.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    NULL,
    '2010-09-17',
    NULL,
    278,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BAE'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Demon'), (SELECT id FROM tech WHERE name = 'Aile volante')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Demon'), (SELECT id FROM tech WHERE name = 'Commande de vol fluidique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Demon'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 2.5,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 90,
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
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Eclipse** : drone de base de BAE Systems, point de départ du Demon\n- **Demon** : démonstrateur FLAVIIR, dont les gouvernes conventionnelles peuvent être coupées en vol',
  variants_en       = E'- **Eclipse**: BAE Systems'' baseline UAV, the starting point of the Demon\n- **Demon**: FLAVIIR demonstrator whose conventional control surfaces can be switched off in flight',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/BAE_Systems_Demon',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'MilborneOne',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'BAE Systems Demon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'BAE Systems Demon';
