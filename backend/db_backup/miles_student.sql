-- Miles M.100 Student
--
-- Photo : Student-G-MIOO.jpg
--   licence CC BY-SA 3.0 — MilborneOne
--   https://commons.wikimedia.org/wiki/File:Student-G-MIOO.jpg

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
    'Miles Student',
    'Miles Student',
    'Miles M.100 Student',
    'Miles M.100 Student',
    'Un biplace à réaction côte à côte, perdu face au Jet Provost de la Royal Air Force',
    'A side-by-side jet trainer that lost the Royal Air Force contract to the Jet Provost',
    '/assets/airplanes/miles-m100-student.jpg',
    E'## Genèse\nLe **Miles M.100 Student** est un entraîneur léger né d''une initiative privée de **F.G. Miles** et de **George Miles**, qui commencent son étude en 1953. Ce n''était pas à proprement parler un produit de la société Miles, mais il fut présenté comme entraîneur de la Royal Air Force. L''appareil s''appuie sur l''expérience acquise avec le **Miles M.77 Sparrowjet**.\n\n## Conception\nLe Student est un biplace tout métallique à réaction, dont les deux sièges sont côte à côte. Le prototype reçoit un turboréacteur Turbomeca Marboré de 3,9 kN, construit sous licence par Blackburn. L''appareil mesure 9,60 m de long pour 8,89 m d''envergure et pèse 1 769 kg au maximum avec ses réservoirs de bout d''aile ; il peut atteindre 480 km/h à 6 100 m.\n\n## Essais\nLe premier vol a lieu le 15 mai 1957. Miles espérait une commande de la Royal Air Force, mais le contrat revient au **Jet Provost**. Le Student est proposé à plusieurs programmes d''entraînement, sans succès. Le seul exemplaire construit reçoit ensuite un moteur Continental J69 sous le nom de Student 2 ; l''avion est aussi présenté comme avion de lutte anti-insurrectionnelle et essayé par la Royal Air Force, qui ne le retient pas.\n\n## Place dans l''histoire\nLe Student n''a jamais dépassé le stade du prototype unique. Des versions Centurion à moteurs Rolls-Royce RB.108, Gourdon ou Arbizon sont restées à l''état de projets. L''appareil, devenu G-MIOO, a été gravement endommagé dans un accident le 24 août 1985 ; il est conservé au Museum of Berkshire Aviation.',
    E'## Genesis\nThe **Miles M.100 Student** was a lightweight trainer built as a private venture by **F.G. Miles** and **George Miles**, who began development in 1953. It was not strictly a Miles company product, but it was promoted as a Royal Air Force trainer. The aircraft builds on the experience gained with the **Miles M.77 Sparrowjet**.\n\n## Design\nThe Student is an all-metal two-seat jet with side-by-side seating. The prototype was powered by a 3.9 kN Turbomeca Marboré turbojet built under licence by Blackburn. The aircraft is 9.60 m long with a wingspan of 8.89 m and weighs 1,769 kg at maximum with its wingtip tanks; it can reach 480 km/h at 6,100 m.\n\n## Testing\nThe first flight took place on 15 May 1957. Miles had hoped for a Royal Air Force order, but the contract went to the **Jet Provost**. The Student was offered for several training programmes without success. The only aircraft built was later fitted with a Continental J69 engine as the Student 2; it was also put forward as a counter-insurgency aircraft and tested by the Royal Air Force, which did not accept it.\n\n## Place in history\nThe Student never got beyond a single prototype. Centurion versions with Rolls-Royce RB.108, Gourdon or Arbizon engines remained paper projects. The aircraft, by then registered G-MIOO, was badly damaged in a crash on 24 August 1985; it is preserved at the Museum of Berkshire Aviation.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1953-01-01',
    '1957-05-15',
    NULL,
    480,
    1000,
    (SELECT id FROM manufacturer WHERE code = 'MILS'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Miles Student'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Miles Student'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Miles Student'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.6,
  wingspan          = 8.89,
  height            = 1.91,
  wing_area         = 13.4,
  empty_weight      = 1089,
  mtow              = 1769,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Marboré IIA construit par Blackburn (3,9 kN)',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 3.9,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **M.100 Mk 1 Student** : prototype unique à turboréacteur Marboré IIA\n- **M.100 Mk 2 Student** : le même appareil avec un Continental J69, devenu G-MIOO\n- **Centurion 3, 4 et 5** : versions projetées à moteurs RB.108, Gourdon et Arbizon, jamais construites',
  variants_en       = E'- **M.100 Mk 1 Student**: sole prototype with a Marboré IIA turbojet\n- **M.100 Mk 2 Student**: the same aircraft with a Continental J69, later G-MIOO\n- **Centurion 3, 4 and 5**: projected versions with RB.108, Gourdon and Arbizon engines, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Miles_Student',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'MilborneOne',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Miles Student';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Miles Student';
