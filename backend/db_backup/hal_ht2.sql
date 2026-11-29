-- Hindustan Aeronautics HT-2
--
-- Photo : Hindustan Aeronautics Limited HT-2 aircraft.jpg
--   licence CC BY-SA 4.0 — Akshay Daniel
--   https://commons.wikimedia.org/wiki/File:Hindustan_Aeronautics_Limited_HT-2_aircraft.jpg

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
    'HAL HT-2',
    'HAL HT-2',
    'Hindustan Aeronautics HT-2',
    'Hindustan Aeronautics HT-2',
    'Le premier avion conçu par HAL à entrer en série, école de base des pilotes indiens pendant près de quarante ans',
    'HAL''s first design to enter production, the primary school of Indian pilots for nearly forty years',
    '/assets/airplanes/hal-ht2.jpg',
    E'## Genèse\nAu début des années 1950, l''**Indian Air Force** et l''**Indian Navy** forment leurs pilotes sur le **de Havilland Tiger Moth**. **Hindustan Aeronautics Limited** confie à son centre de recherche et développement, l''Aircraft Research & Development Center, l''étude d''un remplaçant : un biplace d''entraînement primaire conçu et construit en Inde. Le prototype du **HT-2** effectue son premier vol le 5 août 1951, ce qui lui vaut d''être présenté comme le premier avion à moteur conçu dans le pays.\n\n## Conception\nLe HT-2 est un monoplan à aile basse cantilever, au train classique fixe à roulette de queue. Ses deux postes en tandem, sous verrière fermée, disposent de doubles commandes, si bien que l''instructeur peut reprendre la main à tout moment. Un moteur **Cirrus Major III** de 155 ch, quatre cylindres en ligne inversés refroidis par air, lui donne 210 km/h en pointe et 185 km/h en croisière, pour un décrochage à 84 km/h. Long de 7,53 m pour 10,72 m d''envergure, il pèse 699 kg à vide et 1 016 kg en charge ; ses 117 litres d''essence lui offrent 3 h 30 d''autonomie et 560 km de distance franchissable, et il monte à 4,1 m/s jusqu''à 4 400 m.\n\n## Carrière opérationnelle\nEn 1953, le HT-2 devient la première conception de la société à entrer en production. Il remplace le Tiger Moth dans les écoles de l''armée de l''air et de la marine indiennes, qui y font voler leurs élèves pendant des décennies ; 172 exemplaires sont construits au total. Le Ghana en reçoit douze, qui servent dans sa force aérienne de 1959 à 1974. Hors du monde militaire, le HT-2 équipe aussi des écoles de pilotage indiennes, avant que les forces armées ne le retirent en 1990.\n\n## Place dans l''histoire\nContemporain du **DHC-1 Chipmunk**, auquel il ressemble par la formule, le HT-2 a donné à HAL sa première série, un client à l''exportation et près de quarante ans de service dans les écoles du pays. Il prouve qu''une industrie aéronautique indienne peut concevoir, produire et soutenir un avion militaire de bout en bout. Un exemplaire remis en état de vol par l''IAF vole aujourd''hui au sein de son escadrille historique, la **Heritage Squadron**.',
    E'## Genesis\nIn the early 1950s the **Indian Air Force** and the **Indian Navy** trained their pilots on the **de Havilland Tiger Moth**. **Hindustan Aeronautics Limited** gave its research and development centre, the Aircraft Research & Development Center, the task of designing a replacement: a two-seat primary trainer designed and built in India. The **HT-2** prototype made its first flight on 5 August 1951, which has earned it the description of the first powered aircraft designed in the country.\n\n## Design\nThe HT-2 is a cantilever low-wing monoplane with a fixed tailwheel undercarriage. Its two tandem seats, under an enclosed canopy, have dual controls, so the instructor can take over at any moment. A 155 hp **Cirrus Major III**, an air-cooled inverted four-cylinder inline engine, gives it 210 km/h at full speed and 185 km/h in cruise, with a stall at 84 km/h. At 7.53 m long with a 10.72 m span, it weighs 699 kg empty and 1,016 kg loaded; its 117 litres of fuel give it an endurance of 3 hours 30 minutes and a range of 560 km, and it climbs at 4.1 m/s up to 4,400 m.\n\n## Operational career\nIn 1953 the HT-2 became the company''s first design to enter production. It replaced the Tiger Moth in the schools of the Indian Air Force and Navy, which flew their students on it for decades; 172 were built in all. Ghana received twelve, which served with its air force from 1959 to 1974. Outside military service the HT-2 also equipped Indian flying schools, before the armed forces retired it in 1990.\n\n## Place in history\nA contemporary of the **DHC-1 Chipmunk**, which it resembles in layout, the HT-2 gave HAL its first production run, an export customer and nearly forty years of service in the country''s schools. It showed that an Indian aircraft industry could design, build and support a military aircraft from start to finish. One example restored to flying condition by the IAF now flies with its historic flight, the **Heritage Squadron**.',
    (SELECT id FROM countries WHERE code = 'IND'),
    NULL,
    '1951-08-05',
    '1953-01-01',
    210,
    560,
    (SELECT id FROM manufacturer WHERE code = 'HAL'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'HAL HT-2'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.53,
  wingspan          = 10.72,
  height            = 2.74,
  wing_area         = 16.0,
  empty_weight      = 699,
  mtow              = 1016,
  service_ceiling   = 4400,
  climb_rate        = 4.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Cirrus Major III (155 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1953,
  production_end    = NULL,
  units_built       = 172,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Prototype HT-2** : premier vol le 5 août 1951, conçu par l''Aircraft Research & Development Center de HAL\n- **HT-2 de série** : 172 exemplaires produits à partir de 1953 pour l''armée de l''air et la marine indiennes\n- **HT-2 ghanéens** : douze appareils livrés, en service de 1959 à 1974\n- **HT-2 civils** : appareils des écoles de pilotage indiennes\n- **Heritage Squadron** : un exemplaire remis en état de vol par l''IAF',
  variants_en       = E'- **HT-2 prototype**: first flight on 5 August 1951, designed by HAL''s Aircraft Research & Development Center\n- **Production HT-2**: 172 built from 1953 for the Indian Air Force and Navy\n- **Ghanaian HT-2s**: twelve aircraft delivered, in service from 1959 to 1974\n- **Civil HT-2s**: aircraft of Indian flying schools\n- **Heritage Squadron**: one example restored to flying condition by the IAF',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/HAL_HT-2',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Akshay Daniel',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'HAL HT-2';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'HAL HT-2';
