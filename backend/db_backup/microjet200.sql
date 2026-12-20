-- Microjet 200
--
-- Photo : Microjet 200 B - Angers-Marcé.jpg
--   licence CC BY-SA 4.0 — Duch
--   https://commons.wikimedia.org/wiki/File:Microjet_200_B_-_Angers-Marc%C3%A9.jpg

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
    'Microjet 200',
    'Microjet 200',
    'Microjet 200',
    'Microjet 200',
    'Un petit biréacteur d''entraînement à empennage en V né pour valoriser des micro-turbines',
    'A small V-tailed twin-jet trainer born to showcase micro gas turbines',
    '/assets/airplanes/microjet-200.jpg',
    E'## Genèse\nLe **Microjet 200** est conçu par la société française **Microjet SA** comme un banc d''essai volant pour les petites turbines à gaz de **Microturbo**, et comme un entraîneur à réaction léger biplace. Il s''agit de proposer un appareil d''école économique, mû par de très petits réacteurs.\n\n## Conception\nC''est un monoplan à aile basse cantilever, à train tricycle escamotable et à empennage en V, mû par deux turboréacteurs **Microturbo TRS 18-1** de 1,30 kN de poussée chacun. L''instructeur et l''élève sont assis côte à côte. L''avion mesure 6,67 m de long pour 7,56 m d''envergure et pèse 1 300 kg au maximum, pour 463 km/h en pointe.\n\n## Essais\nLe prototype 200, entièrement en bois, vole pour la première fois le 24 juin 1980 et se montre au salon de Farnborough en 1982. Trois appareils de présérie, désignés **200B**, sont ensuite construits en structure mixte ; le premier vole le 19 mai 1983. Le troisième reçoit de petites dérives en bout d''empennage.\n\n## Place dans l''histoire\nLe projet n''a suscité aucun intérêt de la part des armées de l''air et aucun appareil de série n''a été construit : le Microjet 200 reste un exemple des petits entraîneurs à réaction qui n''ont pas trouvé de client. Quatre exemplaires ont été construits.',
    E'## Genesis\nThe **Microjet 200** was designed by the French company **Microjet SA** as a flying test bed for **Microturbo**''s small gas turbines, and as a two-seat lightweight jet trainer. The aim was to offer an economical school aircraft driven by very small jet engines.\n\n## Design\nIt is a low-wing cantilever monoplane with retractable tricycle landing gear and a V-tail, powered by two **Microturbo TRS 18-1** turbojets of 1.30 kN thrust each. Instructor and student sit side by side. The aircraft is 6.67 m long with a 7.56 m wingspan and weighs up to 1,300 kg, with a top speed of 463 km/h.\n\n## Testing\nThe all-wood prototype 200 first flew on 24 June 1980 and was shown at the Farnborough Airshow in 1982. Three pre-production aircraft, designated **200B**, were then built in mixed construction; the first flew on 19 May 1983. The third had small winglets on the tail.\n\n## Place in history\nThe project attracted no interest from air forces and no production aircraft were built: the Microjet 200 remains an example of the small jet trainers that never found a customer. Four aircraft were built.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    NULL,
    '1980-06-24',
    NULL,
    463,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'MJET'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Microjet 200'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Microjet 200'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.67,
  wingspan          = 7.56,
  height            = 2.42,
  wing_area         = 6.12,
  empty_weight      = 780,
  mtow              = 1300,
  service_ceiling   = 9150,
  climb_rate        = 8.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Microturbo TRS 18-1',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 1.3,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 4,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Microjet 200** : prototype entièrement en bois, un exemplaire, premier vol le 24 juin 1980\n- **Microjet 200B** : trois appareils de présérie en structure mixte, premier vol le 19 mai 1983\n- **Dérives d''empennage** : petites dérives en bout d''empennage sur le troisième 200B',
  variants_en       = E'- **Microjet 200**: all-wood prototype, one built, first flew on 24 June 1980\n- **Microjet 200B**: three pre-production aircraft in mixed construction, first flew on 19 May 1983\n- **Tail winglets**: small winglets on the tail of the third 200B',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Microjet_200',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Microjet_200',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Duch',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Microjet 200';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Microjet 200';
