-- UTVA Lasta 95
--
-- Photo : Laste u letu5.jpg
--   licence CC BY-SA 4.0 — Srđan Popović
--   https://commons.wikimedia.org/wiki/File:Laste_u_letu5.jpg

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
    'UTVA Lasta 95',
    'UTVA Lasta 95',
    'UTVA Lasta 95',
    'UTVA Lasta 95',
    'Avion d''école serbe dont les prototypes ont péri sous les bombes de 1999, relancé en 2006 et vendu à l''Irak',
    'Serbian trainer whose prototypes were destroyed by the 1999 bombing, revived in 2006 and sold to Iraq',
    '/assets/airplanes/utva-lasta-95.jpg',
    E'## Genèse\nLa **Lasta** (« hirondelle ») est d''abord conçue pour remplacer l''**UTVA 75** et, en partie, le **Soko G-2 Galeb**, le plus répandu des avions d''école de l''armée de l''air yougoslave. Étudié par l''Institut technique militaire, le premier prototype, Lasta 1, vole le 2 septembre 1985. En janvier 1989, l''évolution des exigences lance la Lasta 2, plus légère, au fuselage raccourci et dotée d''un système de conduite de tir **Ferranti ISIS D-282** ; au début des années 1990, les pièces de dix cellules de présérie sont prêtes. En 1999, les bombardements de l''OTAN sur l''usine **Utva** détruisent les cinq prototypes existants ; un sixième, endommagé, rejoint le musée de l''aviation de Belgrade.\n\n## Conception\nLe programme renaît en 2006 sous le nom de **Lasta 95**, qui reprend les principes de la Lasta 2 avec des technologies plus récentes ; le prototype de la version actuelle, la Lasta 3, vole le 26 février 2009. Biplace en tandem à aile basse trapézoïdale et cellule métallique, l''avion reçoit un moteur à plat **Lycoming AEIO-580-B1A** de 315 ch, une hélice bipale Hartzell et un train tricycle escamotable adapté aux terrains sommaires ; GPS et ILS lui permettent le vol aux instruments de catégorie II. Il atteint 345 km/h, encaisse +6/−3 g et couvre la voltige, la navigation et les bases du vol de nuit. Deux points d''emport de 120 kg reçoivent mitrailleuses de 7,62 ou 12,7 mm, roquettes de 57 mm ou bombes, pour l''initiation au tir.\n\n## Carrière opérationnelle\nL''Irak commande vingt appareils en 2007, avec une option sur seize autres ; les premiers arrivent en 2010, le dernier en 2012. Selon la presse, les Lasta irakiens ont été employés pendant la **guerre contre l''État islamique**, la version armée étant prévue pour l''appui léger en contre-insurrection et la patrouille. En Serbie, les quatorze Lasta 95V-54 commandés par l''armée de l''air et de défense antiaérienne sont en service en 2017, avec un cockpit à écrans Garmin G500, un viseur AKN-09 de Teleoptik et des pièces en matériaux composites.\n\n## Place dans l''histoire\nTrente-sept exemplaires sont construits. La Lasta 95P-2, version d''exportation, reprend les améliorations serbes, et l''Algérie, l''Angola et la Libye auraient manifesté leur intérêt. Première marche de la formation, la Lasta prépare les élèves au **Kobac** puis au jet ; un siège éjectable et une version à turbopropulseur restent envisagés. Détruite une première fois avant d''avoir volé en série, elle est devenue l''avion d''école de la Serbie un quart de siècle après son premier vol.',
    E'## Genesis\nThe **Lasta** (“barn swallow”) was first designed to replace the **UTVA 75** and, in part, the **Soko G-2 Galeb**, the most widely used trainer of the Yugoslav Air Force. Developed by the Military Technical Institute, the first prototype, Lasta 1, flew on 2 September 1985. In January 1989 changing requirements led to the Lasta 2, lighter, with a shorter fuselage and a **Ferranti ISIS D-282** fire control system; by the early 1990s parts for ten pre-production airframes were ready. In 1999 the NATO bombing of the **Utva** factory destroyed all five existing prototypes; a sixth, damaged, went to the Aviation Museum in Belgrade.\n\n## Design\nThe programme was revived in 2006 as the **Lasta 95**, following the basic concepts of the Lasta 2 with newer technology; the prototype of the current version, the Lasta 3, flew on 26 February 2009. A tandem two-seater with a tapered low wing and a metal airframe, the aircraft has a 315 hp **Lycoming AEIO-580-B1A** flat engine, a two-bladed Hartzell propeller and a retractable tricycle undercarriage suited to rough fields; GPS and ILS allow Category II instrument flying. It reaches 345 km/h, is stressed to +6/−3 g and covers aerobatics, navigation and basic night flying. Two 120 kg hardpoints take 7.62 or 12.7 mm machine guns, 57 mm rockets or bombs, for weapons training.\n\n## Operational career\nIraq ordered twenty aircraft in 2007, with an option on sixteen more; the first arrived in 2010 and the last in 2012. According to press reports, the Iraqi Lastas were used during the **war against the Islamic State**, the armed version being intended for light counter-insurgency support and patrol. In Serbia, the fourteen Lasta 95V-54s ordered by the Air Force and Air Defence were in service by 2017, with a Garmin G500 glass cockpit, a Teleoptik AKN-09 gunsight and some composite parts.\n\n## Place in history\nThirty-seven were built. The Lasta 95P-2 export version takes up the Serbian improvements, and Algeria, Angola and Libya are said to have shown interest. As the first step of training, the Lasta prepares students for the **Kobac** and then for jets; ejection seats and a turboprop version remain under consideration. Destroyed once before it could enter production, it became Serbia''s trainer a quarter of a century after its first flight.',
    (SELECT id FROM countries WHERE code = 'SRB'),
    '2006-01-01',
    '2009-02-26',
    '2010-01-01',
    345,
    1160,
    (SELECT id FROM manufacturer WHERE code = 'UTVA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Lasta 95'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Lasta 95'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'UTVA Lasta 95'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.97,
  wingspan          = 9.7,
  height            = 2.84,
  wing_area         = 12.9,
  empty_weight      = 888,
  mtow              = 1450,
  service_ceiling   = 6000,
  climb_rate        = 8.5,
  g_limit_pos       = 6,
  g_limit_neg       = -3,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming AEIO-580-B1A (315 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 37,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Lasta 1 / Lasta 2** : prototypes yougoslaves de 1985 et 1989, détruits lors des bombardements de 1999\n- **Lasta 95N** : version de base, 20 exemplaires livrés à l''armée de l''air irakienne de 2010 à 2012\n- **Lasta 95V-54** : version serbe, cockpit Garmin G500, viseur AKN-09 et deux points d''emport de 120 kg ; 14 exemplaires\n- **Lasta 95P-2** : version d''exportation reprenant les améliorations de la V-54',
  variants_en       = E'- **Lasta 1 / Lasta 2**: Yugoslav prototypes of 1985 and 1989, destroyed in the 1999 bombing\n- **Lasta 95N**: basic version, 20 delivered to the Iraqi Air Force from 2010 to 2012\n- **Lasta 95V-54**: Serbian version, Garmin G500 cockpit, AKN-09 gunsight and two 120 kg hardpoints; 14 built\n- **Lasta 95P-2**: export version incorporating the V-54 improvements',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Utva_Lasta',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Srđan Popović',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'UTVA Lasta 95';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'UTVA Lasta 95';
