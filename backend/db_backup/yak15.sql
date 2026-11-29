-- Yakovlev Yak-15
--
-- Photo : Yakolev Yak-15 '37 yellow' (38910149232).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Stilton, Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Yakolev_Yak-15_%2737_yellow%27_(38910149232).jpg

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
    'Yak-15',
    'Yak-15',
    'Yakovlev Yak-15',
    'Yakovlev Yak-15',
    'Chasseur à hélice converti à la réaction, il apprit le vol à réaction aux pilotes soviétiques',
    'A piston fighter converted to jet power that taught Soviet pilots to fly jets',
    '/assets/airplanes/yak15-feather.jpg',
    E'## Genèse\nLe 9 avril 1945, le Conseil des commissaires du peuple commande au bureau d''études **Yakovlev** un chasseur monoplace propulsé par un réacteur allemand **Junkers Jumo 004**. Pour gagner du temps, **Alexandre Yakovlev** part de son meilleur chasseur à pistons, le **Yak-3**, dont il retire le moteur : c''est le Yak-3-Jumo, ou Yak-Jumo. Le 24 avril 1946, ses représentants et ceux de **Mikoyan-Gourevitch**, qui prépare le MiG-9, tirent à pile ou face pour savoir lequel volera le premier. Yakovlev perd : le Yak-Jumo décolle le même jour, après le MiG, pour un seul tour de piste.\n\n## Conception\nLe réacteur est suspendu sous l''avant du fuselage et sa tuyère débouche sous le milieu de l''appareil, protégé par un bouclier thermique en acier : d''où une silhouette en « nacelle et poutre ». Le reste change peu, hormis le longeron avant de l''aile, cintré en U inversé pour laisser passer le réacteur. Les premiers essais de roulage, en octobre 1945, tournent mal : le jet fait fondre le revêtement en duralumin et le pneu de la roulette de queue, remplacée sur le second prototype par une roue en acier plein. L''avion de série reçoit la copie soviétique du Jumo, le **Klimov RD-10**, et deux canons **NS-23** de 23 mm.\n\n## Carrière opérationnelle\nAprès le défilé de Touchino d''août 1946, **Staline** exige quinze exemplaires de chaque bureau pour la parade du 7 novembre sur la place Rouge ; l''usine n° 31 de Tbilissi les livre à temps, sans blindage ni armement, mais la parade est annulée. Les essais d''État, jusqu''en avril 1947, révèlent une aile trop épaisse qui bride la vitesse, une tuyère qui abîme les pistes, un poste envahi par la fumée de kérosène et d''huile, une autonomie très courte. Mais l''avion est si facile à piloter, même pour un pilote formé sur hélice, que les forces aériennes soviétiques l''adoptent comme avion de transition. En 1947, 280 exemplaires sont construits et répartis en petit nombre dans des régiments de chasse en URSS, en Pologne, en Roumanie, en Hongrie et en Mandchourie, où des patrouilles acrobatiques informelles exploitent sa maniabilité.\n\n## Place dans l''histoire\nAvec le **Saab 21R** suédois, le Yak-15 est l''un des deux seuls avions à pistons convertis à la réaction à être entrés en production. Faute d''être un vrai chasseur, il a appris le vol à réaction à toute une génération de pilotes soviétiques. Sa version à train tricycle, le Yak-15U, devient le prototype du **Yak-17**, qui lui succède. Un seul exemplaire subsiste, le « Jaune 37 », exposé au musée technique Vadim Zadorojny, près de Moscou.',
    E'## Genesis\nOn 9 April 1945 the Council of People''s Commissars ordered the **Yakovlev** design bureau to develop a single-seat fighter powered by a German **Junkers Jumo 004** jet engine. To save time, **Aleksandr Yakovlev** started from his best piston fighter, the **Yak-3**, and removed its engine: the result was the Yak-3-Jumo, or Yak-Jumo. On 24 April 1946 his representatives and those of **Mikoyan-Gurevich**, who were readying the MiG-9, tossed a coin to decide which aircraft would fly first. Yakovlev lost: the Yak-Jumo took off the same day, after the MiG, for a single circuit of the airfield.\n\n## Design\nThe engine was slung under the forward fuselage and its exhaust emerged beneath the middle of the aircraft, protected by a steel heat shield: hence a ''pod-and-boom'' silhouette. Little else changed, apart from the wing''s front spar, bent into an inverted U to clear the engine. The first taxi tests, in October 1945, went badly: the exhaust melted the duralumin skin and the rubber tyre of the tailwheel, replaced on the second prototype by a solid steel wheel. The production aircraft received the Soviet copy of the Jumo, the **Klimov RD-10**, and two 23 mm **NS-23** cannon.\n\n## Operational career\nAfter the Tushino flypast of August 1946, **Stalin** demanded fifteen aircraft from each bureau for the 7 November parade over Red Square; Factory No. 31 in Tbilisi delivered them on time, without armour or armament, but the parade was cancelled. State trials, which lasted until April 1947, revealed a thick wing that limited speed, an exhaust that damaged runways, a cockpit filled with smoke from kerosene and oil, and a very short range. Yet the aircraft was so easy to fly, even for pilots trained on piston fighters, that the Soviet Air Forces accepted it as a conversion trainer. In 1947, 280 were built and spread in small numbers among fighter regiments in the USSR, Poland, Romania, Hungary and Manchuria, where informal aerobatic teams made the most of its agility.\n\n## Place in history\nWith the Swedish **Saab 21R**, the Yak-15 is one of only two piston aircraft converted to jet power to have entered production. Never a real fighter, it taught jet flying to a whole generation of Soviet pilots. Its tricycle-gear version, the Yak-15U, became the prototype of the **Yak-17**, its successor. Only one example survives, ''Yellow 37'', displayed at the Vadim Zadorozhny Technical Museum near Moscow.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1945-04-09',
    '1946-04-24',
    '1947-01-01',
    786,
    510,
    (SELECT id FROM manufacturer WHERE code = 'YAK'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Yak-15'), (SELECT id FROM armement WHERE name = 'NS-23'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Yak-15'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Yak-15'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.7,
  wingspan          = 9.2,
  height            = NULL,
  wing_area         = 14.85,
  empty_weight      = 1852,
  mtow              = 2638,
  service_ceiling   = 12000,
  climb_rate        = 21.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Klimov RD-10',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 8.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1946,
  production_end    = 1947,
  units_built       = 280,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Yak-Jumo (Yak-3-Jumo)** : premiers prototypes à réacteur Jumo 004 allemand de prise, premier vol le 24 avril 1946\n- **Yak-15-RD10 (Yak-RD)** : prototypes et premiers avions de série à réacteur soviétique RD-10, sans armement ou avec un seul canon\n- **Yak-15** : version de série à deux canons NS-23, 280 exemplaires construits en 1947\n- **Yak-21 (Yak-15V)** : biplace d''entraînement resté à l''état de prototype, abandonné au profit du Yak-17 biplace\n- **Yak-15U** : version améliorée à train tricycle et réservoirs largables, prototype du Yak-17',
  variants_en       = E'- **Yak-Jumo (Yak-3-Jumo)**: first prototypes with a captured German Jumo 004 engine, first flight on 24 April 1946\n- **Yak-15-RD10 (Yak-RD)**: prototypes and early production aircraft with the Soviet RD-10 engine, unarmed or with a single cannon\n- **Yak-15**: production version with two NS-23 cannon, 280 built in 1947\n- **Yak-21 (Yak-15V)**: two-seat trainer that remained a prototype, dropped in favour of the two-seat Yak-17\n- **Yak-15U**: improved version with tricycle landing gear and drop tanks, prototype of the Yak-17',

  -- Strate 4 : qualitatif
  nickname          = 'Feather',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Yakovlev_Yak-15',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Yakovlev_Yak-15',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Yak-15';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Yak-15';
