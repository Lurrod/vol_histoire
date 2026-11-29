-- Aerfer Ariete
--
-- Photo : Ambrosini Aerfar Ariete MM569 (6530699699).jpg
--   licence CC BY-SA 2.0 — Alan Wilson
--   https://commons.wikimedia.org/wiki/File:Ambrosini_Aerfar_Ariete_MM569_(6530699699).jpg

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
    'Aerfer Ariete',
    'Aerfer Ariete',
    'Aerfer Ariete',
    'Aerfer Ariete',
    'Un Sagittario 2 doté d''un second réacteur d''appoint pour la montée et le combat',
    'A Sagittario 2 given a second, booster jet engine for climbing and combat',
    '/assets/airplanes/aerfer-ariete.jpg',
    E'## Genèse\nL''**Aerfer Ariete** (« bélier ») est le dernier des chasseurs à réaction expérimentaux issus des chasseurs légers que **Sergio Stefanutti** avait dessinés pendant la Seconde Guerre mondiale. Il dérive directement de l''**Aerfer Sagittario 2** et doit amener cette formule au niveau d''un véritable avion de combat, apte à la production en série. Construit avec le soutien financier des États-Unis, le premier prototype, MM.568, prend l''air le 27 mars 1958.\n\n## Conception\nL''Ariete conserve l''essentiel de l''architecture du Sagittario 2 : entrée d''air dans le nez et tuyère du réacteur principal, un **Rolls-Royce Derwent 9** de 16,2 kN, débouchant sous le fuselage. Sa nouveauté tient dans un fuselage arrière plus profond qui loge un réacteur d''appoint **Rolls-Royce Soar** de 8 kN. Celui-ci respire par une prise d''air dorsale escamotable, noyée dans le carénage qui relie l''appui-tête du pilote à la dérive, et souffle par une tuyère placée à la queue. Il ne doit servir qu''au décollage, en montée et, au besoin, au combat. L''armement prévu comprend deux canons de 30 mm.\n\n## Essais\nDeux prototypes sont construits et évalués par l''Aeronautica Militare. Les fiches techniques lui prêtent 1 125 km/h, soit Mach 1,1, et une montée à 12 000 m en 4 minutes 20 secondes, mais les performances obtenues déçoivent et aucune commande ne suit. Le programme est abandonné, et avec lui l''**Aerfer Leone** (« lion »), version de série qui devait remplacer le Soar par un moteur-fusée **de Havilland Spectre** et qui n''atteint jamais le stade du prototype.\n\n## Place dans l''histoire\nL''Ariete clôt la lignée ouverte par les chasseurs légers de Stefanutti, de l''**Ambrosini Sagittario** au Sagittario 2. Il illustre une réponse typique de la fin des années 1950 au manque de poussée des réacteurs : compléter le moteur principal par un propulseur d''appoint réservé aux phases exigeantes du vol, un réacteur sur l''Ariete, un moteur-fusée sur le Leone. Le second prototype, MM569, est conservé au musée historique de l''aviation de Vigna di Valle.',
    E'## Genesis\nThe **Aerfer Ariete** (''Ram'') was the last of the experimental jet fighters derived from the light fighters that **Sergio Stefanutti** had designed during the Second World War. A direct development of the **Aerfer Sagittario 2**, it was meant to bring that formula up to the standard of a genuine combat aircraft fit for mass production. Built with financial support from the United States, the first prototype, MM.568, took to the air on 27 March 1958.\n\n## Design\nThe Ariete kept most of the Sagittario 2''s layout: a nose intake, with the exhaust of the main engine, a 16.2 kN **Rolls-Royce Derwent 9**, emerging beneath the fuselage. What was new was a deeper rear fuselage housing an 8 kN **Rolls-Royce Soar** booster jet. It breathed through a retractable dorsal intake, set into the fairing that ran from the pilot''s headrest to the fin, and exhausted at the tail. It was meant to be used only for take-off, climbing and, if needed, in combat. The planned armament was two 30 mm cannon.\n\n## Testing\nTwo prototypes were built and evaluated by the Italian Air Force. The data sheets credit it with 1,125 km/h, or Mach 1.1, and a climb to 12,000 m in 4 minutes 20 seconds, but the performance actually achieved was disappointing and no order followed. The programme was abandoned, and with it the **Aerfer Leone** (''Lion''), the production version that was to replace the Soar with a **de Havilland Spectre** rocket engine and never reached the prototype stage.\n\n## Place in history\nThe Ariete closed the line opened by Stefanutti''s light fighters, from the **Ambrosini Sagittario** to the Sagittario 2. It illustrates a typical late-1950s answer to the lack of thrust of jet engines: supplementing the main engine with a booster reserved for the demanding phases of flight, a jet on the Ariete, a rocket on the Leone. The second prototype, MM569, is preserved at the Italian Air Force Museum at Vigna di Valle.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '1958-03-27',
    NULL,
    1125,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AERF'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Aerfer Ariete'), (SELECT id FROM tech WHERE name = 'Aile à forte flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Aerfer Ariete'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.6,
  wingspan          = 7.5,
  height            = 3.28,
  wing_area         = 14.5,
  empty_weight      = 2400,
  mtow              = 3535,
  service_ceiling   = 12000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Derwent 9 + réacteur d''appoint Rolls-Royce Soar RS.2 (8 kN)',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 16.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **MM.568** : premier prototype, premier vol le 27 mars 1958\n- **MM569** : second prototype, conservé au musée de Vigna di Valle\n- **Aerfer Leone** : version de série prévue, réacteur d''appoint remplacé par un moteur-fusée de Havilland Spectre, abandonnée avant le prototype\n- Dérivé de l''**Aerfer Sagittario 2**, lui-même issu de l''**Ambrosini Sagittario**',
  variants_en       = E'- **MM.568**: first prototype, first flight on 27 March 1958\n- **MM569**: second prototype, preserved at the Vigna di Valle museum\n- **Aerfer Leone**: planned production version, booster jet replaced by a de Havilland Spectre rocket engine, abandoned before a prototype was built\n- Developed from the **Aerfer Sagittario 2**, itself derived from the **Ambrosini Sagittario**',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Aerfer_Ariete',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Aerfer_Ariete',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Aerfer Ariete';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Aerfer Ariete';
