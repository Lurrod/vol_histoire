-- Boeing T-43A (737-200)
--
-- Photo : Boeing T-43A Gator 71-1403 (16138398110).jpg
--   licence CC BY 2.0 — Clemens Vasters from Viersen, Germany, Germany
--   https://commons.wikimedia.org/wiki/File:Boeing_T-43A_Gator_71-1403_(16138398110).jpg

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
    'Boeing T-43',
    'Boeing T-43',
    'Boeing T-43A (737-200)',
    'Boeing T-43A (737-200)',
    'Le Boeing 737 transformé en salle de classe volante pour former les navigateurs de l''US Air Force, de 1973 à 2010',
    'The Boeing 737 turned into a flying classroom to train US Air Force navigators, from 1973 to 2010',
    '/assets/airplanes/boeing-t43.jpg',
    E'## Genèse\nLe 27 mai 1971, l''US Air Force commande dix-neuf **T-43**, des **Boeing 737-200** modifiés, pour remplacer ses vieux **Convair T-29**, des avions à hélices dérivés du **C-131 Samaritan**, dans la formation des navigateurs. Le programme s''appelle Undergraduate Navigator Training System, et la solution de Boeing est préférée à un projet dérivé du Douglas DC-9. Partir d''un avion de ligne de série plutôt que d''un avion d''entraînement militaire réduit les coûts et facilite le pilotage.\n\n## Conception\nLe T-43A se distingue du 737 civil par davantage d''antennes, moins de hublots et l''absence de deux portes de cabine. À l''intérieur, la cabine accueille douze postes d''élèves navigateurs et six d''instructeurs, avec un équipement proche de celui des avions opérationnels de la période : radars de recherche et météo, VOR, TACAN, LORAN-C, centrale à inertie, radioaltimètre et moyens de communication. Cinq postes à sextant périscopique permettent d''enseigner la navigation astronomique, abandonnée avec l''arrivée du GPS. Il est propulsé par deux turboréacteurs Pratt & Whitney JT8D-9.\n\n## Carrière opérationnelle\nLe premier vol a lieu le 10 mars 1973, et les appareils sont livrés de septembre 1973 à juillet 1974, surtout à la base de Mather, en Californie, puis à Randolph, au Texas, après la fermeture de Mather en 1993. À partir de 1976, la Navy y forme aussi ses officiers navigants destinés aux **P-3 Orion** et aux **C-130**. Surnommé « Gator » et « Flying Classroom », le T-43A ne perd aucun appareil en service d''entraînement. Plusieurs sont convertis en **CT-43A** de transport de commandement ; l''un d''eux, affecté à Ramstein, s''écrase en Croatie en 1996 avec le secrétaire américain au Commerce Ron Brown et trente-quatre autres personnes, sans survivants, à la suite d''une erreur de pilotage. Un autre devient l''**NT-43A**, banc d''essai radar utilisé pour mesurer les propriétés des avions furtifs.\n\n## Place dans l''histoire\nLe dernier vol d''entraînement a lieu à Randolph le 17 septembre 2010, après trente-sept ans de service. La formation passe alors à des **T-6 Texan II** et **T-1 Jayhawk**. Les sources divergent sur le nombre exact de cellules, dix-neuf T-43A livrés à l''Air Training Command plus deux appareils de la Garde nationale du Colorado, au service des cadets de l''Académie. Le T-43 est resté un classique discret : un avion de ligne dont toute la valeur tenait à l''intérieur de la cabine.',
    E'## Genesis\nOn 27 May 1971 the US Air Force ordered nineteen **T-43s**, modified **Boeing 737-200s**, to replace its ageing **Convair T-29s**, propeller aircraft derived from the **C-131 Samaritan**, in navigator training. The programme was the Undergraduate Navigator Training System, and Boeing''s solution was preferred to a Douglas DC-9 based design. Starting from a production airliner rather than a purpose-built military trainer cut costs and made it easier to fly.\n\n## Design\nThe T-43A differs from the civil 737 by having more antennas, fewer windows and no left rear or right forward cabin doors. Inside, the cabin holds twelve student navigator stations and six instructor stations, with equipment close to that of operational aircraft of the period: search and weather radar, VOR, TACAN, LORAN-C, an inertial navigation system, a radar altimeter and communications gear. Five periscopic sextant stations were used to teach celestial navigation, dropped with the arrival of GPS. It is powered by two Pratt & Whitney JT8D-9 turbofans.\n\n## Operational career\nThe first flight took place on 10 March 1973 and the aircraft were delivered from September 1973 to July 1974, mostly at Mather Air Force Base, California, then at Randolph, Texas, after Mather closed in 1993. From 1976 the Navy also trained its naval flight officers for the **P-3 Orion** and the **C-130** on them. Nicknamed ''Gator'' and ''Flying Classroom'', the T-43A lost no aircraft in training service. Several were converted into **CT-43A** staff transports; one of them, assigned to Ramstein, crashed in Croatia in 1996 carrying US Secretary of Commerce Ron Brown and thirty-four others, with no survivors, as a result of pilot error. Another became the **NT-43A**, a radar test bed used to measure the properties of stealth aircraft.\n\n## Place in history\nThe last training flight took place at Randolph on 17 September 2010, after thirty-seven years of service. Training then passed to **T-6 Texan II** and **T-1 Jayhawk** aircraft. Sources differ on the exact number of airframes: nineteen T-43As delivered to Air Training Command plus two aircraft of the Colorado Air National Guard, serving Academy cadets. The T-43 remained a quiet classic: an airliner whose whole value lay inside the cabin.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1971-05-27',
    '1973-03-10',
    '1973-09-01',
    943,
    4800,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing T-43'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing T-43'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 30.5,
  wingspan          = 28.35,
  height            = 11.3,
  wing_area         = 91.0,
  empty_weight      = 27311,
  mtow              = 52163,
  service_ceiling   = NULL,
  climb_rate        = 19.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney JT8D-9A',
  engine_count      = 2,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 64.4,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1973,
  production_end    = 1974,
  units_built       = 19,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **T-43A** : Boeing 737-253 à deux JT8D-9, douze postes d''élèves et six d''instructeurs, 19 exemplaires\n- **CT-43A** : T-43A convertis en transports de commandement, six au total\n- **NT-43A** : un T-43A (73-1155) converti en banc d''essai radar pour mesurer la signature des avions furtifs',
  variants_en       = E'- **T-43A**: Boeing 737-253 with two JT8D-9s, twelve student and six instructor stations, 19 built\n- **CT-43A**: T-43As converted into staff transports, six in all\n- **NT-43A**: one T-43A (73-1155) converted into a radar test bed to measure the signature of stealth aircraft',

  -- Strate 4 : qualitatif
  nickname          = 'Gator',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Boeing_T-43',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_T-43',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Clemens Vasters',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Boeing T-43';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Boeing T-43';
