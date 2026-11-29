-- Hawker P.1052
--
-- Photo : Hawker P1052 landing on HMS Eagle (R05) 1952.jpg
--   licence Public domain — Royal Navy official photographer
--   https://commons.wikimedia.org/wiki/File:Hawker_P1052_landing_on_HMS_Eagle_(R05)_1952.jpg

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
    'Hawker P.1052',
    'Hawker P.1052',
    'Hawker P.1052',
    'Hawker P.1052',
    'Cousin à ailes en flèche du Sea Hawk, qui prépara Hawker au Hunter et apponta sur le HMS Eagle',
    'Swept-wing cousin of the Sea Hawk that paved the way to the Hunter and landed on HMS Eagle',
    '/assets/airplanes/hawker-p1052.jpg',
    E'## Genèse\nEn 1945, le bureau d''études de **Hawker** étudie une version à ailes en flèche du **P.1040**, le chasseur à réaction qui deviendra le **Sea Hawk**. Le ministère de l''Approvisionnement ne s''y intéresse qu''au printemps 1946, avec la spécification E.38/46 consacrée à l''étude aérodynamique des ailes en flèche. Un contrat pour deux prototypes est signé en mai 1947 : le P.1052 sera un avion de recherche, sans vocation à entrer en production.\n\n## Conception\nL''innovation principale tient dans l''aile, en flèche de 35°, mise au point avec le **Royal Aircraft Establishment** de Farnborough. Le reste reprend largement le P.1040, à commencer par son réacteur centrifuge **Rolls-Royce Nene** de 22 kN. L''empennage horizontal est raccourci, par la suppression des extrémités arrondies du P.1040, et son incidence devient réglable pour corriger l''équilibre aux vitesses plus élevées attendues. Le premier prototype, VX272, est prêt pour l''exposition statique du salon de Farnborough en 1948, mais l''autorisation est refusée au nom du secret.\n\n## Essais\nVX272 vole le 19 novembre 1948, suivi de VX279 le 13 avril 1949. Après des essais sur une troisième cellule non volante, VX272 reçoit des ailes et un fuselage renforcés, tandis que VX279, profondément reconstruit en 1950 avec une tuyère unique et des empennages en flèche, prend la désignation de **Hawker P.1081**. Doté d''une crosse d''appontage et du train à long débattement du Sea Hawk, VX272 effectue en mai 1952 des essais de décollage et d''appontage sur le porte-avions **HMS Eagle**. Équipé en juin 1952 d''un empennage en flèche à incidence variable, il atteint Mach 0,87 en altitude lors d''essais à grande vitesse avec le RAE, jusqu''à un atterrissage forcé qui le retire du service en septembre 1953.\n\n## Place dans l''histoire\nHawker reporte ensuite ses recherches sur le **P.1067**, futur **Hawker Hunter**, et aucun autre P.1052 n''est construit. Avec le recul, l''appareil apparaît comme une étape de transition entre le Sea Hawk, à aile droite et réacteur centrifuge, et le Hunter, à aile en flèche et réacteur axial. Une variante dotée d''un moteur-fusée d''appoint **Armstrong Siddeley Snarler**, le P.1078, reste à l''état d''étude. Le premier prototype, VX272, est aujourd''hui exposé au **Fleet Air Arm Museum** de Yeovilton.',
    E'## Genesis\nIn 1945 the **Hawker** design team studied a swept-wing version of the **P.1040**, the jet fighter that would become the **Sea Hawk**. The Ministry of Supply only showed interest in spring 1946, with specification E.38/46 for aerodynamic studies of swept wings. A contract for two prototypes followed in May 1947: the P.1052 would be a research aircraft, with no production in view.\n\n## Design\nThe main innovation lay in the wing, swept at 35° and developed with the **Royal Aircraft Establishment** at Farnborough. The rest largely came from the P.1040, starting with its 22 kN **Rolls-Royce Nene** centrifugal engine. The tailplane was cropped, by removing the P.1040''s rounded tips, and made adjustable in incidence to change trim at the higher speeds expected. The first prototype, VX272, was ready for static display at the 1948 Farnborough show, but permission was withheld on grounds of secrecy.\n\n## Testing\nVX272 flew on 19 November 1948, followed by VX279 on 13 April 1949. After tests on a third, non-flying airframe, VX272 had its wings and fuselage strengthened, while VX279, extensively rebuilt in 1950 with a single jet outlet and swept tail surfaces, was redesignated **Hawker P.1081**. Fitted with an arrester hook and the long-stroke undercarriage of the Sea Hawk, VX272 carried out take-off and landing trials aboard the carrier **HMS Eagle** in May 1952. Given a variable-incidence swept tailplane in June 1952, it reached Mach 0.87 at altitude during high-speed trials with the RAE, until a forced landing removed it from service in September 1953.\n\n## Place in history\nHawker then shifted its research to the **P.1067**, the future **Hawker Hunter**, and no further P.1052 was built. In hindsight the aircraft stands as a transitional step between the Sea Hawk, with its straight wing and centrifugal engine, and the Hunter, with its swept wing and axial engine. A variant with an **Armstrong Siddeley Snarler** booster rocket, the P.1078, remained a design study. The first prototype, VX272, is now displayed at the **Fleet Air Arm Museum** at Yeovilton.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1945-01-01',
    '1948-11-19',
    NULL,
    1065,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'HAW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Hawker P.1052'), (SELECT id FROM tech WHERE name = 'Aile en flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Hawker P.1052'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.07,
  wingspan          = 9.6,
  height            = 3.2,
  wing_area         = 24.0,
  empty_weight      = 4286,
  mtow              = 6118,
  service_ceiling   = 13868,
  climb_rate        = 19.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Nene RN.2',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 22.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **VX272** : premier prototype, premier vol le 19 novembre 1948, essais sur le HMS Eagle en 1952, exposé à Yeovilton\n- **VX279** : second prototype, premier vol le 13 avril 1949, doté d''un empennage à incidence variable\n- **P.1081** : VX279 reconstruit en 1950 avec une tuyère unique et des empennages en flèche\n- **P.1078** : variante étudiée avec moteur-fusée d''appoint Snarler, jamais construite',
  variants_en       = E'- **VX272**: first prototype, first flight on 19 November 1948, HMS Eagle trials in 1952, displayed at Yeovilton\n- **VX279**: second prototype, first flight on 13 April 1949, fitted with a variable-incidence tailplane\n- **P.1081**: VX279 rebuilt in 1950 with a single jet outlet and swept tail surfaces\n- **P.1078**: studied variant with a Snarler booster rocket, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Hawker_P.1052',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Royal Navy',
  image_licence     = 'Public domain'
WHERE name = 'Hawker P.1052';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Hawker P.1052';
