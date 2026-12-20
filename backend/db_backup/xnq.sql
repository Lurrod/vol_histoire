-- Fairchild XNQ-1 (T-31)
--
-- Photo : Fairchild XNQ-1 (N5726).jpg
--   licence CC BY 2.0 — Armchair Aviator's
--   https://commons.wikimedia.org/wiki/File:Fairchild_XNQ-1_(N5726).jpg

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
    'Fairchild XNQ',
    'Fairchild XNQ',
    'Fairchild XNQ-1 (T-31)',
    'Fairchild XNQ-1 (T-31)',
    'Un entraîneur biplace à verrière bulle et instruments de chasseur à réaction, abandonné au profit du T-34',
    'A two-seat trainer with a bubble canopy and jet-fighter instruments, dropped in favour of the T-34',
    '/assets/airplanes/fairchild-xnq.jpg',
    E'## Genèse\nLa **Navy** américaine voulait un entraîneur de base moderne et peu coûteux pour remplacer ses appareils en service. **Fairchild** répond avec le Model M-92, désigné XNQ-1 : un monoplan métallique à hélice à pas variable, volets et train rentrant électrique, dont seules les gouvernes sont entoilées. Il est conçu comme entraîneur primaire standard de la Navy dans les années 1940.\n\n## Conception\nInstructeur et élève sont assis en tandem sous une verrière bulle sans montants, qui leur offre une excellente visibilité. Le tableau de bord est disposé comme celui des chasseurs à réaction de l''époque, pour préparer les élèves à ces machines. Le premier vol a lieu le 7 octobre 1946, piloté par Richard Henson ; deux prototypes sont construits (BuNo 75725 et 75726).\n\n## Essais\nLivrés à la Navy en 1947, les deux appareils sont refusés à cause de fuites de gaz d''échappement dans le cockpit. Le premier prototype reçoit plusieurs changements de moteur, d''abord un Lycoming R-680-13 de 320 ch, puis un Lycoming GSO-580 à cylindres à plat de 350 ch, et il est détruit dans un accident en 1950. Le second (BuNo 75726), doté d''un empennage horizontal plus grand, est évalué en 1949 par l''**US Air Force** comme remplaçant de l''AT-6 ; elle le retient le 24 mars 1949 comme entraîneur primaire. Conçu pour être acrobatique, afin d''enseigner décrochages, vrilles et tonneaux, il vaut à Fairchild une commande de 100 Model 129 sous la désignation **T-31**.\n\n## Place dans l''histoire\nLa commande de T-31 est annulée dans l''année 1949 au profit du **Beech T-34 Mentor**, et Fairchild abandonne le projet pour se consacrer à d''autres contrats, dont le **C-119 Flying Boxcar**. Le second prototype est resté en état de vol : encore inscrit au registre civil en 2021, il est donné en 2024 au Hagerstown Aviation Museum, dans le Maryland.',
    E'## Genesis\nThe US **Navy** wanted a modern, inexpensive basic trainer to replace its existing aircraft. **Fairchild** answered with the Model M-92, designated XNQ-1: an all-metal monoplane with a controllable-pitch propeller, flaps and electrically operated retractable landing gear, with only the control surfaces covered in fabric. It was designed as the Navy''s standard primary trainer in the 1940s.\n\n## Design\nInstructor and student sit in tandem under an unobstructed bubble canopy that gives them excellent visibility. The instrument panel is laid out like that of contemporary jet fighters, to prepare students for those machines. The first flight took place on 7 October 1946, flown by Richard Henson; two prototypes were built (BuNo 75725 and 75726).\n\n## Testing\nDelivered to the Navy in 1947, both aircraft were rejected because exhaust fumes leaked into the cockpit. The first prototype received several engine changes, first a 320 hp Lycoming R-680-13, then a 350 hp horizontally opposed Lycoming GSO-580, and was destroyed in a crash in 1950. The second (BuNo 75726), with a larger tailplane, was evaluated in 1949 by the **US Air Force** as a replacement for the AT-6; it selected it on 24 March 1949 as a primary trainer. Designed to be aerobatic so as to teach stalls, spins and rolls, it won Fairchild an order for 100 Model 129s under the designation **T-31**.\n\n## Place in history\nThe T-31 order was cancelled later in 1949 in favour of the **Beech T-34 Mentor**, and Fairchild dropped the project to concentrate on other contracts, including the **C-119 Flying Boxcar**. The second prototype survives in flying condition: still on the civil register in 2021, it was donated in 2024 to the Hagerstown Aviation Museum in Maryland.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1946-10-07',
    NULL,
    282,
    1537,
    (SELECT id FROM manufacturer WHERE code = 'FRC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairchild XNQ'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairchild XNQ'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.51,
  wingspan          = 12.62,
  height            = 2.7,
  wing_area         = NULL,
  empty_weight      = 1349,
  mtow              = 1678,
  service_ceiling   = 4900,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming R-680-13 (320 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XNQ-1** : deux prototypes (BuNo 75725 et 75726), le second à empennage horizontal agrandi\n- **Model M-92** : désignation de la firme\n- **T-31 (Model 129)** : version retenue par l''US Air Force en 1949, 100 exemplaires commandés puis annulés',
  variants_en       = E'- **XNQ-1**: two prototypes (BuNo 75725 and 75726), the second with an enlarged tailplane\n- **Model M-92**: company designation\n- **T-31 (Model 129)**: version selected by the US Air Force in 1949, 100 ordered then cancelled',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Fairchild_M-92',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fairchild_XNQ',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Armchair Aviator''s',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Fairchild XNQ';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fairchild XNQ';
