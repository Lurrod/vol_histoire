-- Chase XC-123A Avitruc
--
-- Photo : Chase XC-123A on runway.png
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:Chase_XC-123A_on_runway.png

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
    'Chase XC-123A',
    'Chase XC-123A',
    'Chase XC-123A Avitruc',
    'Chase XC-123A Avitruc',
    'Le premier avion de transport à réaction américain, un planeur géant équipé de quatre J47',
    'The first American jet transport, a giant glider fitted with four J47s',
    '/assets/airplanes/chase-xc123a.jpg',
    E'## Genèse\nÀ la fin des années 1940, **Chase Aircraft** met au point le XG-20, le plus grand planeur jamais construit aux États-Unis. Quand il est prêt, la doctrine militaire américaine a changé et ne prévoit plus de planeurs de transport au combat. Mais le XG-20 avait été conçu pour recevoir facilement des moteurs : Chase transforme les deux prototypes en avions motorisés. L''un devient le XC-123, à deux moteurs à pistons ; le second, plus radicalement modifié, devient le **XC-123A**.\n\n## Conception\nLe XC-123A reçoit deux nacelles de deux turboréacteurs **General Electric J47-GE-11** de 23 kN, du type de celles du **Convair B-36** et du **Boeing B-47**. L''aile n''ayant pas de place pour du carburant, les réservoirs sont installés sous le plancher de la cabine. L''avion est conçu pour le transport rapide de fret et de personnel prioritaires ; il mesure 23,5 m de long pour 33,5 m d''envergure et vole à 800 km/h au maximum.\n\n## Essais\nBaptisé « Avitruc » par son constructeur, il effectue son premier vol le 21 avril 1951 et devient le premier avion de transport à réaction à voler avec succès aux États-Unis. Les essais le jugent « excellent », avec peu de défauts et de bonnes capacités sur piste courte. Mais sur terrain sommaire, les nacelles basses aspirent des débris qui endommagent les moteurs, et la cellule, mal adaptée à ses réacteurs, offre une capacité de fret insuffisante au regard du carburant qu''ils consomment.\n\n## Place dans l''histoire\nAlors que le XC-123 à pistons réussit, le XC-123A ne reçoit aucune commande de série et le projet est abandonné après un seul exemplaire. L''appareil est ensuite converti en avion à deux moteurs en étoile **Pratt & Whitney R-2800** et sert, sous la désignation **Stroukoff YC-123D** (53-8068), à des essais de contrôle de couche limite. Sa lignée à pistons aboutit au **C-123 Provider**.',
    E'## Genesis\nIn the late 1940s **Chase Aircraft** developed the XG-20, the largest glider ever built in the United States. By the time it was ready, American military doctrine had changed and no longer required transport gliders in combat. But the XG-20 had been designed to allow power plants to be installed easily: Chase converted the two prototypes into powered aircraft. One became the XC-123, with two piston engines; the second, more radically modified, became the **XC-123A**.\n\n## Design\nThe XC-123A received two pods of two 23 kN **General Electric J47-GE-11** turbojets, of the type used on the **Convair B-36** and **Boeing B-47**. As the wing had no room for fuel, tanks were installed under the cabin floor. The aircraft was designed for the fast transport of high-priority cargo and personnel; it is 23.5 m long with a 33.5 m wingspan and flies at up to 800 km/h.\n\n## Testing\nDubbed "Avitruc" by its manufacturer, it made its first flight on 21 April 1951 and became the first jet-powered transport aircraft to fly successfully in the United States. Trials found it "excellent", with few vices and good short-field capability. But on rough fields the low-slung pods sucked in debris that damaged the engines, and the airframe, mismatched to its jets, offered too little cargo capacity for the fuel they burned.\n\n## Place in history\nWhile the piston-engined XC-123 succeeded, the XC-123A received no production order and the project was abandoned after a single aircraft. It was then converted to two **Pratt & Whitney R-2800** radial engines and used, as the **Stroukoff YC-123D** (53-8068), for boundary layer control trials. Its piston-powered line led to the **C-123 Provider**.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1951-04-21',
    NULL,
    800,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'CHAS'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Chase XC-123A'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 23.5,
  wingspan          = 33.53,
  height            = 10.31,
  wing_area         = 113.6,
  empty_weight      = 11340,
  mtow              = 27216,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'General Electric J47-GE-11',
  engine_count      = 4,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 23.1,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XG-20** : planeur de transport d''origine, deux prototypes construits\n- **XC-123** : premier XG-20 motorisé par deux moteurs à pistons\n- **XC-123A** : second XG-20 à quatre turboréacteurs J47 sous deux nacelles\n- **YC-123D** : le XC-123A converti par Stroukoff à deux moteurs R-2800, pour des essais de contrôle de couche limite',
  variants_en       = E'- **XG-20**: original transport glider, two prototypes built\n- **XC-123**: first XG-20 powered by two piston engines\n- **XC-123A**: second XG-20 with four J47 turbojets in two pods\n- **YC-123D**: the XC-123A converted by Stroukoff to two R-2800 engines, for boundary layer control trials',

  -- Strate 4 : qualitatif
  nickname          = 'Avitruc',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Chase_XC-123A',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Chase_XC-123A',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Chase XC-123A';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Chase XC-123A';
