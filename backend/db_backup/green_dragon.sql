-- IAI Green Dragon
--
-- Photo : Green Dragon Loitering Munition at ADAS 2018.jpg
--   licence CC BY-SA 4.0 — Rhk111
--   https://commons.wikimedia.org/wiki/File:Green_Dragon_Loitering_Munition_at_ADAS_2018.jpg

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
    'IAI Green Dragon',
    'IAI Green Dragon',
    'IAI Green Dragon',
    'IAI Green Dragon',
    'Munition rôdeuse de 15 kg, lancée à douze ou seize depuis un conteneur scellé',
    'A 15 kg loitering munition fired in salvos of twelve to sixteen from a sealed canister',
    '/assets/airplanes/green-dragon.jpg',
    E'## Genèse\nLe **Green Dragon** est une munition rôdeuse, ou drone suicide, développée par **Israel Aerospace Industries**. Il est dévoilé au public en 2016. Il prolonge les munitions rôdeuses déjà conçues par IAI, le **Harpy** et le **Harop**.\n\n## Conception\nPeu coûteux, l''engin pèse 15 kg à vide et peut tourner 1 h 30 dans un rayon de 40 à 50 km avant de fondre sur sa cible avec une charge de 3 kg, silencieusement et avec une précision inférieure au mètre. Il a des ailes hautes et une queue en V orientée vers le bas ; un moteur électrique, qui réduit beaucoup sa signature sonore, entraîne une hélice propulsive à l''arrière. Une caméra jour-nuit et thermique est montée sous le nez, et un lancement assisté par fusée (JATO) l''envoie en l''air.\n\n## Carrière opérationnelle\nLes textes disponibles ne citent aucun engagement. Le Green Dragon peut être tiré d''un petit véhicule, par un conteneur scellé de 1,7 m renfermant 12 à 16 engins. Israël a aussi installé des lanceurs de 12 Green Dragon sur ses patrouilleurs de classe Sa''ar 4.5. Le constructeur indique qu''un engin peut être récupéré si sa mission est abandonnée, sans dire par quel moyen.\n\n## Place dans l''histoire\nSi cette récupération est avérée, elle répondrait à un défaut des munitions rôdeuses : leur perte à chaque emploi, qui pèse sur le coût et limite leur usage en reconnaissance.',
    E'## Genesis\nThe **Green Dragon** is a loitering munition, or suicide drone, developed by **Israel Aerospace Industries**. It was unveiled to the public in 2016. It extends the loitering munitions IAI had already designed, the **Harpy** and the **Harop**.\n\n## Design\nLow-cost, it weighs 15 kg empty and can loiter for 1.5 hours within 40 to 50 km before diving on its target with a 3 kg warhead, silently and with less than one metre of error. It has high wings and a downward-pointing V tail; an electric motor, which greatly reduces its noise signature, turns a pusher propeller at the rear. A day-night and thermal camera is mounted under the nose, and a jet-assisted take-off (JATO) launches it.\n\n## Operational career\nThe available texts cite no engagement. The Green Dragon can be fired from a small vehicle, through a sealed 1.7 m canister holding 12 to 16 units. Israel has also fitted launchers for 12 Green Dragons on its Sa''ar 4.5-class patrol boats. The maker states that a unit can be recovered if its mission is aborted, without saying how.\n\n## Place in history\nIf this recovery is real, it would answer a weakness of loitering munitions: their loss at each use, which weighs on cost and limits their value for reconnaissance.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    NULL,
    NULL,
    NULL,
    NULL,
    40,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Green Dragon'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Green Dragon'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 15,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique (hélice propulsive)',
  engine_count      = 1,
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
  variants          = E'- **Green Dragon** : munition rôdeuse de base, charge de 3 kg, 1 h 30 d''endurance\n- **Lanceur terrestre** : conteneur scellé de 1,7 m pour 12 à 16 engins, tiré d''un petit véhicule\n- **Lanceur naval** : lanceur de 12 engins installé sur les patrouilleurs de classe Sa''ar 4.5',
  variants_en       = E'- **Green Dragon**: baseline loitering munition, 3 kg warhead, 1.5 hours'' endurance\n- **Land launcher**: sealed 1.7 m canister for 12 to 16 units, fired from a small vehicle\n- **Naval launcher**: 12-round launcher fitted on Sa''ar 4.5-class patrol boats',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/IAI_Green_Dragon',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/IAI_Green_Dragon',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Rhk111',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'IAI Green Dragon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI Green Dragon';
