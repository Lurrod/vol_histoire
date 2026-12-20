-- Temco T-35 Buckaroo (TE-1)
--
-- Photo : Temco T-35 Buckaroo.jpg
--   licence CC BY 4.0 — Cchhey0
--   https://commons.wikimedia.org/wiki/File:Temco_T-35_Buckaroo.jpg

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
    'Temco T-35 Buckaroo',
    'Temco T-35 Buckaroo',
    'Temco T-35 Buckaroo (TE-1)',
    'Temco T-35 Buckaroo (TE-1)',
    'Un biplace d''entraînement à bas coût tiré du Swift, battu par le Mentor et vendu à l''Arabie saoudite',
    'A low-cost trainer derived from the Swift, beaten by the Mentor and sold to Saudi Arabia',
    '/assets/airplanes/temco-t35-buckaroo.jpg',
    E'## Genèse\nDébut 1948, le président de **Temco**, Robert McCulloch, reçoit une demande du gouvernement philippin, intéressé par une version à sièges en tandem du monoplan de tourisme **Swift**. Le premier **TE-1A** est une modification du Swift GC-1B, construite à la main d''après des plans sommaires : sa différence la plus visible est l''étroit pare-brise et la verrière en deux parties, avec une bulle fixe à l''arrière. Terminé fin 1948, il reçoit après ses premiers essais un moteur **Continental** de 145 ch à la place du 125 ch d''origine. Temco le conçoit comme un entraîneur extrêmement bon marché, pour les marchés civil et militaire.\n\n## Conception\nDébut 1949, l''US Air Force annonce un concours pour un nouvel entraîneur primaire et basique. Temco construit deux prototypes de plus, et les trois avions reçoivent la désignation **YT-35**. Face au **Fairchild XNQ-1 / T-31** et au **Beechcraft Model 45**, le TE-1A termine loin troisième le 24 février 1949, le Beech l''emportant par quatre voix contre une ; les coupes de budget annulent le programme dans l''année. Temco redessine alors l''avion : fuselage allongé de 8 cm, empennage horizontal relevé de 23 cm, nouveau train, voilure renforcée pour 9 g et circuit électrique de 24 V.\n\n## Essais\nLe concours de l''Air Force est rouvert en 1950, et un moteur **Franklin** de 165 ch est monté : la version devient le TE-1B, baptisé « Buckaroo ». En juillet 1950, les trois YT-35 arrivent à Randolph AFB pour concourir avec les YT-34 Mentor, Fairchild T-31, Boulton Paul Balliol et de Havilland Canada Chipmunk. La guerre de Corée perturbe l''évaluation ; au bout de dix mois d''essais, les avions sont révisés chez Temco en juillet 1951, affectés à Goodfellow AFB, puis vendus comme surplus.\n\n## Place dans l''histoire\nFaute de commande américaine, Temco se tourne vers l''étranger, avec peu de succès : un TE-1A pour l''Armée de l''air israélienne, qui le retire fin 1950 ou début 1951 après l''avoir comparé au Fokker Instructor et au Chipmunk, un pour la Grèce, un pour l''Italie. Les dix **T-35A** de la version Franklin vont à l''Arabie saoudite par le programme d''aide militaire américain, avec deux mitrailleuses de 7,62 mm dans les ailes et des rampes pour dix roquettes de 70 mm. Un T-35A est exposé à Riyad ; cinq Buckaroo sont immatriculés aux États-Unis.',
    E'## Genesis\nIn early 1948 Temco''s president, Robert McCulloch, received an inquiry from the Philippine government, interested in a tandem-seat version of the **Swift** light aircraft. The first **TE-1A** was a modification of the Swift GC-1B, hand-built to rough layout drawings: the most visible difference was a narrow windscreen and a two-piece canopy with a fixed bubble at the rear. Completed late in 1948, it received a 145 hp **Continental** engine in place of the original 125 hp after its first tests. Temco conceived it as an extremely low-cost trainer for the civil and military markets.\n\n## Design\nIn early 1949 the US Air Force announced a competition for a new primary and basic trainer. Temco built two more prototypes, and the three aircraft were designated **YT-35**. Up against the **Fairchild XNQ-1 / T-31** and the **Beechcraft Model 45**, the TE-1A finished a distant third on 24 February 1949, the Beech winning by four votes to one; budget cuts cancelled the programme that year. Temco then redesigned the aircraft: fuselage lengthened by 8 cm, horizontal tail raised by 23 cm, new landing gear, wing strengthened for 9 g and a 24-volt electrical system.\n\n## Testing\nThe Air Force competition was revived in 1950, and a 165 hp **Franklin** engine was fitted: the version became the TE-1B, named "Buckaroo". In July 1950 the three YT-35s arrived at Randolph AFB to compete with the YT-34 Mentor, the Fairchild T-31, the Boulton Paul Balliol and the de Havilland Canada Chipmunk. The Korean War disrupted the evaluation; after ten months of testing the aircraft were overhauled at Temco in July 1951, assigned to Goodfellow AFB, then sold as surplus.\n\n## Place in history\nWith no American order, Temco turned abroad, with little success: one TE-1A for the Israeli Air Force, which retired it in late 1950 or early 1951 after comparing it with the Fokker Instructor and the Chipmunk, one for Greece, one for Italy. The ten **T-35As** of the Franklin version went to Saudi Arabia through the US military aid programme, with two 7.62 mm machine guns in the wings and racks for ten 70 mm rockets. One T-35A is on display in Riyadh; five Buckaroos are registered in the United States.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1948-01-01',
    '1948-12-01',
    NULL,
    251,
    882,
    (SELECT id FROM manufacturer WHERE code = 'TEM'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Temco T-35 Buckaroo'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.6,
  wingspan          = 8.94,
  height            = 1.87,
  wing_area         = 12.4,
  empty_weight      = 590,
  mtow              = 871,
  service_ceiling   = 5200,
  climb_rate        = 5.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Franklin 6A4-165-B3 (165 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 16,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 5,
  variants          = E'- **TE-1A** : version de prototype et d''exportation, six construits dont les trois YT-35\n- **YT-35** : trois TE-1A évalués par l''US Air Force\n- **TE-1B** : version à moteur 165 ch de l''US Air Force\n- **T-35A** : dix TE-1B livrés à l''Arabie saoudite par l''aide militaire américaine',
  variants_en       = E'- **TE-1A**: prototype and export version, six built including the three YT-35s\n- **YT-35**: three TE-1As evaluated by the US Air Force\n- **TE-1B**: 165 hp version for the US Air Force\n- **T-35A**: ten TE-1Bs delivered to Saudi Arabia through US military aid',

  -- Strate 4 : qualitatif
  nickname          = 'Buckaroo',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Temco_T-35_Buckaroo',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Cchhey0',
  image_licence     = 'CC BY 4.0'
WHERE name = 'Temco T-35 Buckaroo';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Temco T-35 Buckaroo';
