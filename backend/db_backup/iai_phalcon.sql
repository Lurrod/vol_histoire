-- IAI EL/M-2075 Phalcon
--
-- Photo : S5033138a1.jpg
--   licence CC BY-SA 3.0 — Sergio Hermann
--   https://commons.wikimedia.org/wiki/File:S5033138a1.jpg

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
    'IAI Phalcon',
    'IAI Phalcon',
    'IAI EL/M-2075 Phalcon',
    'IAI EL/M-2075 Phalcon',
    'Boeing 707 israélien dont le radar à antennes actives se passe de disque tournant',
    'Israeli Boeing 707 whose active-array radar does away with the rotating dish',
    '/assets/airplanes/iai-phalcon.jpg',
    E'## Genèse\n**Israel Aerospace Industries** et **Elta Electronics Industries** développent ensemble un système de détection et de commandement aéroporté d''un genre nouveau, l''**EL/M-2075 Phalcon**, destiné à renseigner les forces aériennes pour garder la supériorité aérienne et surveiller l''espace. Le premier système est commandé par le Chili, en vertu d''un contrat signé en 1989, et monté sur un ancien Boeing 707 de la compagnie LanChile. L''avion vole en 1993, année où le Phalcon est dévoilé au salon du Bourget. En mai 1994, il est livré à la force aérienne chilienne, qui le baptise **Cóndor**.\n\n## Conception\nLe Phalcon renonce au radôme rotatif des avions de guet classiques. Son radar en bande L, à antennes actives à balayage électronique, est réparti en six panneaux conformes : deux de chaque côté du fuselage, un dans un nez agrandi et un sous la queue. Chaque panneau aligne 768 éléments émetteurs-récepteurs à l''état solide refroidis par liquide ; sur le 707 chilien, les carénages latéraux mesurent environ 12 m sur 2 et reposent sur des berceaux flottants, pour que les flexions de la cellule ne faussent pas les mesures. Le faisceau, orienté électroniquement en site comme en azimut, rafraîchit la position des avions toutes les 2 à 4 secondes, contre 20 à 40 secondes pour un radar tournant ; il suit jusqu''à 100 cibles à 370 km tout en guidant plus d''une douzaine d''interceptions ou d''attaques au sol. Des modes dédiés repèrent les navires et même les hélicoptères en vol stationnaire, grâce à l''écho de leurs pales.\n\n## Carrière opérationnelle\nL''armée de l''air israélienne installe à son tour le Phalcon sur des Boeing 707, qui remplacent ses **E-2C Hawkeye** retirés au milieu des années 1990 ; elle en aligne deux, complétés depuis par le système multibande EL/W-2085. Le Cóndor chilien sert jusqu''en 2022, date à laquelle il est remplacé par des **E-3D Sentry**. Les ventes de la version d''origine à la Chine et à l''Inde échouent, mais l''Inde reçoit ensuite une version dérivée, l''EL/W-2090.\n\n## Place dans l''histoire\nEn se passant de disque tournant, le Phalcon rend son radar plus difficile à détecter et à brouiller : il change de fréquence de façon pseudo-aléatoire et balaie l''espace très vite. Le système peut être monté sur d''autres avions, du Boeing 767 au 747. Ses successeurs, l''**EL/W-2085**, logé dans un **Gulfstream G550**, et l''EL/W-2090, ont prolongé la formule sur des cellules différentes.',
    E'## Genesis\n**Israel Aerospace Industries** and **Elta Electronics Industries** jointly developed a new kind of airborne early warning and control system, the **EL/M-2075 Phalcon**, meant to provide intelligence to maintain air superiority and to conduct surveillance. The first system was ordered by Chile under a contract signed in 1989 and fitted to a former LanChile Boeing 707. The aircraft flew in 1993, the year the Phalcon was unveiled at the Paris Air Show. In May 1994 it was delivered to the Chilean Air Force, which named it **Cóndor**.\n\n## Design\nThe Phalcon does without the rotodome of conventional early-warning aircraft. Its L-band active electronically scanned array radar is split into six conformal panels: two on each side of the fuselage, one in an enlarged nose and one under the tail. Each panel holds 768 liquid-cooled solid-state transmit/receive elements; on the Chilean 707 the side fairings measured about 12 m by 2 m and sat on floating beds so that airframe flexing would not degrade accuracy. The beam, steered electronically in both azimuth and elevation, updates aircraft positions every 2 to 4 seconds, against 20 to 40 seconds for a rotating radar; it tracks up to 100 targets at 370 km while guiding more than a dozen interceptions or ground attacks. Dedicated modes detect ships and even hovering helicopters, through the returns from their rotor blades.\n\n## Operational career\nThe Israeli Air Force in turn fitted the Phalcon to Boeing 707s, which replaced its **E-2C Hawkeye**s retired in the mid-1990s; it fields two, since supplemented by the multi-band EL/W-2085 system. Chile''s Cóndor served until 2022, when it was replaced by **E-3D Sentry** aircraft. Sales of the original version to China and India fell through, but India later received a derived version, the EL/W-2090.\n\n## Place in history\nBy doing away with the rotating dish, the Phalcon makes its radar harder to detect and jam: it hops between frequencies in a pseudo-random pattern and scans very quickly. The system can be fitted to other aircraft, from the Boeing 767 to the 747. Its successors, the **EL/W-2085**, housed in a **Gulfstream G550**, and the EL/W-2090, carried the concept on to different airframes.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1989-01-01',
    '1993-01-01',
    '1994-05-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Phalcon'), (SELECT id FROM tech WHERE name = 'Radar AESA'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Phalcon'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'IAI Phalcon'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Cóndor (EB-707)** : premier Phalcon, ancien 707 de LanChile, livré au Chili en mai 1994 et remplacé par des E-3D en 2022\n- **Phalcon israélien** : Boeing 707 de l''armée de l''air israélienne, successeurs des E-2C\n- **EL/W-2085** : radar multibande de la génération suivante, logé dans un Gulfstream G550\n- **EL/W-2090** : version dérivée livrée à l''Inde\n- **Contrats manqués** : ventes à la Chine et à l''Inde de la version d''origine, qui échouent',
  variants_en       = E'- **Cóndor (EB-707)**: first Phalcon, a former LanChile 707, delivered to Chile in May 1994 and replaced by E-3Ds in 2022\n- **Israeli Phalcon**: Israeli Air Force Boeing 707s, successors to the E-2C\n- **EL/W-2085**: next-generation multi-band radar, housed in a Gulfstream G550\n- **EL/W-2090**: derived version delivered to India\n- **Failed contracts**: sales of the original version to China and India, which fell through',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/EL/M-2075_Phalcon',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/EL/M-2075_Phalcon',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Sergio Hermann',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'IAI Phalcon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI Phalcon';
