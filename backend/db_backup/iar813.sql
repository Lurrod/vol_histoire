-- IAR-813
--
-- Photo : IAR 813.png
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:IAR_813.png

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
    'IAR-813',
    'IAR-813',
    'IAR-813',
    'IAR-813',
    'Biplace roumain côte à côte à verrière en bulle, né dans une usine de tracteurs de Brașov',
    'Romanian side-by-side two-seater with a bubble canopy, born in a Brașov tractor factory',
    '/assets/airplanes/iar-813.jpg',
    E'## Genèse\nAprès la guerre, l''ancienne usine d''aviation de l''**Industria Aeronautică Română** à Brașov est devenue Sovromtractor, une fabrique de tracteurs. Son équipe de conception, dirigée par **Radu Manicatide**, y fait voler en 1949 l''**IAR-811**, biplace d''entraînement entièrement en bois. Elle s''attaque aussitôt à un avion-école plus puissant de même formule, l''**IAR-813**.\n\n## Conception\nComme l''IAR-811, l''IAR-813 est un monoplan monomoteur à aile basse, où élève et instructeur sont assis côte à côte. Il s''en distingue par une verrière en bulle, un moteur plus puissant et une construction mixte : fuselage en tubes d''acier soudés, aile en bois, le tout recouvert de contreplaqué et de toile. Un quatre-cylindres en ligne inversé **Walter Minor 4-III** de 105 ch lui donne 192 km/h et 700 km de distance franchissable ; il décolle en 180 m et se pose en 150 m.\n\n## Carrière opérationnelle\nL''IAR-813 vole le 16 mars 1950 et obtient sa certification le 1er décembre suivant. Une première série de 50 appareils est construite pour l''armée de l''Air roumaine à partir de 1953, puis 30 autres sont livrés en 1954 et 1955 aux organisations civiles de vol sportif. L''avion reste en service militaire au moins jusqu''en 1955 ; en 1961, 24 des exemplaires civils sont reconvertis en avions sanitaires.\n\n## Place dans l''histoire\nAvec ses 80 exemplaires, l''IAR-813 témoigne d''une activité aéronautique maintenue à Brașov, dans une usine alors vouée aux tracteurs. Sa carrière militaire reste mal connue : ni la date de son retrait ni le détail de son emploi dans les écoles ne sont documentés.',
    E'## Genesis\nAfter the war the former **Industria Aeronautică Română** aircraft works at Brașov had become Sovromtractor, a tractor factory. Its design team, led by **Radu Manicatide**, flew the **IAR-811**, an all-wooden two-seat trainer, there in 1949. It immediately moved on to a more powerful trainer of similar layout, the **IAR-813**.\n\n## Design\nLike the IAR-811, the IAR-813 was a single-engined low-wing monoplane with student and instructor seated side by side. It differed in having a bubble canopy, a more powerful engine and mixed construction: a welded steel tube fuselage and a wooden wing, covered with plywood and fabric. A 105 hp **Walter Minor 4-III** inverted four-cylinder inline engine gave it 192 km/h and a range of 700 km; it took off in 180 m and landed in 150 m.\n\n## Operational career\nThe IAR-813 flew on 16 March 1950 and was certificated on 1 December that year. An initial batch of 50 aircraft was built for the Romanian Air Force from 1953, followed by 30 more delivered in 1954 and 1955 to civil sport flying organisations. The type remained in military use until at least 1955; in 1961, 24 of the civil aircraft were converted for air-ambulance duties.\n\n## Place in history\nWith 80 aircraft built, the IAR-813 shows aircraft work carrying on at Brașov, in a factory then devoted to tractors. Its military career remains poorly known: neither its retirement date nor the details of its use in the flying schools are documented.',
    (SELECT id FROM countries WHERE code = 'ROU'),
    '1949-01-01',
    '1950-03-16',
    '1953-01-01',
    192,
    700,
    (SELECT id FROM manufacturer WHERE code = 'IAR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAR-813'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAR-813'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.35,
  wingspan          = 10.0,
  height            = 2.25,
  wing_area         = 15.0,
  empty_weight      = 498,
  mtow              = 750,
  service_ceiling   = 5800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Walter Minor 4-III (105 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1953,
  production_end    = 1955,
  units_built       = 80,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **IAR-811** : prédécesseur entièrement en bois, premier vol en 1949\n- **IAR-813** : verrière en bulle, construction mixte et Walter Minor 4-III, premier vol le 16 mars 1950\n- **Série militaire** : 50 appareils pour l''armée de l''Air roumaine à partir de 1953\n- **Série civile** : 30 appareils pour le vol sportif en 1954 et 1955, dont 24 reconvertis en avions sanitaires en 1961',
  variants_en       = E'- **IAR-811**: all-wooden predecessor, first flight in 1949\n- **IAR-813**: bubble canopy, mixed construction and Walter Minor 4-III, first flight on 16 March 1950\n- **Military batch**: 50 aircraft for the Romanian Air Force from 1953\n- **Civil batch**: 30 aircraft for sport flying in 1954 and 1955, 24 of them converted to air ambulances in 1961',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/IAR_813',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'IAR-813';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAR-813';
