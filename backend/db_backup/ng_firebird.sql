-- Northrop Grumman Firebird (Scaled Composites Model 355)
--
-- Photo : Northrop Grumman H03 N326JG 5D4 3986 (48707200992).jpg
--   licence CC BY 2.0 — Ronnie Macdonald from Chelmsford, United Kingdom
--   https://commons.wikimedia.org/wiki/File:Northrop_Grumman_H03_N326JG_5D4_3986_(48707200992).jpg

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
    'Northrop Grumman Firebird',
    'Northrop Grumman Firebird',
    'Northrop Grumman Firebird (Scaled Composites Model 355)',
    'Northrop Grumman Firebird (Scaled Composites Model 355)',
    'Bipoutre de renseignement de Burt Rutan, piloté ou télécommandé au choix, capable de 40 heures de vol',
    'Burt Rutan''s twin-boom intelligence aircraft, flown with or without a pilot, able to stay up 40 hours',
    '/assets/airplanes/ng-firebird.jpg',
    E'## Genèse\nLe 9 février 2009, **Rick Crooks**, cadre de **Northrop Grumman**, demande à **Scaled Composites**, l''atelier de prototypes du groupe à Mojave, s''il peut construire un avion de renseignement capable de voler avec ou sans pilote. Un an jour pour jour plus tard, le 9 février 2010, le **Model 355** effectue son premier vol. C''est l''un des derniers projets supervisés par **Burt Rutan** avant sa retraite, en avril 2011. Le public ne découvre pourtant le Firebird que le 9 mai 2011, plus d''un an après ce premier vol.\n\n## Conception\nLe Firebird est un bipoutre à hélice propulsive, doté d''une aile fine de grand allongement, très légèrement en flèche inversée, d''environ 20 m d''envergure. Un seul moteur à pistons à plat **Lycoming** de 350 ch doit lui permettre de tenir l''air jusqu''à 40 heures, à 370 km/h au plus. Sa véritable originalité est ailleurs : classé comme véhicule optionnellement piloté, il peut voler avec un équipage à bord ou être télécommandé, et ses capteurs dépendent d''un système séparé des commandes de vol. Il emporte jusqu''à quatre modules à la fois et peut combiner imagerie infrarouge, vidéo haute définition en temps réel, radar et écoute électronique ; selon Northrop, intégrer une nouvelle charge prend des jours ou des semaines au lieu d''années. Des points d''emport permettraient de l''armer, mais il vole désarmé.\n\n## Carrière opérationnelle\nEn octobre 2010, devant des responsables de la défense réunis à Sacramento, le Firebird montre pour la première fois qu''il recueille des informations de plusieurs capteurs à la fois. Il participe ensuite à l''exercice Empire Challenge 2011, où il démontre la rapidité de ses changements de charge utile. Northrop le juge prêt à l''emploi, au-delà du stade de prototype ; la production est approuvée en novembre 2012, et une version à l''envergure élargie vole en mars 2018. Les premiers exemplaires devaient être livrés avant la mi-2019 à un service gouvernemental américain dont le nom n''a pas été révélé ; la même année, en juillet, l''avion fait ses débuts européens au Royal International Air Tattoo de Fairford.\n\n## Place dans l''histoire\nFaute de client à l''exportation, Northrop Grumman suspend la production en avril 2022, tout en laissant l''appareil disponible pour d''éventuels acquéreurs. Le Firebird reste l''exemple d''une formule intermédiaire entre l''avion piloté et le drone, pensée pour changer de mission aussi vite que de capteurs. Il compte aussi parmi les dernières créations de Rutan chez Scaled Composites.',
    E'## Genesis\nOn 9 February 2009 **Rick Crooks**, a **Northrop Grumman** executive, asked **Scaled Composites**, the group''s prototype workshop at Mojave, whether it could build an intelligence aircraft able to fly with or without a pilot. Exactly a year later, on 9 February 2010, the **Model 355** made its first flight. It was one of the last projects overseen by **Burt Rutan** before his retirement in April 2011. Yet the public only discovered the Firebird on 9 May 2011, more than a year after that first flight.\n\n## Design\nThe Firebird is a twin-boom pusher with a slender, high aspect ratio wing with a very slight forward sweep, spanning about 20 m. A single **Lycoming** flat-six piston engine of 350 hp was meant to keep it aloft for up to 40 hours, at no more than 370 km/h. Its real originality lies elsewhere: classed as an optionally piloted vehicle, it can fly with a crew on board or be remotely controlled, and its sensors run on a system separate from the flight controls. It carries up to four modules at once and can combine infrared imagery, real-time high-definition video, radar and signals intelligence; according to Northrop, integrating a new payload takes days or weeks instead of years. Hardpoints would allow it to be armed, but it flies unarmed.\n\n## Operational career\nIn October 2010, before defence officials gathered in Sacramento, the Firebird showed for the first time that it could collect information from several sensors at once. It then took part in the Empire Challenge 2011 exercise, demonstrating how quickly it could swap payloads. Northrop considered it operationally ready, beyond the prototype stage; production was approved in November 2012, and a version with a wider wingspan flew in March 2018. The first aircraft were due to be delivered before mid-2019 to an unnamed US government service; in July that year the aircraft made its European debut at the Royal International Air Tattoo at Fairford.\n\n## Place in history\nHaving failed to find an export customer, Northrop Grumman suspended production in April 2022 while keeping the aircraft available to interested buyers. The Firebird remains an example of a halfway formula between piloted aircraft and drone, designed to change missions as quickly as it changes sensors. It is also among Rutan''s last creations at Scaled Composites.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2009-02-09',
    '2010-02-09',
    NULL,
    370,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NOR'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman Firebird'), (SELECT id FROM tech WHERE name = 'Fusion de capteurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop Grumman Firebird'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.36,
  wingspan          = 19.81,
  height            = 2.96,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2268,
  service_ceiling   = 7620,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming TEO-540 (350 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **Model 355** : premier Firebird, construit par Scaled Composites à Mojave, premier vol le 9 février 2010\n- **Firebird de série** : production approuvée en novembre 2012, suspendue en avril 2022 faute de client à l''exportation\n- **Version à envergure élargie** : premier vol en mars 2018\n- **Charges utiles modulaires** : jusqu''à quatre modules simultanés (infrarouge, vidéo haute définition, radar, écoute électronique)',
  variants_en       = E'- **Model 355**: first Firebird, built by Scaled Composites at Mojave, first flight on 9 February 2010\n- **Production Firebird**: production approved in November 2012, suspended in April 2022 for lack of an export customer\n- **Wider-span version**: first flight in March 2018\n- **Modular payloads**: up to four modules at once (infrared, high-definition video, radar, signals intelligence)',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Northrop_Grumman_Firebird',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Northrop_Grumman_Firebird',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Ronnie Macdonald',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Northrop Grumman Firebird';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Northrop Grumman Firebird';
