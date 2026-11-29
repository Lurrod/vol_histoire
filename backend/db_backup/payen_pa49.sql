-- Payen Pa 49 Katy
--
-- Photo : Payen PA49 Katy F-WGVA, Musee de L'Air Le Bourget.jpg
--   licence CC BY 2.0 — kitmasterbloke
--   https://commons.wikimedia.org/wiki/File:Payen_PA49_Katy_F-WGVA,_Musee_de_L%27Air_Le_Bourget.jpg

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
    'Payen Pa.49',
    'Payen Pa.49',
    'Payen Pa 49 Katy',
    'Payen Pa 49 Katy',
    'Un delta en bois de 5 m d''envergure, plus petit avion à réaction de son temps',
    'A wooden delta with a 5 m span, the smallest jet aircraft of its day',
    '/assets/airplanes/payen-pa49.jpg',
    E'## Genèse\n**Roland Payen** est un pionnier des avions sans empennage horizontal et des ailes delta : avant la Seconde Guerre mondiale, il a déjà construit deux appareils de cette formule, un avion léger et un chasseur. Le Pa 49 Katy est sa première réalisation d''après-guerre, un petit avion expérimental destiné à étudier une aile delta propulsée par un turboréacteur. C''est le premier avion français de ce genre, et le plus petit avion à réaction de son époque : 5,16 m d''envergure, 5,10 m de long et 457 kg à vide.\n\n## Conception\nEntièrement en bois, le Katy n''a pas de plan horizontal séparé. Son bord d''attaque est en flèche d''environ 55°, mais, contrairement à un delta classique au bord de fuite droit, son bord de fuite est lui aussi en flèche, d''environ 30°, et porte des gouvernes sur toute l''envergure : profondeur à l''intérieur, ailerons à l''extérieur. L''aile se fond dans le fuselage, avec de petites entrées d''air dans le bord d''attaque pour le **Turbomeca Palas** de 1,47 kN. La longue dérive, en flèche d''environ 75°, part juste derrière le poste. Montré d''abord sur un train monotrace bas avec des patins en bout d''aile, l''avion vole finalement sur un train tricycle fixe non caréné.\n\n## Essais\nDevenu Pa 49A, il fait son premier vol le 22 janvier 1954 à Melun-Villaroche, piloté par **Tony Ochsenbein**, un pilote peu expérimenté qui n''avait que 30 minutes de vol sur avion à réaction. Après dix heures d''essais du constructeur, il est évalué en avril 1954 au **Centre d''essais en vol** de Brétigny-sur-Orge, qui établit ses aptitudes à la voltige. On lui monte une gouverne de direction fendue qui s''ouvre en V et sert d''aérofrein, conçue par Fléchair, une société fondée par Payen. Au salon du Bourget de 1957, jambes de train carénées et roues principales sous carénage, il devient le Pa 49B.\n\n## Place dans l''histoire\nUne version à train escamotable est envisagée, sans suite. À la fin des essais, en 1958, Payen offre l''avion au **musée de l''Air et de l''Espace** du Bourget. Il continue de dessiner des avions à aile delta : ses projets Pa 71 et Pa 149 des années 1970 descendent directement du Katy.',
    E'## Genesis\n**Roland Payen** was a pioneer of tailless and delta-winged aircraft: before the Second World War he had already built two designs of this kind, a light aircraft and a fighter. The Pa 49 Katy was his first post-war design, a small experimental aircraft built to study a delta wing powered by a turbojet. It was the first French aircraft of its kind and the smallest jet aircraft of its day: 5.16 m in span, 5.10 m long and 457 kg empty.\n\n## Design\nBuilt entirely of wood, the Katy had no separate horizontal stabiliser. Its leading edge was swept at about 55°, but, unlike a classic delta with a straight trailing edge, its trailing edge was also swept, at about 30°, and carried full-span control surfaces: elevators inboard, ailerons outboard. The wing blended into the fuselage, with small leading-edge intakes for the 1.47 kN **Turbomeca Palas**. The long fin, swept at about 75°, began just behind the cockpit. First shown on a low bicycle undercarriage with wingtip skids, the aircraft eventually flew on a fixed, unfaired tricycle undercarriage.\n\n## Testing\nAs the Pa 49A, it made its first flight on 22 January 1954 at Melun-Villaroche, flown by **Tony Ochsenbein**, a fairly inexperienced pilot with only 30 minutes on jets. After ten hours of manufacturer''s testing, it was assessed in April 1954 by the **Centre d''Essais en Vol** at Brétigny-sur-Orge, which established its aerobatic ability. It was fitted with a split rudder that opened into a V as an airbrake, designed by Fléchair, a company founded by Payen. At the 1957 Paris Air Show, with faired undercarriage legs and spatted main wheels, it became the Pa 49B.\n\n## Place in history\nA version with retractable undercarriage was planned but never built. When flight testing ended in 1958, Payen gave the aircraft to the **Musée de l''Air et de l''Espace** at Le Bourget. He went on designing delta-winged aircraft: his Pa 71 and Pa 149 projects of the 1970s were direct developments of the Katy.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    NULL,
    '1954-01-22',
    NULL,
    500,
    450,
    (SELECT id FROM manufacturer WHERE code = 'PAY'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Payen Pa.49'), (SELECT id FROM tech WHERE name = 'Aile delta'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Payen Pa.49'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 5.1,
  wingspan          = 5.16,
  height            = 2.5,
  wing_area         = NULL,
  empty_weight      = 457,
  mtow              = 650,
  service_ceiling   = 8500,
  climb_rate        = 5.8,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Palas',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 1.47,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Pa 49** : configuration d''origine, train monotrace bas et patins en bout d''aile\n- **Pa 49A** : train tricycle fixe non caréné, premier vol le 22 janvier 1954, puis aérofrein Fléchair à dérive fendue\n- **Pa 49B** : jambes de train carénées et roues sous carénage, présenté au salon du Bourget de 1957\n- **Pa 71 / Pa 149** : projets d''avions à aile delta des années 1970 dérivés du Katy',
  variants_en       = E'- **Pa 49**: original configuration, low bicycle undercarriage and wingtip skids\n- **Pa 49A**: fixed, unfaired tricycle undercarriage, first flown on 22 January 1954, later fitted with a Fléchair split-rudder airbrake\n- **Pa 49B**: faired undercarriage legs and spatted wheels, shown at the 1957 Paris Air Show\n- **Pa 71 / Pa 149**: 1970s delta-wing projects derived from the Katy',

  -- Strate 4 : qualitatif
  nickname          = 'Katy',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Payen_Pa_49',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'kitmasterbloke',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Payen Pa.49';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Payen Pa.49';
