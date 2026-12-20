-- IAI Panther
--
-- Photo : IAI Panther, display at Singapore Airshow 2012.jpg
--   licence CC BY-SA 3.0 — Vivawariors
--   https://commons.wikimedia.org/wiki/File:IAI_Panther,_display_at_Singapore_Airshow_2012.jpg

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
    'IAI Panther',
    'IAI Panther',
    'IAI Panther',
    'IAI Panther',
    'Convertible à rotors basculants électriques, décollage sans piste pour les forces tactiques',
    'Electric tilt-rotor drone that takes off without a runway for tactical forces',
    '/assets/airplanes/iai-panther.jpg',
    E'## Genèse\nLe **Panther** est un drone à rotors basculants produit par **Israel Aerospace Industries**. Il est présenté le 5 octobre 2010 lors d''une conférence des forces terrestres israéliennes à Latrun, puis à l''exposition de l''Association of the US Army à Washington. IAI annonce alors qu''il est évalué par des forces spéciales étrangères et attend sa mise en service pour 2011.\n\n## Conception\nSon système de propulsion à rotors basculants, breveté par IAI, lui permet de décoller et de se poser sans piste sur un terrain non préparé. Trois moteurs électriques très silencieux le propulsent : deux basculants, un troisième fournissant la sustentation supplémentaire au vol stationnaire, au décollage et à l''atterrissage. Un pilote automatique commande la transition entre les positions des rotors. Pesant environ 65 kg, il a un rayon d''action de plus de 60 km et peut patrouiller environ six heures à 3 000 m, avec un capteur électro-optique et infrarouge Mini-POP, stabilisé, doté d''un télémètre laser et d''un pointeur ou d''un désignateur.\n\n## Carrière opérationnelle\nDeux opérateurs pilotent l''appareil depuis un poste de commande, l''un le conduisant et supervisant les missions, l''autre gérant le poste ; décollages et atterrissages sont automatiques. Les textes disponibles ne citent pas d''engagement ni de client confirmé. Une version réduite, le **Mini-Panther**, pèse 12 kg, vole environ deux heures et se commande depuis un poste porté dans deux sacs à dos.\n\n## Place dans l''histoire\nEn octobre 2015, IAI dévoile le **FE-Panther**, à propulsion hybride : moteurs électriques basculants pour le vol vertical, moteur à combustion pour la croisière. Il ne pèse que 67 kg, avec 33 % d''endurance en plus pour la même charge de 6 kg. IAI signe un protocole d''accord avec la société sud-coréenne Hankuk Carbon pour le proposer à la Corée du Sud.',
    E'## Genesis\nThe **Panther** is a tilt-rotor drone produced by **Israel Aerospace Industries**. It was unveiled on 5 October 2010 at an Israeli land forces conference at Latrun, then shown at the Association of the US Army exhibition in Washington. IAI said it was being evaluated by foreign special forces and expected it to be operational in 2011.\n\n## Design\nIts tilt-rotor propulsion system, patented by IAI, lets it take off and land without a runway on unprepared ground. Three ultra-quiet electric motors drive it: two tilting, a third providing extra lift for hovering, take-off and landing. An automatic flight-control system manages the transition between rotor positions. Weighing roughly 65 kg, it has an operational radius of over 60 km and can loiter for about six hours at 3,000 m, with a stabilised Mini-POP electro-optical and infrared sensor fitted with a laser rangefinder and a pointer or designator.\n\n## Operational career\nTwo operators control the aircraft from a control station, one flying it and overseeing missions, the other managing the station; take-offs and landings are automatic. The available texts cite no engagement or confirmed customer. A smaller version, the **Mini-Panther**, weighs 12 kg, flies about two hours and is controlled from a station carried in two backpacks.\n\n## Place in history\nIn October 2015 IAI unveiled the **FE-Panther**, with hybrid propulsion: tilting electric motors for vertical flight, a combustion engine for cruising. It weighs only 67 kg, with 33 per cent more endurance for the same 6 kg payload. IAI signed a memorandum of understanding with the South Korean company Hankuk Carbon to offer it to South Korea.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Panther'), (SELECT id FROM tech WHERE name = 'Rotors basculants')),
((SELECT id FROM airplanes WHERE name = 'IAI Panther'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Panther'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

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
  combat_radius     = 60,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Trois moteurs électriques (deux basculants, un de sustentation)',
  engine_count      = 3,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Panther** : version de base, trois moteurs électriques, environ 65 kg, six heures d''endurance\n- **Mini-Panther** : version réduite de 12 kg, environ deux heures, commandée depuis un poste porté sur le dos\n- **FE-Panther** : version hybride dévoilée en octobre 2015, 67 kg, endurance accrue de 33 %',
  variants_en       = E'- **Panther**: baseline version, three electric motors, about 65 kg, six hours'' endurance\n- **Mini-Panther**: 12 kg smaller version, about two hours, controlled from a backpack station\n- **FE-Panther**: hybrid version unveiled in October 2015, 67 kg, endurance up 33 per cent',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/IAI_Panther',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Vivawariors',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'IAI Panther';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI Panther';
