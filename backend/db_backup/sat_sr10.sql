-- KB SAT SR-10
--
-- Photo : SAT SR-10 in flight 1.jpg
--   licence CC BY-SA 4.0 — Juergen Schiffmann
--   https://commons.wikimedia.org/wiki/File:SAT_SR-10_in_flight_1.jpg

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
    'KB SAT SR-10',
    'KB SAT SR-10',
    'KB SAT SR-10',
    'KB SAT SR-10',
    'Entraîneur à réaction russe à aile en flèche inversée, resté à l''état de prototype unique',
    'Russian jet trainer with forward-swept wings that never went beyond a single prototype',
    '/assets/airplanes/kb-sat-sr10.jpg',
    E'## Genèse\nLe bureau d''études russe **KB SAT** (*Sovremennye Aviatsionnye Tekhnologii*, « technologies aéronautiques modernes ») commence en 2007 à travailler sur un avion d''entraînement et de sport à réaction monomoteur, le **SR-10**, dont il montre une maquette au salon MAKS de Joukovski en août 2009. En 2014, l''appareil est proposé pour un besoin d''entraîneur de base de l''armée de l''air russe, mais c''est le **Yak-152**, à moteur à pistons, qui l''emporte. KB SAT poursuit malgré tout, en présentant le SR-10 comme un entraîneur intermédiaire entre le Yak-152 et le **Yak-130**, et comme un produit d''exportation.\n\n## Conception\nC''est un monoplan à aile médiane, entièrement en matériaux composites, dont l''aile est en flèche inversée de 10°. Les deux membres d''équipage sont assis en tandem. Le prototype reçoit un turboréacteur double flux **Ivchenko AI-25V** de 16,87 kN, modification de l''AI-25TL ; des moteurs russes plus modernes, comme l''**AL-55** de NPO Saturn, sont proposés pour la série. Les performances annoncées sont une vitesse de 900 km/h, une distance franchissable de 1 500 km, un plafond de 6 000 m et des facteurs de charge de +10 et −8 g.\n\n## Essais\nLe premier prototype effectue son vol inaugural le 25 décembre 2015. En juillet 2017, KB SAT annonce une version sans pilote, l''**AR-10 Argument**. En septembre 2018, selon la presse, le gouvernement russe n''a débloqué aucun fonds pour lancer la production destinée à l''armée de l''air, et KB SAT suspend tous les travaux sur le projet. Le 19 septembre 2020, l''unique prototype participe tout de même à la « course aérienne russe », disputée sur l''aérodrome d''Oreshkovo, dans l''oblast de Kalouga.\n\n## Place dans l''histoire\nLe SR-10 n''a pas dépassé le prototype : l''armée de l''air russe a préféré un entraîneur à hélice, puis l''État n''a pas financé la série. Il reste un entraîneur à réaction léger à aile en flèche inversée, que son constructeur voulait placer entre le Yak-152 et le Yak-130.',
    E'## Genesis\nThe Russian design bureau **KB SAT** (*Sovremennye Aviatsionnye Tekhnologii*, ''Modern Aircraft Technologies'') began work in 2007 on a single-engine jet trainer and sport aircraft, the **SR-10**, a mock-up of which it showed at the MAKS airshow at Zhukovsky in August 2009. In 2014 the aircraft was offered for a Russian Air Force basic-trainer requirement, but the piston-engined **Yak-152** won. KB SAT carried on regardless, presenting the SR-10 as an intermediate trainer between the Yak-152 and the **Yak-130**, and as an export product.\n\n## Design\nIt is a mid-wing monoplane of all-composite construction, with the wing swept forward at 10°. The two crew sit in tandem. The prototype had an **Ivchenko AI-25V** turbofan of 16.87 kN, a modification of the AI-25TL; more modern Russian engines, such as NPO Saturn''s **AL-55**, were proposed for production aircraft. The announced performance was a speed of 900 km/h, a range of 1,500 km, a ceiling of 6,000 m and load factors of +10 and −8 g.\n\n## Testing\nThe first prototype made its maiden flight on 25 December 2015. In July 2017 KB SAT announced an unmanned version, the **AR-10 Argument**. In September 2018, according to press reports, the Russian government failed to allocate funds to start production for the air force, and KB SAT suspended all work on the project. On 19 September 2020 the single prototype nevertheless took part in the ''Russian Aviation Race'', held at Oreshkovo airfield in Kaluga Oblast.\n\n## Place in history\nThe SR-10 never went beyond the prototype: the Russian Air Force preferred a propeller trainer, and the state then did not fund series production. It remains a light jet trainer with a forward-swept wing, which its maker wanted to place between the Yak-152 and the Yak-130.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '2007-01-01',
    '2015-12-25',
    NULL,
    900,
    1500,
    (SELECT id FROM manufacturer WHERE code = 'SAT'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'KB SAT SR-10'), (SELECT id FROM tech WHERE name = 'Aile en flèche inversée')),
((SELECT id FROM airplanes WHERE name = 'KB SAT SR-10'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'KB SAT SR-10'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.59,
  wingspan          = 8.4,
  height            = 3.55,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2700,
  service_ceiling   = 6000,
  climb_rate        = 60,
  g_limit_pos       = 10,
  g_limit_neg       = -8,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Ivchenko AI-25V',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 16.87,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **SR-10** : prototype biplace d''entraînement à réaction, aile en flèche inversée, moteur Ivchenko AI-25V\n- **SR-10 de série (projet)** : moteurs russes plus modernes, comme l''AL-55, proposés pour la production\n- **AR-10 Argument** : version sans pilote annoncée en juillet 2017',
  variants_en       = E'- **SR-10**: two-seat jet trainer prototype, forward-swept wing, Ivchenko AI-25V engine\n- **Production SR-10 (proposal)**: more modern Russian engines, such as the AL-55, offered for production\n- **AR-10 Argument**: unmanned version announced in July 2017',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/KB_SAT_SR-10',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Juergen Schiffmann',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'KB SAT SR-10';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'KB SAT SR-10';
