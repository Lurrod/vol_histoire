-- Alenia Aeronautica Sky-X
--
-- Photo : Sky-X UAV.jpg
--   licence CC BY-SA 3.0 — Duch.seb
--   https://commons.wikimedia.org/wiki/File:Sky-X_UAV.jpg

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
    'Alenia Sky-X',
    'Alenia Sky-X',
    'Alenia Aeronautica Sky-X',
    'Alenia Aeronautica Sky-X',
    'Démonstrateur italien à réaction, premier drone de conception européenne de plus d''une tonne à voler',
    'Italian jet demonstrator, the first European-designed drone of over one tonne to fly',
    '/assets/airplanes/alenia-sky-x.jpg',
    E'## Genèse\nLe Sky-X est un démonstrateur qu''**Alenia Aeronautica** finance sur ses fonds propres pour la démonstration et la recherche dans le domaine des drones. Construit à un seul exemplaire, il ne répond à aucune commande : c''est un prototype de recherche, destiné à préparer l''industriel aux drones de combat de demain. Dévoilé en mai 2003, il effectue son premier vol le 29 mai 2005 sur le champ d''essais suédois de **Vidsel**, après 18 mois de développement. Il devient ce jour-là le premier drone de conception européenne de la catégorie des plus de 1 000 kg à voler avec succès.\n\n## Conception\nL''appareil mesure 7,8 m de long pour 5,94 m d''envergure et 1,86 m de haut ; il pèse 1 000 kg à vide, 1 200 kg en charge normale et jusqu''à 1 450 kg au décollage. Un petit turboréacteur **Microturbo TRI 60-268** de 4,43 kN de poussée lui donne une vitesse maximale de 648 km/h, une vitesse de croisière de 482 km/h et un plafond supérieur à 7 260 m. Le Sky-X n''est pas le prototype d''un appareil de série mais un banc d''essai volant : sa raison d''être est d''éprouver les systèmes qui rendront un drone autonome.\n\n## Essais\nUne première campagne, menée sous le contrôle d''un opérateur au sol, explore tout le domaine de vol. Les travaux portent ensuite sur l''autonomie : le système **ATOL** de décollage et d''atterrissage assistés, l''évitement de collision, la navigation autonome de précision, l''atterrissage et l''attaque autonomes guidés par la vue, puis le vol en formation autonome. En 2008, le Sky-X démontre sa capacité à effectuer les manœuvres de rejointe nécessaires au ravitaillement en vol, aux côtés d''un **Alenia C-27J Spartan**.\n\n## Place dans l''histoire\nLe Sky-X a surtout servi de ticket d''entrée. Grâce aux technologies qu''il a permis de développer, Alenia Aeronautica rejoint en 2005 le programme européen **nEUROn**, le démonstrateur de drone de combat conduit par Dassault, avec une part de développement substantielle. Le Sky-X n''a jamais eu de suite de série, mais il a donné à l''industrie italienne l''expérience du vol autonome d''un drone à réaction de plus d''une tonne.',
    E'## Genesis\nThe Sky-X is a demonstrator that **Alenia Aeronautica** funded from its own resources for demonstration and research work on drones. Built as a single example, it answered no order: it was a research prototype, meant to prepare the company for the combat drones of the future. Rolled out in May 2003, it made its first flight on 29 May 2005 at the Swedish test range of **Vidsel**, after 18 months of development. That day it became the first European-designed drone in the over-1,000 kg class to fly successfully.\n\n## Design\nThe aircraft is 7.8 m long with a 5.94 m span and a height of 1.86 m; it weighs 1,000 kg empty, 1,200 kg at normal gross weight and up to 1,450 kg at take-off. A small **Microturbo TRI 60-268** turbojet of 4.43 kN thrust gives it a top speed of 648 km/h, a cruising speed of 482 km/h and a ceiling above 7,260 m. The Sky-X is not the prototype of a production aircraft but a flying test bed: its purpose is to prove the systems that make a drone autonomous.\n\n## Testing\nA first campaign, flown under the control of a ground operator, explored the whole flight envelope. The work then turned to autonomy: the **ATOL** assisted take-off and landing system, collision avoidance, precision autonomous navigation, sight-guided autonomous landing and attack, and autonomous formation flight. In 2008 the Sky-X demonstrated the join-up manoeuvres needed for in-flight refuelling alongside an **Alenia C-27J Spartan**.\n\n## Place in history\nAbove all, the Sky-X served as an entry ticket. Thanks to the technologies it helped develop, Alenia Aeronautica joined the European **nEUROn** programme in 2005, the combat drone demonstrator led by Dassault, with a substantial development share. The Sky-X never led to a production aircraft, but it gave Italian industry experience of autonomous flight with a jet drone weighing more than a tonne.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '2005-05-29',
    NULL,
    648,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ALN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Alenia Sky-X'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.8,
  wingspan          = 5.94,
  height            = 1.86,
  wing_area         = NULL,
  empty_weight      = 1000,
  mtow              = 1450,
  service_ceiling   = 7260,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Microturbo TRI 60-268',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 4.43,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Démonstrateur unique**, financé sur les fonds propres d''Alenia Aeronautica, dévoilé en mai 2003\n- **Turboréacteur Microturbo TRI 60-268** de 4,43 kN, 648 km/h en pointe\n- **Premier vol le 29 mai 2005** à Vidsel, en Suède\n- **Système ATOL** de décollage et d''atterrissage assistés, vol en formation autonome\n- **2008** : manœuvres de rejointe pour le ravitaillement en vol avec un C-27J',
  variants_en       = E'- **Single demonstrator**, funded from Alenia Aeronautica''s own resources, rolled out in May 2003\n- **Microturbo TRI 60-268 turbojet** of 4.43 kN, 648 km/h top speed\n- **First flight on 29 May 2005** at Vidsel, Sweden\n- **ATOL** assisted take-off and landing system, autonomous formation flight\n- **2008**: join-up manoeuvres for in-flight refuelling with a C-27J',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Alenia_Aermacchi_Sky-X',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Duch.seb',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Alenia Sky-X';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Alenia Sky-X';
