-- Leduc 0.22
--
-- Photo : Leduc 022 Turbojet Ramjet Prototype (11729000916).jpg
--   licence CC BY 2.0 — Clemens Vasters from Viersen, Germany, Germany
--   https://commons.wikimedia.org/wiki/File:Leduc_022_Turbojet_Ramjet_Prototype_(11729000916).jpg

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
    'Leduc 022',
    'Leduc 022',
    'Leduc 0.22',
    'Leduc 0.22',
    'L''intercepteur à statoréacteur qui décollait seul et atteignit Mach 1,15 avant d''être abandonné',
    'The ramjet interceptor that could take off on its own and reached Mach 1.15 before cancellation',
    '/assets/airplanes/leduc-022.jpg',
    E'## Genèse\n**René Leduc** travaille sur le statoréacteur depuis 1938 et a fait voler dans les années 1950 les **Leduc 0.10** et **0.21**, des avions expérimentaux qu''un avion porteur devait hisser en altitude, car un statoréacteur ne pousse pas à l''arrêt. En 1953, l''armée de l''air demande un intercepteur à hautes performances capable de détruire toute menace aérienne après avoir décollé d''une piste en herbe de 940 m. Elle commande à Leduc deux prototypes du 022S, en concurrence avec les **Nord Gerfaut** et **Griffon**.\n\n## Conception\nL''avion garde le gros fuselage en tonneau à double paroi des Leduc : l''air entre par six conduits autour de la pointe avant, et le carburant injecté dans l''espace creux est allumé par les gaz d''une turbine **Turbomeca Artouste**. Le statoréacteur devait pousser 160 kN et emmener l''avion à 25 000 m en sept minutes. Nouveautés : une aile en flèche de 30°, un train tricycle et, pour la première fois chez Leduc, un **turboréacteur coaxial** qui permet de décoller sans aide. Le Turbomeca Ossau de 15 kN prévu cède la place en cours de construction à un **SNECMA Atar 101D-3** de 31,3 kN, d''où la désignation 022. La pointe vitrée forme une capsule d''évacuation ; l''armement prévu compte deux missiles **Nord AA.20** et 40 roquettes.\n\n## Essais\nLe 022 vole le 26 décembre 1956 sur son seul turboréacteur ; le statoréacteur est allumé pour la première fois au 34e vol, le 18 mai 1957. Le 21 décembre 1957, l''avion atteint Mach 1,15, puis il est endommagé peu après par un incendie au décollage. La construction du second prototype a été arrêtée en octobre, et le contrat d''essais est résilié le 13 février 1958, après 141 vols : la guerre d''Algérie absorbe une part croissante du budget militaire, et l''armée de l''air retient pour ce besoin le **Mirage III**, plus classique.\n\n## Place dans l''histoire\nLe 022 est l''aboutissement de vingt ans de travaux sur le statoréacteur : conçu pour le combat et, contrairement à ses prédécesseurs, capable de décoller par ses propres moyens, il est aussi le dernier avion de Leduc, dont l''annulation clôt les activités aéronautiques. Le second prototype, qui n''a jamais volé, a été donné en 1979 par la famille Leduc au **musée de l''Air et de l''Espace** du Bourget, où il est exposé.',
    E'## Genesis\n**René Leduc** had been working on the ramjet since 1938 and during the 1950s flew the **Leduc 0.10** and **0.21**, experimental aircraft that a mother aircraft had to carry to altitude, because a ramjet produces no thrust while stationary. In 1953 the French Air Force called for a high-performance interceptor able to destroy any aerial threat after taking off from a 940 m grass runway. It ordered two 022S prototypes from Leduc, in competition with the **Nord Gerfaut** and **Griffon**.\n\n## Design\nThe aircraft kept the thick, double-walled barrel fuselage of the Leduc line: air entered through six ducts around the nose, and fuel injected into the hollow interior was ignited by the exhaust of a **Turbomeca Artouste** gas turbine. The ramjet was expected to deliver 160 kN and take the aircraft to 25,000 m in seven minutes. New features were 30° swept wings, a tricycle undercarriage and, for the first time on a Leduc, a **coaxial turbojet** allowing unassisted take-off. The planned 15 kN Turbomeca Ossau gave way during construction to a 31.3 kN **SNECMA Atar 101D-3**, hence the 022 designation. The glazed nose formed an escape capsule; planned armament was two **Nord AA.20** missiles and 40 rockets.\n\n## Testing\nThe 022 first flew on 26 December 1956 on turbojet power alone; the ramjet was first lit on the 34th flight, on 18 May 1957. On 21 December 1957 the aircraft reached Mach 1.15, and shortly afterwards it was damaged by a fire on take-off. Construction of the second prototype had been halted in October, and the flight-test contract was cancelled on 13 February 1958 after 141 flights: the Algerian War was consuming more of the military budget, and the Air Force chose the more conventional **Mirage III** for the requirement.\n\n## Place in history\nThe 022 was the culmination of twenty years of ramjet work: designed for combat and, unlike its predecessors, able to take off under its own power, it was also Leduc''s last aircraft, its cancellation ending his aviation activities. The second prototype, which never flew, was donated by the Leduc family in 1979 to the **Musée de l''Air et de l''Espace** at Le Bourget, where it is displayed.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1953-01-01',
    '1956-12-26',
    NULL,
    1200,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LED'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Intercepteur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Leduc 022'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Leduc 022'), (SELECT id FROM tech WHERE name = 'Statoréacteur'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Leduc 022'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 18.21,
  wingspan          = 9.95,
  height            = NULL,
  wing_area         = 21.1,
  empty_weight      = NULL,
  mtow              = 8975,
  service_ceiling   = 8800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Statoréacteur Leduc + SNECMA Atar 101D-3 (31,3 kN)',
  engine_count      = 2,
  engine_type       = 'Statoréacteur et turboréacteur',
  engine_type_en    = 'Ramjet and turbojet',
  thrust_dry        = 63.6,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Leduc 022S** : projet initial avec un turboréacteur Turbomeca Ossau de 15 kN et 24 roquettes\n- **Leduc 022 n° 01** : premier prototype à Atar 101D-3, premier vol le 26 décembre 1956, Mach 1,15 le 21 décembre 1957\n- **Leduc 022 n° 02** : second prototype, construction arrêtée en octobre 1957, exposé au Bourget\n- **Version de série** : intercepteur armé de deux missiles Nord AA.20 et 40 roquettes, abandonné en 1958',
  variants_en       = E'- **Leduc 022S**: initial design with a 15 kN Turbomeca Ossau turbojet and 24 rockets\n- **Leduc 022 No. 01**: first prototype with an Atar 101D-3, first flown on 26 December 1956, Mach 1.15 on 21 December 1957\n- **Leduc 022 No. 02**: second prototype, construction halted in October 1957, displayed at Le Bourget\n- **Production version**: interceptor armed with two Nord AA.20 missiles and 40 rockets, abandoned in 1958',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Leduc_022',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Clemens Vasters',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Leduc 022';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Leduc 022';
