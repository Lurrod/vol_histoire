-- Soukhoï Su-5 (I-107)
--
-- Photo : Sukhoi Su-5.jpg
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:Sukhoi_Su-5.jpg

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
    'Su-5',
    'Su-5',
    'Soukhoï Su-5 (I-107)',
    'Sukhoi Su-5 (I-107)',
    'Prototype de chasseur à hélice et motoréacteur, abandonné faute de moteurs',
    'Mixed-power prototype fighter, abandoned for lack of engines',
    '/assets/airplanes/sukhoi-su5.jpg',
    E'## Genèse\nL''apparition du turboréacteur **Messerschmitt Me 262** à la fin de la guerre pousse l''Union soviétique à chercher des chasseurs plus rapides. Faute de turboréacteur de série, la voie retenue est celle de l''avion à moteur mixte : un moteur à pistons tire une hélice pour l''essentiel de la propulsion, et un petit organe à réaction donne des pointes de vitesse. Le bureau d''études **Soukhoï** s''y engage de sa propre initiative en janvier 1944 avec l''**I-107**, plus tard appelé **Su-5**, conçu à peu près en même temps que le **MiG I-250** de Mikoyan, de principe voisin.\n\n## Conception\nLe Su-5 est un monoplan monoplace entièrement métallique, animé par un moteur en V **Klimov VK-107A** de 1 650 ch. À l''arrière du fuselage, un motoréacteur **VRDK** de Kholchtchevnikov reçoit sa puissance du moteur à pistons par un arbre : il fournit environ 100 km/h de plus pendant trois minutes. L''armement prévu comprend un canon **NS-23** de 23 mm et deux mitrailleuses **UB** de 12,7 mm.\n\n## Essais\nLe retard de livraison du moteur reporte le premier vol au 6 avril 1945, avec G. I. Komarov aux commandes. Le 15 juin, le VK-107A est détruit en vol. Il faut des semaines pour en obtenir un autre ; l''aile à profil laminaire est refaite entretemps, et avec elle l''appareil atteint 793 km/h à 4 350 m, motoréacteur en marche. Les essais reprennent début août mais s''arrêtent le 18 octobre : le second moteur est en fin de vie et aucun autre n''est disponible.\n\n## Place dans l''histoire\nLe projet de Mikoyan, mieux avancé, est servi en priorité pour les moteurs, et le programme du Su-5 est arrêté, sans appareil de série. Le Su-5 reste un des chasseurs de transition qu''imaginait l''URSS avant l''arrivée de ses turboréacteurs, et un jalon de l''histoire du bureau Soukhoï, avant ses chasseurs à réaction.',
    E'## Genesis\nThe appearance of the turbojet-powered **Messerschmitt Me 262** near the end of the war pushed the Soviet Union to look for faster fighters. With no production-ready turbojet, the route chosen was the mixed-power aircraft: a piston engine driving a propeller for most of the thrust, and a small jet device for bursts of speed. The **Sukhoi** design bureau took this up on its own initiative in January 1944 with the **I-107**, later called the **Su-5**, designed at about the same time as Mikoyan''s conceptually similar **MiG I-250**.\n\n## Design\nThe Su-5 is an all-metal single-seat monoplane powered by a 1,650 hp **Klimov VK-107A** V-12 engine. At the rear of the fuselage, a Kholshchevnikov **VRDK** motorjet takes its power from the piston engine through a driveshaft and supplies about 100 km/h of extra speed for three minutes. The planned armament was one 23 mm **NS-23** cannon and two 12.7 mm **UB** machine guns.\n\n## Testing\nDelays in engine delivery put the first flight back to 6 April 1945, with G. I. Komarov at the controls. On 15 June the VK-107A was damaged beyond repair in flight. Another engine took weeks to find; the wing was redone with a laminar-flow section in the meantime, and with it the aircraft reached 793 km/h at 4,350 m with the motorjet running. Testing resumed in early August but stopped on 18 October: the second engine had reached the end of its life and no other could be procured.\n\n## Place in history\nMikoyan''s better-advanced project was supplied with engines first, and the Su-5 programme was stopped without any production aircraft. The Su-5 remains one of the transitional fighters the USSR explored before its own turbojets arrived, and a milestone in the history of the Sukhoi bureau before its jet fighters.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1944-01-01',
    '1945-04-06',
    NULL,
    810,
    600,
    (SELECT id FROM manufacturer WHERE code = 'SUK'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-5'), (SELECT id FROM tech WHERE name = 'Motoréacteur (VRDK)'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-5'), (SELECT id FROM armement WHERE name = 'NS-23'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-5'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.51,
  wingspan          = 10.56,
  height            = NULL,
  wing_area         = 17,
  empty_weight      = 2954,
  mtow              = 3804,
  service_ceiling   = 12050,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Klimov VK-107A (1 650 ch) et motoréacteur VRDK (2,9 kN)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine with motorjet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1945,
  production_end    = 1945,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **I-107** : désignation d''origine du bureau d''études\n- **Su-5** : désignation définitive du prototype, d''abord à aile d''origine puis à aile à profil laminaire',
  variants_en       = E'- **I-107**: original designation within the design bureau\n- **Su-5**: final designation of the prototype, first with its original wing and then with a laminar-flow wing',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Soukhoï_Su-5',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sukhoi_Su-5',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Su-5';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Su-5';
