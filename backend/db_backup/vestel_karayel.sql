-- Vestel Karayel
--
-- Photo : Kareyel.jpg
--   licence CC BY-SA 4.0 — Bks5669
--   https://commons.wikimedia.org/wiki/File:Kareyel.jpg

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
    'Vestel Karayel',
    'Vestel Karayel',
    'Vestel Karayel',
    'Vestel Karayel',
    'Drone tactique turc à avionique triplée, abattu à plusieurs reprises par les Houthis au Yémen',
    'Turkish tactical drone with triple-redundant avionics, shot down several times by the Houthis in Yemen',
    '/assets/airplanes/vestel-karayel.jpg',
    E'## Genèse\nLe **Karayel** est un drone de surveillance et de reconnaissance développé par **Vestel Savunma**, la branche défense du groupe turc Vestel, devenue depuis **Lentatek**. Drone tactique de moyenne altitude et longue endurance, il effectue son premier vol le 30 avril 2014. Il est mis en œuvre par les forces armées turques et par celles de l''Arabie saoudite.\n\n## Conception\nLe Karayel est conçu selon la norme de navigabilité **STANAG 4671** de l''OTAN. Son avionique répartie à triple redondance doit le protéger de tout écrasement incontrôlé : une sûreté de fonctionnement jusque-là réservée à l''aviation pilotée, présentée comme une première pour un drone. Sa structure en composite est protégée de la foudre par un treillis d''aluminium, et un dégivrage automatique lui permet d''opérer par grand froid. Long de 6,5 m pour 10,5 m d''envergure, il pèse 550 kg au décollage, vole à près de 150 km/h et tient l''air 20 heures grâce à un moteur de 97 ch. Ses caméras de jour et de nuit détectent et identifient les cibles, ses capteurs laser les marquent pour guider les munitions. La version armée **Karayel-SU** reçoit une aile portée à 13 m, terminée par des plaques d''extrémité, et quatre points d''emport de 30 kg pour des munitions **MAM-C** et **MAM-L**, des roquettes **Cirit** ou des missiles antichars **L-UMTAS** ; son endurance tombe alors à 8 heures avec 120 kg.\n\n## Carrière opérationnelle\nL''Arabie saoudite engage ses Karayel dans son intervention au **Yémen**, où les rebelles houthis en revendiquent plusieurs. Le 31 décembre 2019, ils diffusent les images de la récupération des débris d''un Karayel tombé en mer Rouge, près du port d''Hodeïda. D''autres sont abattus le 6 janvier 2021 à al-Mahashimah et le 7 mars 2021 à al-Maraziq, dans la province d''al-Jawf, puis le 21 mai 2022 dans le gouvernorat de Hajjah. Le 4 novembre 2021, le drone est par ailleurs évalué en Hongrie, sur la base aérienne de Pápa.\n\n## Place dans l''histoire\nL''originalité du Karayel tient à sa conception : appliquer à un drone tactique les exigences de navigabilité et de redondance d''un avion piloté, puis le faire passer de l''observation à l''attaque sans changer de cellule. La Turquie en aligne dix dans une version Karayel-SU équipée de terminaux de communication par satellite utilisables en mouvement. L''Arabie saoudite en utilise six et doit en déployer 40 autres en cinq ans à partir de 2021, tandis que la Hongrie envisage d''en produire une version à Békéscsaba, dans une coopération germano-turco-hongroise.',
    E'## Genesis\nThe **Karayel** is a surveillance and reconnaissance drone developed by **Vestel Savunma**, the defence arm of the Turkish Vestel group, since renamed **Lentatek**. A medium-altitude, long-endurance tactical drone, it made its first flight on 30 April 2014. It is operated by the Turkish Armed Forces and by the armed forces of Saudi Arabia.\n\n## Design\nThe Karayel was designed to NATO''s **STANAG 4671** airworthiness standard. Its triple-redundant distributed avionics are meant to protect it against any uncontrolled crash: a level of fault tolerance until then found only in manned aviation, presented as a first for a drone. Its composite structure is protected against lightning by an aluminium mesh, and an automatic de-icing system lets it operate in cold climates. At 6.5 m long with a 10.5 m span, it weighs 550 kg at take-off, flies at nearly 150 km/h and stays aloft for 20 hours on a 97 hp engine. Its day and night cameras detect and identify targets, and its laser sensors mark them to guide munitions. The armed **Karayel-SU** has a wing stretched to 13 m, with end-plates, and four 30 kg hardpoints for **MAM-C** and **MAM-L** munitions, **Cirit** rockets or **L-UMTAS** anti-tank missiles; its endurance then falls to 8 hours with 120 kg.\n\n## Operational career\nSaudi Arabia committed its Karayels to its intervention in **Yemen**, where the Houthi rebels claimed several of them. On 31 December 2019 they released footage of the recovery of the wreckage of a Karayel downed in the Red Sea, off the port of Hodeidah. Others were shot down on 6 January 2021 at al-Mahashimah and on 7 March 2021 at al-Maraziq, in al-Jawf province, then on 21 May 2022 in Hajjah governorate. On 4 November 2021 the drone was also evaluated in Hungary, at Pápa Air Base.\n\n## Place in history\nThe Karayel''s originality lies in its design: applying the airworthiness and redundancy requirements of a manned aircraft to a tactical drone, then moving it from observation to attack without changing the airframe. Turkey fields ten of them in a Karayel-SU version fitted with satellite communication terminals usable on the move. Saudi Arabia operates six and is to deploy 40 more over five years from 2021, while Hungary has considered producing a version at Békéscsaba in a joint German, Turkish and Hungarian venture.',
    (SELECT id FROM countries WHERE code = 'TUR'),
    NULL,
    '2014-04-30',
    NULL,
    148,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'VES'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Vestel Karayel'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Vestel Karayel'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Vestel Karayel'), (SELECT id FROM armement WHERE name = 'MAM-L'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Vestel Karayel'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique')),
((SELECT id FROM airplanes WHERE name = 'Vestel Karayel'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Vestel Karayel'), (SELECT id FROM wars WHERE name = 'Guerre civile yéménite'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.5,
  wingspan          = 10.5,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 550,
  service_ceiling   = 6858,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur non précisé (97 ch)',
  engine_count      = 1,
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
  operators_count   = 2,
  variants          = E'- **Karayel** : version de surveillance et de reconnaissance, premier vol le 30 avril 2014, 10,5 m d''envergure et 550 kg au décollage\n- **Karayel-SU** : version armée à aile portée à 13 m avec plaques d''extrémité, quatre points d''emport de 30 kg et 630 kg au décollage\n- **Karayel-SU-TUAV-SOTM** : version turque équipée de terminaux satellitaires utilisables en mouvement **DEV-KU-18** ou **DEV-KA-12**\n- **Export** : six exemplaires en service en Arabie saoudite, 40 autres à déployer en cinq ans à partir de 2021',
  variants_en       = E'- **Karayel**: surveillance and reconnaissance version, first flight on 30 April 2014, 10.5 m span and 550 kg at take-off\n- **Karayel-SU**: armed version with a wing stretched to 13 m and end-plates, four 30 kg hardpoints and 630 kg at take-off\n- **Karayel-SU-TUAV-SOTM**: Turkish version fitted with **DEV-KU-18** or **DEV-KA-12** satellite-on-the-move terminals\n- **Export**: six in service in Saudi Arabia, 40 more to be deployed over five years from 2021',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Vestel_Karayel',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Bks5669',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Vestel Karayel';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Vestel Karayel';
