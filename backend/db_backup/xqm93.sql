-- Ling-Temco-Vought XQM-93 (Compass Dwell)
--
-- Photo : Frontiers of Flight Museum December 2015 100 (LTV XQM-93A).jpg
--   licence CC BY-SA 4.0 — Michael Barera
--   https://commons.wikimedia.org/wiki/File:Frontiers_of_Flight_Museum_December_2015_100_(LTV_XQM-93A).jpg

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
    'LTV XQM-93',
    'LTV XQM-93',
    'Ling-Temco-Vought XQM-93 (Compass Dwell)',
    'Ling-Temco-Vought XQM-93 (Compass Dwell)',
    'Un planeur transformé en drone à turbopropulseur pour relayer les capteurs de la piste Hô Chi Minh',
    'A sailplane turned into a turboprop drone to relay the sensors along the Ho Chi Minh Trail',
    '/assets/airplanes/ltv-xqm93.jpg',
    E'## Genèse\nÀ la fin des années 1960, l''US Air Force confie à LTV Electrosystems, futur E-Systems, le programme **Compass Dwell** : construire un drone à turbopropulseur, plus conventionnel que les études de véhicules à micro-ondes de grande autonomie. L''inspiration vient en partie d''**Igloo White**, la tentative interarmées de couper le flux de ravitaillement de la piste Hô Chi Minh à travers le Cambodge et le Laos. Des milliers de capteurs sismiques et acoustiques, largués dans la région, signalaient le passage des convois à un centre de commandement en Thaïlande, qui déclenchait des frappes. Leur portée était limitée : des avions relais devaient survoler la zone, d''abord des **Lockheed EC-121** coûteux, puis des **Beech QU-22A**, des monomoteurs qu''on n''a jamais fait voler sans pilote hors expériences.\n\n## Conception\nLTV vise un avion d''endurance, piloté ou télécommandé. Il part d''un planeur **Schweizer SGS 2-32**, que Schweizer modifie profondément pour recevoir un turbopropulseur **Pratt & Whitney Canada PT6A-34** de 475 ch, de gros réservoirs et des charges utiles. Le train tricycle est fixe. Le drone mesure 9,02 m de long pour 17,37 m d''envergure, pèse 2 404 kg au maximum, croise à 170 km/h et vise 24 heures d''autonomie, avec un plafond de 15 240 m.\n\n## Essais\nLe premier prototype, le **L-450F**, piloté, vole en février 1970 mais est perdu au troisième vol, en mars ; le pilote saute en parachute et s''en sort indemne. Un second L-450F achève le programme d''essais. Le troisième prototype, premier drone, est le **XQM-93** : sans poste de pilotage, il vole début 1972 avec 320 kg de charge utile. L''US Air Force en commande quatre, mais on ne sait pas s''ils ont été livrés, car Compass Dwell est annulé la même année.\n\n## Place dans l''histoire\nLe XQM-93 n''est jamais entré en service. Deux cellules ont survécu : l''une au Frontiers of Flight Museum, à Dallas Love Field, l''autre au Vintage Flying Museum, à Fort Worth.',
    E'## Genesis\nIn the late 1960s the US Air Force gave LTV Electrosystems, later E-Systems, the **Compass Dwell** programme: to build a drone with a turboprop, more conventional than the studies of high-endurance microwave-powered vehicles. Part of the inspiration came from **Igloo White**, the multi-service attempt to cut the flow of supplies along the Ho Chi Minh Trail through Cambodia and Laos. Thousands of seismic and acoustic sensors, dropped over the region, reported the passage of convoys to a command centre in Thailand, which dispatched air strikes. Their range was limited: relay aircraft had to orbit the area, first the expensive **Lockheed EC-121**, then the **Beech QU-22A**, single-engined aircraft that were never flown unpiloted except in experiments.\n\n## Design\nLTV aimed at an endurance aircraft that could be piloted or remotely flown. It started from a **Schweizer SGS 2-32** sailplane, heavily modified by Schweizer to take a 475 hp **Pratt & Whitney Canada PT6A-34** turboprop, large fuel tanks and operational payloads. The tricycle undercarriage was fixed. The drone is 9.02 m long with a 17.37 m span, weighs up to 2,404 kg, cruises at 170 km/h and aimed at 24 hours'' endurance, with a ceiling of 15,240 m.\n\n## Testing\nThe first prototype, the piloted **L-450F**, flew in February 1970 but was lost on its third flight in March; the pilot bailed out safely. A second L-450F completed the test programme. The third prototype, the first drone, was the **XQM-93**: without a cockpit, it flew in early 1972 with a payload of 320 kg. The US Air Force ordered four, but it is unclear whether they were delivered, as Compass Dwell was cancelled that year.\n\n## Place in history\nThe XQM-93 never entered service. Two airframes survive: one at the Frontiers of Flight Museum at Dallas Love Field, the other at the Vintage Flying Museum at Fort Worth.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1970-02-01',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LTV'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'LTV XQM-93'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'LTV XQM-93'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.02,
  wingspan          = 17.37,
  height            = 3.25,
  wing_area         = NULL,
  empty_weight      = 1089,
  mtow              = 2404,
  service_ceiling   = 15240,
  climb_rate        = 4.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Canada PT6A-34 (475 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **L-450F** : prototypes pilotés, deux exemplaires, dont le premier perdu au troisième vol en 1970\n- **XQM-93** : prototype sans cockpit, premier vol début 1972, 320 kg de charge utile\n- Dérivé du planeur **Schweizer SGS 2-32**',
  variants_en       = E'- **L-450F**: piloted prototypes, two built, the first lost on its third flight in 1970\n- **XQM-93**: prototype without a cockpit, first flew in early 1972, 320 kg payload\n- Derived from the **Schweizer SGS 2-32** sailplane',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/LTV_XQM-93',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Michael Barera',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'LTV XQM-93';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'LTV XQM-93';
