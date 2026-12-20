-- IAI I-View (Eye-View)
--
-- Photo : Paris Air Show 2007-06-24 n26.jpg
--   licence Public domain — Jastrow
--   https://commons.wikimedia.org/wiki/File:Paris_Air_Show_2007-06-24_n26.jpg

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
    'IAI I-View',
    'IAI I-View',
    'IAI I-View (Eye-View)',
    'IAI I-View (Eye-View)',
    'Drone tactique retenu en Australie puis annulé pour défauts techniques, vendu à la Russie',
    'Tactical drone picked by Australia then cancelled over technical faults, sold to Russia',
    '/assets/airplanes/iai-iview.jpg',
    E'## Genèse\nL''**I-View** (« Eye-View » dans certaines sources) est un petit drone de reconnaissance tactique développé en Israël au début des années 2000 par **Israel Aerospace Industries**. Comme les autres drones d''IAI, il a un train d''atterrissage fixe et un moteur à pistons de 25 ch.\n\n## Conception\nLa formule est classique : ailes basses, empennage en V, hélice bipale tractive. L''appareil mesure 2,90 m pour 3,96 m d''envergure et pèse 104 kg ; son moteur Dale DH-290 de 25 ch le porte à 185 km/h et plus de six heures de vol, jusqu''à 1 500 m. Il décolle et se pose sur une piste sommaire, ou par catapulte et parachute, avec 14 kg de capteurs et de caméras. Il est conçu pour la surveillance à courte portée, la reconnaissance, l''acquisition d''objectifs et le réglage de tir d''artillerie.\n\n## Carrière opérationnelle\nEn décembre 2006, l''I-View remporte l''appel d''offres JP129 pour fournir un drone de reconnaissance aux forces australiennes. Le contrat est annulé en septembre 2008 pour des problèmes techniques, avant toute livraison. Dans un contrat de 50 millions de dollars, IAI fournit ensuite à la Russie plusieurs de ses drones, dont le Bird-Eye 400, le I-View Mk150 et le Searcher Mk II, soit huit systèmes au total pour l''I-View.\n\n## Place dans l''histoire\nL''I-View a été décliné en plusieurs versions (Mk50, Mk150, Mk250), chacune pour un échelon différent, de la brigade à la section. Promu aussi pour l''alerte aux incendies de forêt sous le nom de **FireBird**, il reste surtout connu pour son contrat australien avorté et pour une vente à la Russie, présentée comme la première vente israélienne de plates-formes militaires à ce pays.',
    E'## Genesis\nThe **I-View** ("Eye-View" in some sources) is a small tactical reconnaissance drone developed in Israel in the early 2000s by **Israel Aerospace Industries**. Like other IAI drones, it has fixed landing gear and a 25 hp piston engine.\n\n## Design\nThe layout is conventional: low wings, V tail, two-blade tractor propeller. The aircraft is 2.90 m long with a 3.96 m wingspan and weighs 104 kg; its 25 hp Dale DH-290 engine gives 185 km/h and more than six hours'' flight, up to 1,500 m. It takes off and lands on a rough strip, or by catapult and parachute, carrying 14 kg of sensors and cameras. It is designed for short-range surveillance, reconnaissance, target acquisition and artillery adjustment.\n\n## Operational career\nIn December 2006 the I-View won the JP129 tender to supply a reconnaissance drone to the Australian forces. The contract was cancelled in September 2008 over technical problems, before any delivery. Under a $50 million deal, IAI then supplied Russia with several of its drones, including the Bird-Eye 400, the I-View Mk150 and the Searcher Mk II, eight systems in all for the I-View.\n\n## Place in history\nThe I-View came in several versions (Mk50, Mk150, Mk250), each for a different echelon, from brigade to platoon. Also promoted for forest-fire warning as the **FireBird**, it is remembered mainly for its aborted Australian contract and for a sale to Russia, described as the first Israeli sale of military platforms to that country.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    NULL,
    NULL,
    NULL,
    185,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI I-View'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.9,
  wingspan          = 3.96,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 104,
  service_ceiling   = 1500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Dale DH-290 (25 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **I-View Mk50, Mk150 et Mk250** : versions de la gamme, chacune destinée à un échelon différent (brigade, section...)\n- **I-View Mk150** : drone tactique compris dans la vente à la Russie\n- **FireBird** : version civile promue pour l''alerte aux incendies de forêt',
  variants_en       = E'- **I-View Mk50, Mk150 and Mk250**: versions of the range, each for a different echelon (brigade, platoon...)\n- **I-View Mk150**: tactical drone included in the sale to Russia\n- **FireBird**: civil version promoted for forest-fire warning',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/IAI_I-View',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/IAI_I-View',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Jastrow',
  image_licence     = 'Public domain'
WHERE name = 'IAI I-View';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI I-View';
