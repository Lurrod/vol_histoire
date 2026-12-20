-- Percival P.40 Prentice
--
-- Photo : Percival Prentice T.1 ‘VR259 M’ (G-APJB) (41540953124).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Stilton, Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Percival_Prentice_T.1_%E2%80%98VR259_M%E2%80%99_(G-APJB)_(41540953124).jpg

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
    'Percival Prentice',
    'Percival Prentice',
    'Percival P.40 Prentice',
    'Percival P.40 Prentice',
    'Premier entraîneur tout-métal de Percival, à trois places, qui a formé les pilotes de la RAF avant le Provost',
    'Percival''s first all-metal aircraft, a three-seat trainer that taught RAF pilots before the Provost',
    '/assets/airplanes/percival-prentice.jpg',
    E'## Genèse\nLe **Percival Prentice** répond à la spécification T.23/43 du ministère de l''Air, qui réclame un entraîneur de base pour la RAF d''après-guerre. C''est le premier avion entièrement métallique produit par Percival. Le premier des cinq prototypes, TV163, décolle de l''usine de Luton le 31 mars 1946, piloté par le pilote d''essai en chef **Leonard Turnell Carruthers**.\n\n## Conception\nLes premiers essais révèlent une instabilité latérale, un gouvernail insuffisant et une mauvaise sortie de vrille. De longues campagnes d''essais avec plusieurs empennages aboutissent à une dérive, un gouvernail et des gouvernes de profondeur modifiés, ainsi qu''à des bouts d''ailes relevés. L''appareil est un monoplan à aile basse, à train classique fixe, mû par un moteur **de Havilland Gipsy Queen**. Sa particularité est la cabine à trois places : l''instructeur et un élève côte à côte, avec doubles commandes, et un second élève à l''arrière, sans commandes, qui reçoit une « expérience aérienne » et peut dialoguer avec les deux autres. Le vol de nuit s''apprend en plein jour, grâce à des écrans ambrés dans la verrière et à des lunettes spéciales.\n\n## Carrière opérationnelle\nEntré en service en novembre 1947, le Prentice équipe d''abord les écoles de pilotage régulières, dont le RAF College de Cranwell, où il remplace les derniers **Tiger Moth**, puis les écoles de la réserve. La RAF en commande 455, dont 95 seront annulés ; Percival, occupé par le Proctor et par le Merganser devenu le Prince, sous-traite 125 appareils à Blackburn, à Brough. Cranwell le remplace par le **Chipmunk** en 1952, les autres écoles par le **Percival Provost** à la fin de 1953. Deux écoles de transmissions le gardent pour former des signaleurs, jusqu''au milieu de 1956 à Swanton Morley. L''Argentine en achète 100 à partir de septembre 1948 ; l''Inde reçoit 20 appareils de Percival et 42 construits sous licence par Hindustan Aircraft ; le Liban en prend 3.\n\n## Place dans l''histoire\nLe Prentice sort à 526 exemplaires. En 1956, Aviation Traders, société de **Freddie Laker**, rachète 252 appareils réformés : la plupart sont ferraillés, mais 28 reçoivent une cabine civile à deux sièges et deux strapontins et servent au parachutisme ou aux vols de loisir. Plusieurs Prentice sont conservés dans des musées au Royaume-Uni, en Argentine et en Inde, et certains volent encore.',
    E'## Genesis\nThe **Percival Prentice** was designed to Air Ministry Specification T.23/43, which called for a basic trainer for the post-war RAF. It was the first all-metal aircraft built by Percival. The first of five prototypes, TV163, took off from the Luton factory on 31 March 1946, flown by chief test pilot **Leonard Turnell Carruthers**.\n\n## Design\nEarly trials revealed lateral instability, inadequate rudder control and poor spin recovery. Long test campaigns with several tail configurations led to a modified fin, rudder and elevators and to upturned wingtips. The aircraft was a low-wing monoplane with a fixed tailwheel undercarriage, powered by a **de Havilland Gipsy Queen** engine. Its distinctive feature was a three-seat cabin: instructor and pupil side by side with dual controls, and a second pupil at the rear, without controls, who gained "air experience" and could talk to the other two. Night flying was taught in daylight, using amber screens in the canopy and special goggles.\n\n## Operational career\nEntering service in November 1947, the Prentice went first to the regular flying training schools, including the RAF College at Cranwell, where it replaced the last **Tiger Moths**, and then to the reserve schools. The RAF ordered 455, of which 95 were cancelled; Percival, busy with the Proctor and with the Merganser that became the Prince, subcontracted 125 to Blackburn at Brough. Cranwell replaced it with the **Chipmunk** in 1952, the other schools with the **Percival Provost** in late 1953. Two air signals schools kept it to train air signallers, until the middle of 1956 at Swanton Morley. Argentina bought 100 from September 1948; India received 20 Percival-built aircraft and 42 built under licence by Hindustan Aircraft; Lebanon took 3.\n\n## Place in history\nProduction reached 526 aircraft. In 1956 Aviation Traders, the company of **Freddie Laker**, bought 252 redundant aircraft: most were scrapped, but 28 were converted to a civil cabin with two seats and two jump seats and used for parachuting or pleasure flights. Several Prentices are preserved in museums in the United Kingdom, Argentina and India, and some still fly.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    NULL,
    '1946-03-31',
    '1947-11-01',
    275,
    813,
    (SELECT id FROM manufacturer WHERE code = 'HUN'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Percival Prentice'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Percival Prentice'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.53,
  wingspan          = 14.02,
  height            = 3.92,
  wing_area         = NULL,
  empty_weight      = 1311,
  mtow              = 1751,
  service_ceiling   = 5800,
  climb_rate        = 5.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'de Havilland Gipsy Queen 51 (296 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1947,
  production_end    = 1949,
  units_built       = 526,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 4,
  variants          = E'- **Prentice T.1** : version standard à trois places, moteur Gipsy Queen 32 de 251 ch, 463 exemplaires\n- **Prentice T.2** : moteur Gipsy Queen 51 suralimenté de 296 ch, un exemplaire\n- **Prentice T.3** : moteur Gipsy Queen 70-2 de 345 ch, 62 exemplaires',
  variants_en       = E'- **Prentice T.1**: standard three-seat version, 251 hp Gipsy Queen 32, 463 built\n- **Prentice T.2**: supercharged 296 hp Gipsy Queen 51, one built\n- **Prentice T.3**: 345 hp Gipsy Queen 70-2, 62 built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Percival_Prentice',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Percival_Prentice',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Percival Prentice';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Percival Prentice';
