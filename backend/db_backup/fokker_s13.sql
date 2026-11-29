-- Fokker S.13 Universal Trainer
--
-- Photo : De Fokker S.13 tijdens de vlucht 2161 027418.jpg
--   licence CC BY-SA 4.0 — Collectie Van Beek
--   https://commons.wikimedia.org/wiki/File:De_Fokker_S.13_tijdens_de_vlucht_2161_027418.jpg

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
    'Fokker S.13',
    'Fokker S.13',
    'Fokker S.13 Universal Trainer',
    'Fokker S.13 Universal Trainer',
    'Bimoteur-école néerlandais évincé par des Beechcraft 18 fournis presque gratuitement par l''aide américaine',
    'Dutch twin-engined trainer pushed aside by Beechcraft 18s supplied almost free under US aid',
    '/assets/airplanes/fokker-s13.jpg',
    E'## Genèse\nAu lendemain de la Seconde Guerre mondiale, **Fokker** renaît avec l''aide du **Nederlands Instituut voor Vliegtuigontwikkeling** (NIV), l''institut néerlandais pour le développement aéronautique. Le constructeur s''attend à une forte demande d''avions d''entraînement et étudie toute une gamme de projets. L''un d''eux devient le **S.13 Universal Trainer**, pensé pour assurer dans un seul appareil la formation au vol sur multimoteur, à la navigation, au largage de parachutistes et à la radiotéléphonie.\n\n## Conception\nLe S.13 est un bimoteur animé par deux moteurs en étoile **Pratt & Whitney R-1340 Wasp** de 600 ch. Avec 19,2 m d''envergure et près de 5,8 t en charge, il accueille un équipage de sept personnes. Il atteint 335 km/h à 2 440 m, croise à 320 km/h et monte à 3 000 m en un peu plus de 9 minutes. Fokker envisage aussi un hydravion à flotteurs, le **S.13W**, aux dimensions légèrement différentes et aux performances moindres, ainsi qu''une version civile.\n\n## Essais\nLe prototype, immatriculé PH-NDW, vole pour la première fois en 1949. Facile à piloter et robuste, il réussit ses essais en vol, et les forces armées néerlandaises s''apprêtent à l''acheter. Mais peu avant la décision, elles reçoivent presque gratuitement des **Beechcraft Model 18** au titre du pacte d''assistance mutuelle de défense américain (MDAP). Aucun autre client ne se manifestant, Fokker met fin au programme. Le prototype vole toutefois en livrée militaire, sous le code D-101 : lors de l''inondation de février 1953, il effectue des missions de reconnaissance photographique depuis la base aéronavale de Valkenburg.\n\n## Place dans l''histoire\nL''unique S.13 est transféré au NIV en 1953, réimmatriculé PH-NEI en 1954, puis donné des années plus tard à la faculté aérospatiale de l''école technique de Delft. Il n''en subsiste que des fragments : le poste de pilotage est exposé au musée de l''aéronautique et de la guerre de l''aéroport de Texel, tandis que la section arrière, propriété de l''Aviodrome, n''est pas exposée. Fokker se montre plus heureux avec l''autre avion d''entraînement qu''il développe au même moment, le **Fokker S.14 Machtrainer** à réaction, en service dans l''armée de l''Air néerlandaise dès 1955.',
    E'## Genesis\nAfter the Second World War **Fokker** was revived with the help of the **Nederlands Instituut voor Vliegtuigontwikkeling** (NIV), the Dutch national institute for aircraft development. The company expected strong demand for training aircraft and worked out a whole range of designs. One of them became the **S.13 Universal Trainer**, meant to provide in a single aircraft multi-engine, navigation, paradropping and radiotelephony training.\n\n## Design\nThe S.13 was a twin powered by two 600 hp **Pratt & Whitney R-1340 Wasp** radial engines. With a 19.2 m wingspan and a loaded weight of nearly 5.8 tonnes, it carried a crew of seven. It reached 335 km/h at 2,440 m, cruised at 320 km/h and climbed to 3,000 m in just over 9 minutes. Fokker also envisaged a float-equipped version, the **S.13W**, with slightly different dimensions and lower performance, as well as a civil version.\n\n## Testing\nThe prototype, registered PH-NDW, made its maiden flight in 1949. Easy to handle and strong, it passed its flight tests successfully, and the Dutch armed forces intended to buy it. Shortly before the decision, however, they received Beechcraft Model 18s almost free of charge under the American Mutual Defense Assistance Pact (MDAP). With no other customer showing interest, Fokker terminated the programme. The prototype nevertheless flew in military livery as D-101: during the flood of February 1953 it was used for photoreconnaissance from naval air station Valkenburg.\n\n## Place in history\nThe sole S.13 was transferred to the NIV in 1953, re-registered PH-NEI in 1954 and donated years later to the aerospace faculty of the Delft technical university. Only fragments remain: the cockpit section is displayed at the Aeronautical & War Museum at Texel Airport, while the tail section, owned by the Aviodrome, is not on display. Fokker fared better with the other trainer it was developing at the same time, the jet-powered **Fokker S.14 Machtrainer**, which entered Dutch Air Force service in 1955.',
    (SELECT id FROM countries WHERE code = 'NLD'),
    NULL,
    '1949-01-01',
    NULL,
    335,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'FOK'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fokker S.13'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Fokker S.13'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.6,
  wingspan          = 19.2,
  height            = 5.5,
  wing_area         = 46.0,
  empty_weight      = 4185,
  mtow              = 5775,
  service_ceiling   = 6500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 7,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1340 Wasp S1H1-G (600 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **S.13 Universal Trainer** : prototype unique PH-NDW, premier vol en 1949\n- **D-101** : code militaire du prototype, reconnaissance photographique lors de l''inondation de février 1953\n- **PH-NEI** : immatriculation du prototype à partir de 1954, après son transfert au NIV\n- **S.13W** : version hydravion à flotteurs, restée à l''état de projet\n- **Version civile** : envisagée, jamais construite',
  variants_en       = E'- **S.13 Universal Trainer**: sole prototype PH-NDW, first flight in 1949\n- **D-101**: military code of the prototype, photoreconnaissance during the February 1953 flood\n- **PH-NEI**: registration of the prototype from 1954, after its transfer to the NIV\n- **S.13W**: float-equipped version, never built\n- **Civil version**: envisaged, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fokker_S-13',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Collectie Van Beek',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Fokker S.13';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fokker S.13';
