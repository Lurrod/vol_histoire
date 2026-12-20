-- WB Electronics Warmate
--
-- Photo : WB Electronics Warmate.jpg
--   licence CC BY-SA 4.0 — Reise Reise
--   https://commons.wikimedia.org/wiki/File:WB_Electronics_Warmate.jpg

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
    'WB Electronics Warmate',
    'WB Electronics Warmate',
    'WB Electronics Warmate',
    'WB Electronics Warmate',
    'La munition rôdeuse polonaise à moteur électrique, livrée à l''Ukraine et à l''Inde',
    'The Polish electric-powered loitering munition, supplied to Ukraine and India',
    '/assets/airplanes/wb-electronics-warmate.jpg',
    E'## Genèse\nLe **Warmate** est une famille de munitions rôdeuses développée par le groupe polonais **WB Group** (WB Electronics) et entrée en production initiale en 2016. Pensé pour la troupe au contact, il se range parmi les drones d''attaque à usage unique : il cherche sa cible, puis la frappe.\n\n## Conception\nLe modèle de base mesure 1,1 m pour environ 1,6 m d''envergure et pèse 5,7 kg au décollage, dont 1,4 kg de charge. Un moteur électrique lui donne 80 km/h en croisière et jusqu''à 150 km/h à l''attaque, sur 30 km et pendant une heure. Il reçoit au choix une ogive à fragmentation, à charge creuse ou thermobarique, et peut agir en essaim. Le suivi vidéo automatique achève la frappe même si la liaison est perdue. La déclinaison **Warmate-R** est une version de reconnaissance, **Warmate-TL** se tire depuis un tube, et la génération « 3.0 » ajoute 70 minutes d''autonomie et des gouvernes supplémentaires.\n\n## Carrière opérationnelle\nLa Pologne l''engage dans ses forces armées, ses forces spéciales et sa défense territoriale. Après l''**invasion russe de l''Ukraine** de 2022, la Pologne en livre plusieurs exemplaires à l''armée ukrainienne, par transferts entre États et par collectes privées. Le Warmate aurait aussi participé aux frappes indo-pakistanaises de 2025, l''Inde en détenant une centaine d''exemplaires. Parmi ses autres utilisateurs figurent les Émirats arabes unis, la Turquie, la Géorgie, qui le produit sur place, et l''Armée nationale libyenne.\n\n## Place dans l''histoire\nLe **Warmate 2**, plus lourd (30 kg), emporte une ogive de 5 kg et vole jusqu''à 240 km. Deux nouveaux modèles, le 8X et le 30, sont présentés au salon MSPO en 2026. La Corée du Sud a commandé près de deux cents Warmate 3.',
    E'## Genesis\nThe **Warmate** is a family of loitering munitions developed by the Polish **WB Group** (WB Electronics) and entering initial production in 2016. Designed for troops in contact, it belongs to the one-way attack drones: it searches for its target, then strikes it.\n\n## Design\nThe baseline model is 1.1 m long with a wingspan of about 1.6 m and weighs 5.7 kg at take-off, including a 1.4 kg payload. An electric motor gives it 80 km/h cruise and up to 150 km/h in the attack, over 30 km and for an hour. It takes a fragmentation, shaped-charge or thermobaric warhead as required, and can work in a swarm. Automatic video tracking completes the strike even if the link is lost. The **Warmate-R** is a reconnaissance version, the **Warmate-TL** is tube-launched, and the "3.0" generation adds 70 minutes of endurance and extra control surfaces.\n\n## Operational career\nPoland uses it in its armed forces, special forces and territorial defence force. After the 2022 **Russian invasion of Ukraine**, Poland supplied several to the Ukrainian army, through transfers between states and private fundraisers. The Warmate also took part in the 2025 India-Pakistan strikes, India holding about a hundred. Other users include the United Arab Emirates, Turkey, Georgia, which produces it locally, and the Libyan National Army.\n\n## Place in history\nThe heavier **Warmate 2** (30 kg) carries a 5 kg warhead and flies up to 240 km. Two new models, the 8X and the 30, were unveiled at the MSPO fair in 2026. South Korea has ordered nearly two hundred Warmate 3.',
    (SELECT id FROM countries WHERE code = 'POL'),
    NULL,
    NULL,
    '2016-01-01',
    150,
    30,
    (SELECT id FROM manufacturer WHERE code = 'WBE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'WB Electronics Warmate'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'WB Electronics Warmate'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'WB Electronics Warmate'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'WB Electronics Warmate'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'WB Electronics Warmate'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine')),
((SELECT id FROM airplanes WHERE name = 'WB Electronics Warmate'), (SELECT id FROM wars WHERE name = 'Conflit indo-pakistanais de 2025'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.1,
  wingspan          = 1.6,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 4,
  mtow              = 5.7,
  service_ceiling   = 3000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique',
  engine_count      = 1,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 2016,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 7,
  variants          = E'- **Warmate** : version de base, 5,7 kg, 30 km de portée\n- **Warmate-R** : version de reconnaissance sur le même fuselage\n- **Warmate-TL** : version lancée depuis un tube\n- **Warmate 2** : version plus lourde, 30 kg, ogive de 5 kg, jusqu''à 240 km\n- **Warmate 8X et 30** : modèles présentés au salon MSPO en 2026',
  variants_en       = E'- **Warmate**: baseline version, 5.7 kg, 30 km range\n- **Warmate-R**: reconnaissance version on the same fuselage\n- **Warmate-TL**: tube-launched version\n- **Warmate 2**: heavier version, 30 kg, 5 kg warhead, up to 240 km\n- **Warmate 8X and 30**: models unveiled at the MSPO fair in 2026',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/WB_Electronics_Warmate',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Reise Reise',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'WB Electronics Warmate';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'WB Electronics Warmate';
