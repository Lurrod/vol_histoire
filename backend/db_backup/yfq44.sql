-- Anduril YFQ-44A Fury (FQ-44A)
--
-- Photo : YFQ-44A - Collaborative Combat Aircraft (CCA) program.jpg
--   licence Public domain — Secretary of the Air Force Public Affairs
--   https://commons.wikimedia.org/wiki/File:YFQ-44A_-_Collaborative_Combat_Aircraft_(CCA)_program.jpg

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
    'Anduril YFQ-44A Fury',
    'Anduril YFQ-44A Fury',
    'Anduril YFQ-44A Fury (FQ-44A)',
    'Anduril YFQ-44A Fury (FQ-44A)',
    'Né pour jouer l''ennemi à l''entraînement, devenu ailier sans pilote des chasseurs de l''US Air Force',
    'Born to play the enemy in training, now an uncrewed wingman for US Air Force fighters',
    '/assets/airplanes/yfq44-fury.jpg',
    E'## Genèse\nLe Fury n''a pas été dessiné pour l''US Air Force. **Blue Force Technologies** le conçoit d''abord comme une plateforme d''« agresseur » chargée de simuler des menaces de haut niveau à l''entraînement, sous les noms successifs de **Grackle** puis **REDmedium**. En 2023, **Anduril Industries** rachète l''entreprise et adapte l''appareil au programme **CCA** (*Collaborative Combat Aircraft*), qui cherche des drones capables d''épauler les chasseurs pilotés en combat aérien. Il est retenu pour le premier incrément aux côtés du **General Atomics YFQ-42A**.\n\n## Conception\nLe Fury a l''allure d''un petit chasseur, environ deux fois plus petit qu''un F-16 : 6,1 m de long, 5,2 m d''envergure, des ailes trapézoïdales en flèche, une entrée d''air sous le nez, un empennage cruciforme à plans horizontaux monoblocs et une seule dérive. Un turboréacteur double flux **Williams FJ44-4M** de 17,8 kN le pousse jusqu''à Mach 0,95 et 15 200 m, pour 2 270 kg au décollage. Il encaisse 9 g et en soutient 4,5 vers 6 100 m. Ses armes sont accrochées à l''extérieur, jusqu''à quatre missiles **AIM-120 AMRAAM** sur deux stations. Bon marché sans être consommable, il doit apporter une « masse abordable » aux F-15EX, F-22, F-35 et au futur F-47.\n\n## Essais\nUne maquette est exposée en septembre 2024, et la désignation YFQ-44A est attribuée lors du symposium 2025 de l''Air & Space Forces Association. Attendu pour l''été 2025, le premier vol glisse au 31 octobre 2025 ; au moins trois prototypes sont construits. Le 17 juin 2026, l''US Air Force retient le Fury et le YFQ-42 pour une première commande de série : 150 FQ-44 et FQ-42 au total doivent être construits d''ici 2030. En septembre 2026, l''armée de l''air lui attribue officiellement le nom de Fury. Aucun appareil n''est en service au 27 novembre 2026.\n\n## Place dans l''histoire\nAvec le YFQ-42A, le Fury est l''un des deux lauréats du premier incrément du programme CCA et l''un des deux premiers à recevoir une commande de série. Son parcours résume l''idée du programme : un appareil d''abord pensé pour jouer l''ennemi, assez simple et bon marché pour être produit en nombre, devenu un ailier armé que les chasseurs pilotés emmèneront au combat.',
    E'## Genesis\nThe Fury was not drawn up for the US Air Force. **Blue Force Technologies** first designed it as an ''aggressor'' platform to simulate high-end threats in training, under the successive names **Grackle** and **REDmedium**. In 2023 **Anduril Industries** bought the company and adapted the aircraft for the **CCA** (*Collaborative Combat Aircraft*) programme, which sought drones able to back up crewed fighters in air combat. It was selected for the first increment alongside the **General Atomics YFQ-42A**.\n\n## Design\nThe Fury looks like a small fighter, roughly half the size of an F-16: 6.1 m long, a 5.2 m span, swept trapezoidal wings, a chin intake, a cruciform tail with stabilators and a single fin. A **Williams FJ44-4M** turbofan of 17.8 kN drives it to Mach 0.95 and 15,200 m, at 2,270 kg for take-off. It can pull 9 g and sustain 4.5 g at about 6,100 m. Its weapons hang outside, up to four **AIM-120 AMRAAM** missiles on two stations. Cheap without being expendable, it is meant to bring ''affordable mass'' to the F-15EX, F-22, F-35 and the future F-47.\n\n## Testing\nA mock-up was shown in September 2024, and the YFQ-44A designation was given at the 2025 Air & Space Forces Association symposium. Expected in summer 2025, the first flight slipped to 31 October 2025; at least three prototypes have been built. On 17 June 2026 the US Air Force selected the Fury and the YFQ-42 for an initial production contract: 150 FQ-44s and FQ-42s in all are to be built by 2030. In September 2026 the service officially gave it the name Fury. No aircraft was in service as of 27 November 2026.\n\n## Place in history\nWith the YFQ-42A, the Fury is one of the two winners of the first increment of the CCA programme and one of the first two to receive a production order. Its path sums up the idea behind the programme: an aircraft first conceived to play the enemy, simple and cheap enough to be built in numbers, turned into an armed wingman that crewed fighters will take into combat.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2025-10-31',
    NULL,
    1009,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AND'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En développement',
    'In development'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Anduril YFQ-44A Fury'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Anduril YFQ-44A Fury'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.1,
  wingspan          = 5.2,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2270,
  service_ceiling   = 15200,
  climb_rate        = NULL,
  g_limit_pos       = 9,
  g_limit_neg       = -3,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Williams FJ44-4M',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 17.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Grackle / REDmedium** : avion « agresseur » de Blue Force Technologies, à l''origine du Fury\n- **YFQ-44A** : prototype d''essais de l''US Air Force, premier vol le 31 octobre 2025\n- **FQ-44A** : version de série retenue le 17 juin 2026',
  variants_en       = E'- **Grackle / REDmedium**: Blue Force Technologies aggressor design, the origin of the Fury\n- **YFQ-44A**: US Air Force test prototype, first flight on 31 October 2025\n- **FQ-44A**: production version selected on 17 June 2026',

  -- Strate 4 : qualitatif
  nickname          = 'Fury',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Anduril_YFQ-44',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Anduril_FQ-44_Fury',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Secretary of the Air Force Public Affairs, U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Anduril YFQ-44A Fury';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Anduril YFQ-44A Fury';
