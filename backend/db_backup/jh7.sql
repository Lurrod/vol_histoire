-- Xian JH-7 Flying Leopard
--
-- Photo : JH-7A at China's Air Force Aviation Open Day 20250921.jpg
--   licence CC BY-SA 4.0 — 颐园居
--   https://commons.wikimedia.org/wiki/File:JH-7A_at_China%27s_Air_Force_Aviation_Open_Day_20250921.jpg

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
    'Xian JH-7',
    'Xian JH-7',
    'Xian JH-7 Flying Leopard',
    'Xian JH-7 Flying Leopard',
    'Le chasseur-bombardier antinavire chinois, relancé par la guerre des Malouines et propulsé par le Spey britannique',
    'China''s anti-ship fighter-bomber, revived by the Falklands War and powered by the British Spey',
    '/assets/airplanes/xian-jh7.jpg',
    E'## Genèse\nAu début des années 1970, la Chine lance un programme pour remplacer le **Nanchang Q-5** dans son armée de l''air et dans son aéronavale. En novembre 1977, **Xi''an Aircraft Industrial Corporation** propose un gros biplace comparable au **F-111**, au **Su-24** et au **Tornado**, décliné en bombardier tactique **H-7** pour l''armée de l''air et en chasseur-bombardier **JH-7** pour la marine. Faute de trouver une base commune, le programme perd sa priorité, jusqu''à ce que la guerre des Malouines ranime l''intérêt pour un chasseur-bombardier naval : en novembre 1982, le JH-7 passe au premier plan, le H-7 finira abandonné et **Chen Yijian** devient son concepteur en chef.\n\n## Conception\nBiréacteur à deux places en tandem, le JH-7 reçoit en 1983 le **Rolls-Royce Spey Mk 202**, que la Chine doit produire sous licence sous le nom de **WS-9 Qinling**. Le **JH-7A**, dirigé par **Tang Changhong** pour l''attaque de précision, allège et renforce la cellule : 9 000 kg d''emport, quatre missiles antinavires YJ-81 au lieu de deux, radar Doppler JL-10A capable de guider bombes laser et missiles antiradar Kh-31P, commandes de vol entièrement numériques et deux points d''emport supplémentaires. C''est le premier avion chinois conçu sans plans papier.\n\n## Carrière opérationnelle\nLe premier vol, le 14 décembre 1988 avec **Huang Bingxin** aux commandes, s''achève par un atterrissage sans instruments, les vibrations du moteur ayant mis le tableau de bord hors service ; le premier vol supersonique suit le 17 novembre 1989. Cinq prototypes et 12 ou 18 avions de présérie volent tous avec des Spey importés, le WS-9 n''étant pas au point. La présérie entre en service dans l''aéronavale en 1994, mais la série n''est livrée qu''à partir de 2001, un retard qui conduit l''armée de l''air à acheter des Su-30MKK. Le JH-7A rejoint la marine début 2004 et l''armée de l''air fin 2004 ; en 2007, des JH-7 participent à l''étranger aux exercices « Mission de paix » de l''Organisation de coopération de Shanghai, puis en 2012 et 2013 à des manœuvres sino-russes.\n\n## Place dans l''histoire\nProduit jusqu''en 2017, à 270 exemplaires en 2018, le JH-7 a donné à la Chine un chasseur-bombardier biplace pensé pour la lutte antinavire, au prix d''une mise au point longue : au moins deux équipages d''essais y ont laissé la vie. En 2025, l''armée de l''air aligne encore environ 200 JH-7A pour la frappe au sol et l''attaque antinavire, ainsi que pour l''entraînement à la guerre électronique ; l''aéronavale a retiré les siens. Le **JH-7A2**, aperçu en 2019 et présenté officiellement à Zhuhai en 2021, en améliore encore l''armement air-sol.',
    E'## Genesis\nIn the early 1970s China launched a programme to replace the **Nanchang Q-5** in its air force and naval aviation. In November 1977 **Xi''an Aircraft Industrial Corporation** proposed a large two-seater comparable to the **F-111**, **Su-24** and **Tornado**, in two versions: the **H-7** tactical bomber for the air force and the **JH-7** fighter-bomber for the navy. Unable to settle on a common baseline, the programme lost priority until the Falklands War revived interest in a naval fighter-bomber: in November 1982 the JH-7 became the main focus, the H-7 was eventually cancelled and **Chen Yijian** became chief designer.\n\n## Design\nA tandem two-seat twin-jet, the JH-7 received in 1983 the **Rolls-Royce Spey Mk 202**, to be licence-built in China as the **WS-9 Qinling**. The **JH-7A**, led by **Tang Changhong** to give the aircraft a precision strike capability, had a lighter and stronger airframe: 9,000 kg of ordnance, four YJ-81 anti-ship missiles instead of two, a JL-10A pulse-Doppler radar able to guide laser-guided bombs and Kh-31P anti-radiation missiles, fully digital fly-by-wire and two extra hardpoints. It was the first Chinese aircraft designed without paper drawings.\n\n## Operational career\nThe first flight, on 14 December 1988 with **Huang Bingxin** at the controls, ended in a landing without instruments after engine vibration disabled the dashboard; the first supersonic flight followed on 17 November 1989. Five prototypes and 12 or 18 pre-production aircraft all flew with imported Speys, as the WS-9 was not ready. The pre-production batch entered naval service in 1994, but production aircraft were only delivered from 2001, a delay that led the air force to order Su-30MKKs. The JH-7A joined the navy in early 2004 and the air force by the end of 2004; in 2007 JH-7s went abroad for the Shanghai Cooperation Organisation''s "Peace Mission" exercises, then took part in Sino-Russian exercises in 2012 and 2013.\n\n## Place in history\nBuilt until 2017, with 270 completed by 2018, the JH-7 gave China a two-seat fighter-bomber designed for anti-ship warfare, at the cost of a long and deadly development: at least two test crews lost their lives. In 2025 the air force still fielded about 200 JH-7As for land and anti-ship strike, as well as for electronic warfare training; naval aviation has retired its own. The **JH-7A2**, first seen in 2019 and officially unveiled at Zhuhai in 2021, further improved its air-to-ground armament.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    '1977-11-01',
    '1988-12-14',
    '1994-01-01',
    1808,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'XAC'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM tech WHERE name = 'Réacteur Rolls-Royce Spey')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'GSh-23')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'PL-5')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'PL-8')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'PL-12')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'YJ-83')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'KD-88')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'YJ-91')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM armement WHERE name = 'Kh-31P'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM missions WHERE name = 'Attaque antinavire')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Xian JH-7'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 22.32,
  wingspan          = 12.8,
  height            = 6.22,
  wing_area         = 42.2,
  empty_weight      = 14500,
  mtow              = 28475,
  service_ceiling   = 16000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 900,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Xian WS-9 Qinling (Rolls-Royce Spey Mk 202 sous licence)',
  engine_count      = 2,
  engine_type       = 'Turboréacteur double flux avec postcombustion',
  engine_type_en    = 'Afterburning turbofan',
  thrust_dry        = 54.29,
  thrust_wet        = 91.26,

  -- Strate 3 : production & service
  production_start  = 1988,
  production_end    = 2017,
  units_built       = 270,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **H-7** : bombardier tactique prévu pour l''armée de l''air, finalement abandonné au profit du JH-7\n- **JH-7** : chasseur-bombardier antinavire de l''aéronavale, en service à partir de 1994\n- **JH-7A** : cellule allégée, radar JL-10A, deux points d''emport de plus, en service en 2004\n- **JH-7A2** : armement air-sol amélioré, aperçu en 2019 et dévoilé à Zhuhai en 2021\n- **FBC-1 / FBC-1M Flying Leopard** : versions d''exportation du JH-7 et du JH-7A',
  variants_en       = E'- **H-7**: tactical bomber planned for the air force, eventually cancelled in favour of the JH-7\n- **JH-7**: naval anti-ship fighter-bomber, in service from 1994\n- **JH-7A**: lighter airframe, JL-10A radar, two extra hardpoints, in service in 2004\n- **JH-7A2**: improved air-to-ground armament, first seen in 2019 and unveiled at Zhuhai in 2021\n- **FBC-1 / FBC-1M Flying Leopard**: export versions of the JH-7 and JH-7A',

  -- Strate 4 : qualitatif
  nickname          = 'Flounder',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Xian_JH-7',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Xi''an_JH-7',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = '颐园居',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Xian JH-7';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Xian JH-7';
