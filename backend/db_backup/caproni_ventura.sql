-- Caproni Vizzola C.22J Ventura
--
-- Photo : Caproni Vizzola C-22J I-CAVT at Volandia (3).jpg
--   licence CC BY-SA 3.0 — MLWatts
--   https://commons.wikimedia.org/wiki/File:Caproni_Vizzola_C-22J_I-CAVT_at_Volandia_(3).jpg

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
    'Caproni Vizzola Ventura',
    'Caproni Vizzola Ventura',
    'Caproni Vizzola C.22J Ventura',
    'Caproni Vizzola C.22J Ventura',
    'Biréacteur d''entraînement italien à configuration de planeur, jamais commandé malgré ses salons',
    'Italian twin-jet trainer of sailplane layout, never ordered despite its air show appearances',
    '/assets/airplanes/caproni-vizzola-ventura.jpg',
    E'## Genèse\nEn 1979, Caproni décide de développer un avion d''entraînement à partir du motoplaneur à réaction **Calif**, pour viser à la fois les marchés civil et militaire. Le prototype du **C.22J Ventura** est assemblé en avril 1980, les roulages ont lieu en juin et le premier vol le 21 juillet 1980, sans incident majeur.\n\n## Conception\nL''appareil suit une formule de planeur, avec un profil d''aile Wortmann FX-67K-170 de 10 m d''envergure, mais une structure presque entièrement métallique. L''élève et l''instructeur sont assis côte à côte sous une vaste verrière, et chaque aile haute et fine porte un point d''emport pour des charges allant jusqu''à 200 kg. Deux turboréacteurs **Microturbo TRS 18-046** de 1 kN chacun, noyés dans le fuselage, lui donnent une vitesse de croisière maximale de 480 km/h, et le train tricycle est escamotable.\n\n## Essais\nTrois prototypes sont construits. Le Ventura est présenté au salon de Farnborough, en 1982 au moins, mais aucun client ne passe commande. En 1981, **Agusta** acquiert la moitié du programme et propose le **C.22R**, qui devait être un avion de reconnaissance capable aussi de contrôle aérien avancé et de renseignement électronique ; il n''est jamais construit.\n\n## Place dans l''histoire\nLe Ventura n''a jamais dépassé le stade du prototype. Le troisième et dernier prototype volant, I-CAVT, est préservé au musée Volandia, près de l''aéroport de Milan-Malpensa.',
    E'## Genesis\nIn 1979 Caproni decided to develop a trainer from the **Calif** jet motor-glider, aiming at both civil and military markets. The prototype of the **C.22J Ventura** was assembled in April 1980, taxi tests took place in June and the first flight on 21 July 1980, without major incident.\n\n## Design\nThe aircraft follows a sailplane layout, with a 10 m span Wortmann FX-67K-170 wing section, but an almost entirely metal structure. Student and instructor sit side by side under a large canopy, and each slender high-mounted wing carries a hardpoint for loads of up to 200 kg. Two **Microturbo TRS 18-046** turbojets of 1 kN each, buried in the fuselage, give it a maximum cruising speed of 480 km/h, and the tricycle undercarriage retracts.\n\n## Testing\nThree prototypes were built. The Ventura was shown at the Farnborough air show, in 1982 at least, but no customer placed an order. In 1981 **Agusta** acquired half of the programme and proposed the **C.22R**, to be a reconnaissance aircraft also capable of forward air control and electronic intelligence; it was never built.\n\n## Place in history\nThe Ventura never went beyond the prototype stage. The third and last flying prototype, I-CAVT, is preserved at the Volandia museum, near Milan-Malpensa airport.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1979-01-01',
    '1980-07-21',
    NULL,
    480,
    740,
    (SELECT id FROM manufacturer WHERE code = 'CAP'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Caproni Vizzola Ventura'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Caproni Vizzola Ventura'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.19,
  wingspan          = 10.0,
  height            = 1.88,
  wing_area         = 8.75,
  empty_weight      = 720,
  mtow              = 1135,
  service_ceiling   = 7620,
  climb_rate        = 9.2,
  g_limit_pos       = 6.0,
  g_limit_neg       = -3.0,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Microturbo TRS 18-046',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 1.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **C.22J** : désignation de l''avion d''entraînement, portée par les trois prototypes\n- **C.22R** : version de reconnaissance, de contrôle aérien avancé et de renseignement électronique proposée avec Agusta, jamais construite',
  variants_en       = E'- **C.22J**: designation of the trainer, carried by the three prototypes\n- **C.22R**: reconnaissance, forward air control and ELINT version proposed with Agusta, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Caproni-Vizzola_C.22J',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Caproni_Vizzola_Ventura',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'MLWatts',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Caproni Vizzola Ventura';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Caproni Vizzola Ventura';
