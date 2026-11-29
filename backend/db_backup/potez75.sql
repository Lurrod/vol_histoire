-- Potez 75
--
-- Photo : Potez 75 F-WGVK Le Bourget 05.57.jpg
--   licence CC BY 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:Potez_75_F-WGVK_Le_Bourget_05.57.jpg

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
    'Potez 75',
    'Potez 75',
    'Potez 75',
    'Potez 75',
    'Le bipoutre d''appui à hélice propulsive conçu pour tirer le missile SS.10, commandé à 115 puis annulé',
    'The twin-boom pusher built to fire the SS.10 missile: 115 ordered, then the order cancelled',
    '/assets/airplanes/potez-75.jpg',
    E'## Genèse\nLe Potez 75 est l''œuvre de la **société Potez** reconstituée, héritière de l''entreprise fondée par **Henry Potez** en 1919. Conçu en 1951, il répond à un besoin précis : un avion simple et bon marché, servant de plate-forme de lancement au missile antichar filoguidé **Nord SS.10**, et plus largement à l''appui au sol et à l''observation dans les conflits coloniaux.\n\n## Conception\nEntièrement métallique, l''appareil a un moteur propulsif, un **Potez 8D.32** à huit cylindres en V inversé de 480 kW, qui entraîne une hélice tripale à pas variable. Deux poutres partant du bas du fuselage arrière portent les deux dérives et le plan horizontal, et le train tricycle est fixe. L''opérateur des missiles est installé dans le nez, le pilote dans une petite cabine supérieure juste derrière. À l''origine, le poste de l''opérateur n''a que des hublots et celui du pilote est ouvert ; des modifications ferment ensuite la place du pilote et vitrent entièrement le nez pour dégager la vue de l''opérateur. L''avion porte quatre mitrailleuses de 7,5 mm dans le bas du nez et huit roquettes sous les ailes, et décolle en 290 m.\n\n## Essais\nLe prototype vole le 10 juin 1953 sous l''immatriculation d''essai F-ZWSA, puis F-WGVK et enfin, en militaire, F-MAFY. Essayé par les militaires, il est jugé insatisfaisant comme lanceur de missiles. Transformé en avion d''attaque au sol léger, il est expérimenté pendant la **guerre d''Algérie** et y excelle : en 1956, 15 avions de présérie et 100 de série sont commandés. La commande est annulée dès l''année suivante, victime des réductions du budget de la défense.\n\n## Place dans l''histoire\nLe prototype est exposé au salon du Bourget en mai 1957, puis sert d''avion de liaison jusqu''à un atterrissage forcé, le 16 septembre 1958, après lequel il est ferraillé. Seul exemplaire construit, le Potez 75 reste le témoin d''une idée de son époque : un avion d''appui simple et peu coûteux, taillé pour les conflits coloniaux et capable d''emporter des missiles antichars.',
    E'## Genesis\nThe Potez 75 was the work of the reformed **Potez company**, heir to the firm founded by **Henry Potez** in 1919. Designed in 1951, it met a precise need: a simple, cheap aircraft serving as a launch platform for the **Nord SS.10** wire-guided anti-tank missile, and more broadly for ground support and observation in colonial conflicts.\n\n## Design\nOf all-metal construction, the aircraft had a pusher engine, a 480 kW **Potez 8D.32** inverted V-8, driving a three-bladed variable-pitch propeller. Two booms running from the lower rear fuselage carried the twin fins and tailplane, and the tricycle undercarriage was fixed. The missile operator sat in the nose, the pilot in a small upper cabin just behind. At first the operator''s position had only windows and the pilot''s was open; later modifications enclosed the pilot''s position and fully glazed the nose to improve the operator''s view. The aircraft carried four 7.5 mm machine guns in the lower nose and eight rockets under the wings, and needed a take-off run of only 290 m.\n\n## Testing\nThe prototype first flew on 10 June 1953 with the test registration F-ZWSA, later becoming F-WGVK and finally the military F-MAFY. Tested by the French military, it was found unsatisfactory as a missile platform. Converted into a light ground attack aircraft, it was tried out in the **Algerian War** and excelled in that role: in 1956, 15 pre-production and 100 production aircraft were ordered. The order was cancelled the following year as part of defence budget cuts.\n\n## Place in history\nThe prototype was exhibited at the Paris Air Show in May 1957, then used as a liaison aircraft until a crash landing on 16 September 1958, after which it was scrapped. The only example built, the Potez 75 remains a witness to an idea of its time: a simple, inexpensive support aircraft, tailored to colonial conflicts and able to carry anti-tank missiles.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1951-01-01',
    '1953-06-10',
    NULL,
    294,
    660,
    (SELECT id FROM manufacturer WHERE code = 'POT'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Potez 75'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.16,
  wingspan          = 13.1,
  height            = 2.75,
  wing_area         = 28.7,
  empty_weight      = 1780,
  mtow              = 2865,
  service_ceiling   = 8600,
  climb_rate        = 5.8,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Potez 8D.32 (653 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en V',
  engine_type_en    = 'V engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Potez 75 (F-ZWSA)** : configuration d''origine, poste du pilote ouvert et nez à hublots pour l''opérateur de SS.10\n- **Potez 75 modifié (F-WGVK)** : poste du pilote fermé et nez entièrement vitré, exposé au Bourget en mai 1957\n- **Version d''attaque au sol (F-MAFY)** : quatre mitrailleuses de 7,5 mm et huit roquettes, essayée en Algérie\n- **Série commandée en 1956** : 15 avions de présérie et 100 de série, commande annulée en 1957',
  variants_en       = E'- **Potez 75 (F-ZWSA)**: original configuration, open pilot''s position and windowed nose for the SS.10 operator\n- **Modified Potez 75 (F-WGVK)**: enclosed pilot''s position and fully glazed nose, shown at Le Bourget in May 1957\n- **Ground attack version (F-MAFY)**: four 7.5 mm machine guns and eight rockets, tried out in Algeria\n- **1956 production order**: 15 pre-production and 100 production aircraft, cancelled in 1957',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Potez_75',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Potez_75',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Potez 75';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Potez 75';
