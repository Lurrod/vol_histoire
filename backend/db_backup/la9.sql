-- Lavotchkine La-9
--
-- Photo : LavochkinLa-9.jpg
--   licence CC BY 2.5 — The original uploader was Mpj17 at English Wikipedia.
--   https://commons.wikimedia.org/wiki/File:LavochkinLa-9.jpg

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
    'La-9',
    'La-9',
    'Lavotchkine La-9',
    'Lavochkin La-9',
    'Chasseur à pistons tout en métal et à aile laminaire, l''un des derniers avant l''ère du réacteur',
    'All-metal, laminar-wing piston fighter, one of the last before the jet age took over',
    '/assets/airplanes/lavochkin-la9.jpg',
    E'## Genèse\nÀ la fin de la Seconde Guerre mondiale, le bureau d''études **Lavotchkine** poursuit le développement de ses chasseurs à moteur en étoile, alors que le réacteur n''est pas encore prêt à les remplacer. Le La-9 prolonge le prototype **La-126** ; son premier exemplaire, désigné **La-130**, est achevé en 1946. Malgré une silhouette proche de celle du célèbre **La-7**, la parenté n''est qu''apparente : l''avion est entièrement repensé. Il entre en production en août 1946, sous la désignation officielle La-9.\n\n## Conception\nLe bois disparaît de la cellule, désormais entièrement métallique, et l''aile adopte un profil laminaire du TsAGI. Le poids ainsi gagné permet d''emporter bien plus de carburant, avec une autonomie de 1 735 km, et de porter l''armement à quatre canons **NS-23** de 23 mm, à 75 obus chacun. Le moteur en étoile **Chvetsov ASh-82FN** de 1 850 ch, à injection et compresseur à deux vitesses, entraîne une hélice tripale et pousse l''avion à 690 km/h en altitude. En combat simulé, le La-130 fait jeu égal avec le La-7 mais se montre inférieur au **Yak-3** en virage.\n\n## Carrière opérationnelle\nEntre 1946 et 1948, 1 559 exemplaires sortent d''usine pour l''aviation soviétique et la défense aérienne du territoire. Le bureau tente aussi de doper l''avion par la réaction : en 1947-1948, le La-9RD reçoit sous chaque aile un pulsoréacteur RD-13, le moteur du V-1, qui lui fait gagner 70 km/h au prix d''un vacarme et de vibrations considérables ; peu fiable et dégradant la tenue en vol, le dispositif est abandonné, non sans quelques passages remarqués en meeting. La version biplace La-9UTI forme les pilotes. À l''export, la Chine importe 129 La-9 en 1950 et retire ses cinq derniers en 1959 ; la Roumanie en reçoit dix la même année, la police populaire est-allemande en utilise cinq de 1952 à 1956, et la Corée du Nord en met aussi en œuvre.\n\n## Place dans l''histoire\nBaptisé *Fritz* par l''OTAN, le La-9 compte parmi les derniers chasseurs à pistons produits avant la généralisation du réacteur. Sa version à long rayon d''action, le La-9M, devient le **La-11**, qui lui succède. Des exemplaires sont exposés à Pékin, à Datangshan, à Pyongyang et à Bucarest ; le « 28 », restauré en Nouvelle-Zélande entre 2001 et 2003, est maintenu en état de vol par un musée américain sous l''immatriculation N415ML.',
    E'## Genesis\nAt the end of the Second World War the **Lavochkin** design bureau kept developing its radial-engined fighters, as the jet engine was not yet ready to replace them. The La-9 extended the **La-126** prototype; its first example, designated **La-130**, was completed in 1946. Despite an outline close to that of the famous **La-7**, the resemblance was only superficial: the aircraft had been entirely redesigned. It entered production in August 1946 under the official designation La-9.\n\n## Design\nWood disappeared from the now all-metal airframe, and the wing used a TsAGI laminar-flow aerofoil. The weight saved allowed far more fuel, giving a range of 1,735 km, and an armament of four 23 mm **NS-23** cannon with 75 rounds each. The **Shvetsov ASh-82FN** radial of 1,380 kW, with fuel injection and a two-speed supercharger, drove a three-bladed propeller and took the aircraft to 690 km/h at altitude. In mock combat the La-130 proved evenly matched with the La-7 but inferior to the **Yak-3** in horizontal manoeuvres.\n\n## Operational career\nBetween 1946 and 1948, 1,559 were built for the Soviet Air Force and Air Defence Forces. The bureau also tried to boost the aircraft with jet power: in 1947-1948 the La-9RD carried an RD-13 pulsejet, the V-1''s engine, under each wing, gaining 70 km/h at the cost of tremendous noise and vibration; unreliable and harmful to handling, the scheme was abandoned, though not before some memorable airshow passes. The two-seat La-9UTI trained pilots. Abroad, China imported 129 La-9s in 1950 and retired its last five in 1959; Romania received ten the same year, the East German People''s Police operated five from 1952 to 1956, and North Korea also flew the type.\n\n## Place in history\nGiven the NATO name *Fritz*, the La-9 was one of the last piston-engined fighters produced before the jet became the norm. Its long-range version, the La-9M, became the **La-11**, which succeeded it. Examples are displayed in Beijing, Datangshan, Pyongyang and Bucharest; ''28'', restored in New Zealand between 2001 and 2003, is kept airworthy by an American museum as N415ML.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    '1946-01-01',
    '1946-08-01',
    690,
    1735,
    (SELECT id FROM manufacturer WHERE code = 'LAV'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'La-9'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'La-9'), (SELECT id FROM armement WHERE name = 'NS-23'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'La-9'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.63,
  wingspan          = 9.8,
  height            = 3.56,
  wing_area         = 17.6,
  empty_weight      = 2638,
  mtow              = 3676,
  service_ceiling   = 10800,
  climb_rate        = 17.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Chvetsov ASh-82FN (1 850 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1946,
  production_end    = 1948,
  units_built       = 1559,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 5,
  variants          = E'- **La-130** : premier prototype, achevé en 1946\n- **La-9** : chasseur de série à quatre canons NS-23, 1 559 exemplaires de 1946 à 1948\n- **La-9UTI** : biplace d''entraînement construit à Oulan-Oude, armé d''une mitrailleuse UBS de 12,7 mm ou d''un canon NS-23\n- **La-9RD** : deux pulsoréacteurs RD-13 sous les ailes, essayé en 1947-1948\n- **La-132 et La-138** : prototypes à moteur M-93 puis ASh-82M, et à deux statoréacteurs PVRD-450\n- **La-9M (La-134)** : chasseur à long rayon d''action, devenu le La-11',
  variants_en       = E'- **La-130**: first prototype, completed in 1946\n- **La-9**: production fighter with four NS-23 cannon, 1,559 built from 1946 to 1948\n- **La-9UTI**: two-seat trainer built at Ulan-Ude, armed with a 12.7 mm UBS machine gun or one NS-23 cannon\n- **La-9RD**: two RD-13 pulsejets under the wings, tested in 1947-1948\n- **La-132 and La-138**: prototypes with an M-93 then ASh-82M engine, and with two PVRD-450 ramjets\n- **La-9M (La-134)**: long-range fighter, which became the La-11',

  -- Strate 4 : qualitatif
  nickname          = 'Fritz',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lavotchkine_La-9',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lavochkin_La-9',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Mpj17',
  image_licence     = 'CC BY 2.5'
WHERE name = 'La-9';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'La-9';
