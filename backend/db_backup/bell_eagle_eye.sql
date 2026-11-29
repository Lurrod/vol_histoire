-- Bell Eagle Eye
--
-- Photo : Bell TR911X Eagle Eye scale prototype.jpg
--   licence CC BY-SA 4.0 — Lestocq
--   https://commons.wikimedia.org/wiki/File:Bell_TR911X_Eagle_Eye_scale_prototype.jpg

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
    'Bell Eagle Eye',
    'Bell Eagle Eye',
    'Bell Eagle Eye',
    'Bell Eagle Eye',
    'Drone à rotors basculants commandé par les garde-côtes américains, mais jamais mis en service',
    'Tiltrotor drone ordered by the US Coast Guard but never brought into service',
    '/assets/airplanes/bell-eagle-eye.jpg',
    E'## Genèse\nLe programme **Eagle Eye** démarre chez **Bell Helicopter** en 1993 avec le **TR911X**, un prototype à l''échelle 7/8. L''idée est de transposer à un drone la formule des rotors basculants : décoller et se poser à la verticale, puis filer comme un avion. La cellule en composite est conçue et construite pour Bell par **Scaled Composites**, en Californie, et deux démonstrateurs voient le jour. Bell propose ensuite l''Eagle Eye au programme de drone à décollage vertical **VT-UAV** de l''US Navy.\n\n## Conception\nChaque démonstrateur porte un turbomoteur **Allison 250-C20** logé au centre du fuselage, dont la transmission entraîne un rotor basculant à chaque bout d''aile. La version pleine échelle, le **TR918**, reçoit un **Pratt & Whitney Canada PW207D** de 641 ch. L''appareil mesure 5,56 m de long pour 7,37 m d''envergure, avec deux rotors de 3,05 m de diamètre, et pèse 1 020 kg au décollage. Il atteint 360 km/h, tient l''air six heures et monte à 6 100 m, avec une charge utile de 91 kg.\n\n## Essais\nLe TR911X vole pour la première fois le 6 mars 1998. La phase 1, consacrée aux essais d''exploitation à terre, s''achève en avril 1998 ; la phase 2, en mer, suit aussitôt. Le premier prototype est détruit dans un accident, mais le second mène le programme d''essais à son terme. Ces succès ouvrent à l''Eagle Eye les portes du programme **Deepwater** des **garde-côtes américains** : à l''été 2002, après dix ans de promotion sans acheteur, Bell obtient leur commande. Leur version légèrement agrandie, le **HV-911**, doit atteindre 370 km/h et tenir 5,5 heures avec 91 kg de charge, mais les garde-côtes gèlent les fonds prévus pour son développement et son achat.\n\n## Place dans l''histoire\nL''US Navy et les Marines s''y intéressent, des gouvernements étrangers se renseignent, et Bell s''allie à l''été 2004 au français **Sagem** et à l''allemand **Rheinmetall Defense Electronics** pour vendre l''Eagle Eye en Europe : Bell fournirait les cellules, ses partenaires les charges utiles demandées par chaque client. Le prototype s''écrase pourtant en 2006, et Bell ne trouve ni assez d''intérêt ni assez d''argent pour poursuivre. En janvier 2016, quand l''US Army cherche un drone de taille moyenne capable de se passer de piste, Bell voit encore dans l''Eagle Eye une réponse possible ; sa lignée se prolonge dans le concept de drone convertible militaire **V-247 Vigilant**.',
    E'## Genesis\nThe **Eagle Eye** programme began at **Bell Helicopter** in 1993 with the **TR911X**, a 7/8 scale prototype. The idea was to bring the tiltrotor layout to a drone: take off and land vertically, then speed away like an aircraft. The composite airframe was designed and built for Bell by California''s **Scaled Composites**, and two demonstrators were produced. Bell then offered the Eagle Eye for the US Navy''s **VT-UAV** vertical take-off drone programme.\n\n## Design\nEach demonstrator had an **Allison 250-C20** turboshaft in the centre fuselage, whose transmission drove a tilting rotor at each wingtip. The full-size version, the **TR918**, received a 641 hp **Pratt & Whitney Canada PW207D**. The aircraft is 5.56 m long with a 7.37 m span, two 3.05 m rotors and a 1,020 kg take-off weight. It reaches 360 km/h, stays aloft for six hours and climbs to 6,100 m, with a 91 kg payload.\n\n## Testing\nThe TR911X first flew on 6 March 1998. Phase 1, devoted to land-based operations testing, was completed in April 1998; phase 2, at sea, followed shortly after. The first prototype was destroyed in an accident, but the second completed the test programme. These successes opened the **US Coast Guard**''s **Deepwater** programme to the Eagle Eye: in the summer of 2002, after a decade of promotion without a buyer, Bell won its order. The Coast Guard''s slightly enlarged version, the **HV-911**, was to reach 370 km/h and stay aloft for 5.5 hours with a 91 kg payload, but the service put its development and procurement funds on hold.\n\n## Place in history\nThe US Navy and the Marine Corps showed interest, foreign governments made inquiries, and in the summer of 2004 Bell teamed with France''s **Sagem** and Germany''s **Rheinmetall Defense Electronics** to sell the Eagle Eye in Europe: Bell would supply airframes, its partners the payloads each customer required. Yet the prototype crashed in 2006, and Bell could not find enough interest or money to keep going. In January 2016, when the US Army was looking for a mid-sized drone able to do without a runway, Bell still saw the Eagle Eye as a possible answer; its line continues in the **V-247 Vigilant** unmanned military tiltrotor concept.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1993-01-01',
    '1998-03-06',
    NULL,
    360,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BEL'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Bell Eagle Eye'), (SELECT id FROM tech WHERE name = 'Rotors basculants')),
((SELECT id FROM airplanes WHERE name = 'Bell Eagle Eye'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Bell Eagle Eye'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Bell Eagle Eye'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 5.56,
  wingspan          = 7.37,
  height            = 1.88,
  wing_area         = NULL,
  empty_weight      = 590,
  mtow              = 1020,
  service_ceiling   = 6096,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Canada PW207D (641 ch)',
  engine_count      = 1,
  engine_type       = 'Turbomoteur à rotors basculants',
  engine_type_en    = 'Tiltrotor turboshaft',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **TR911X** : prototype à l''échelle 7/8 construit en deux exemplaires, turbomoteur Allison 250-C20, premier vol le 6 mars 1998\n- **TR918** : version pleine échelle, turbomoteur Pratt & Whitney Canada PW207D\n- **HV-911** : version légèrement agrandie commandée par les garde-côtes à l''été 2002 dans le programme Deepwater\n- **Offre européenne** (2004) : cellules Bell, charges utiles fournies par Sagem ou Rheinmetall selon le client',
  variants_en       = E'- **TR911X**: 7/8 scale prototype built in two examples, Allison 250-C20 turboshaft, first flight on 6 March 1998\n- **TR918**: full-size version, Pratt & Whitney Canada PW207D turboshaft\n- **HV-911**: slightly enlarged version ordered by the Coast Guard in summer 2002 under the Deepwater programme\n- **European offer** (2004): Bell airframes, payloads supplied by Sagem or Rheinmetall to each customer''s needs',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Bell_Eagle_Eye',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Bell_Eagle_Eye',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Lestocq',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Bell Eagle Eye';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Bell Eagle Eye';
