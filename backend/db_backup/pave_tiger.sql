-- Boeing CQM-121 Pave Tiger
--
-- Photo : Boeing YCGM-121B Seek Spinner at the National Museum of the United States Air Force (3).jpg
--   licence Public domain — Official United States Air Force Website
--   https://commons.wikimedia.org/wiki/File:Boeing_YCGM-121B_Seek_Spinner_at_the_National_Museum_of_the_United_States_Air_Force_(3).jpg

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
    'Boeing CQM-121 Pave Tiger',
    'Boeing CQM-121 Pave Tiger',
    'Boeing CQM-121 Pave Tiger',
    'Boeing CQM-121 Pave Tiger',
    'Un drone de la taille d''un planeur de loisir pour aveugler les défenses antiaériennes',
    'A drone the size of a hobby glider, built to blind enemy air defences',
    '/assets/airplanes/boeing-cqm121-pave-tiger.jpg',
    E'## Genèse\nLe programme **CQM-121** démarre en 1983, quand l''US Air Force confie à **Boeing** la mise au point d''un petit drone destiné à supprimer les défenses aériennes ennemies. L''idée est d''aveugler ou de détruire radars et batteries antiaériennes avant le passage des avions pilotés, sans exposer d''équipage. Le premier modèle, le **YCQM-121A**, reçoit le nom de code « **Pave Tiger** ».\n\n## Conception\nLe YCQM-121A est un appareil sans queue, propulsé par un moteur à pistons à deux temps **Cuyuna Eagle** de 28 ch. Il mesure 2,12 m de long pour 2,57 m d''envergure et pèse 127 kg sans son propulseur. Les drones devaient être rangés ailes repliées dans des conteneurs de 15 alvéoles dont les flancs s''ouvrent pour le lancement sur rail, aidé d''un propulseur à poudre. L''engin suit ensuite un itinéraire préprogrammé et peut brouiller les défenses par contre-mesures électroniques, ou en détruire une avec une petite charge explosive.\n\n## Essais\nLes vols d''essai de 13 YCQM-121A commencent en 1983, mais le projet est arrêté l''année suivante. Il renaît en 1987 comme solution de remplacement du missile antiradar **AGM-136 Tacit Rainbow** : la version antiradar **YCGM-121B « Seek Spinner »**, dotée d''une charge explosive, vole en 1988 et peut rôder en attendant la détection d''un radar ennemi. Toujours en 1987, l''Air Force commande une version de brouillage, le **YCEM-138A Pave Cricket**, équipée d''un brouilleur AN/ALQ-176. Les deux programmes sont annulés en 1989.\n\n## Place dans l''histoire\nLe Pave Tiger n''a jamais dépassé le stade des essais, mais il aura décliné un même drone en brouilleur et en missile antiradar rôdeur, deux réponses à un besoin identique : neutraliser les défenses sol-air sans engager de pilote. Un YCGM-121B est aujourd''hui exposé au Musée national de l''US Air Force, à Dayton (Ohio).',
    E'## Genesis\nThe **CQM-121** programme began in 1983, when the US Air Force asked **Boeing** to develop a small drone to suppress enemy air defences. The idea was to blind or destroy radars and anti-aircraft batteries before manned aircraft arrived, without exposing a crew. The first model, the **YCQM-121A**, was given the code name "**Pave Tiger**".\n\n## Design\nThe YCQM-121A is a tailless aircraft powered by a 28 hp two-stroke **Cuyuna Eagle** piston engine. It is 2.12 m long with a 2.57 m wingspan and weighs 127 kg without its booster. The drones were to be stored with wings folded in 15-cell containers whose sides open for rail launch, assisted by a solid-fuel booster. The aircraft then follows a pre-programmed route and can either jam air defences with electronic countermeasures or destroy one with a small warhead.\n\n## Testing\nFlight tests of 13 YCQM-121A aircraft began in 1983, but the project was terminated the following year. It was revived in 1987 as an alternative to the **AGM-136 Tacit Rainbow** anti-radar missile: the anti-radar **YCGM-121B "Seek Spinner"**, fitted with a warhead, flew in 1988 and could loiter until an enemy radar came on the air. Also in 1987, the Air Force ordered a jamming version, the **YCEM-138A Pave Cricket**, carrying an AN/ALQ-176 jammer. Both programmes were cancelled in 1989.\n\n## Place in history\nThe Pave Tiger never got beyond testing, but it turned one drone into both a jammer and a loitering anti-radar missile, two answers to the same need: neutralising surface-to-air defences without risking a pilot. A YCGM-121B is on display today at the National Museum of the US Air Force in Dayton, Ohio.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1983-01-01',
    '1983-01-01',
    NULL,
    320,
    800,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing CQM-121 Pave Tiger'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies')),
((SELECT id FROM airplanes WHERE name = 'Boeing CQM-121 Pave Tiger'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.118,
  wingspan          = 2.57,
  height            = 0.61,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 127,
  service_ceiling   = 3000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Cuyuna Eagle 438 cm³ (28 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 13,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **YCQM-121A Pave Tiger** : version initiale de brouillage radar, 13 exemplaires d''essai dès 1983\n- **YCGM-121B Seek Spinner** : version antiradar à charge explosive, premier vol en 1988\n- **YCEM-138A Pave Cricket** : version de contre-mesures électroniques commandée en 1987, brouilleur AN/ALQ-176\n- **Lancement en conteneur** : 15 alvéoles, ailes repliées, départ sur rail avec propulseur à poudre',
  variants_en       = E'- **YCQM-121A Pave Tiger**: original radar-jamming version, 13 test aircraft from 1983\n- **YCGM-121B Seek Spinner**: anti-radar version with a warhead, first flew in 1988\n- **YCEM-138A Pave Cricket**: electronic countermeasures version ordered in 1987, AN/ALQ-176 jammer\n- **Container launch**: 15 cells, wings folded, rail departure with a solid-fuel booster',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_CQM-121_Pave_Tiger',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Boeing CQM-121 Pave Tiger';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Boeing CQM-121 Pave Tiger';
