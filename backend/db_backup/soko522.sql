-- Soko 522
--
-- Photo : BAM-47-Soko 522.jpg
--   licence CC BY 3.0 — Belgade Aviation Museum Photo Archive
--   https://commons.wikimedia.org/wiki/File:BAM-47-Soko_522.jpg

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
    'Soko 522',
    'Soko 522',
    'Soko 522',
    'Soko 522',
    'Entraîneur yougoslave à moteur en étoile Wasp, devenu figurant des films de guerre dans le rôle du Fw 190',
    'Yugoslav Wasp-engined trainer that played the Fw 190 in war films',
    '/assets/airplanes/soko-522.jpg',
    E'## Genèse\nLe **Soko 522** est dessiné par les ingénieurs yougoslaves Šostarić, Marjanović et Čurčić, à l''usine Ikarus de Zemun. Il prolonge le Vihor, dont il reprend la formule avec un moteur en étoile. Le premier prototype vole en février 1955. Face à ce premier succès, la production est confiée à l''usine **Soko** de Mostar.\n\n## Conception\nLe 522 est un biplace d''entraînement et d''attaque légère, animé par un moteur en étoile **Pratt & Whitney R-1340 Wasp** de 600 ch. Il atteint 351 km/h ; son plafond est de 7 000 m et son autonomie de 978 km. Son équipement comprend une radio AN/ARC-3 et un radiocompas AN/ARN-6.\n\n## Carrière opérationnelle\nLa production dure jusqu''en 1961 et atteint 110 exemplaires. Le Soko 522 est l''avion d''entraînement de base de l''armée de l''air yougoslave jusqu''à son retrait en 1978. À partir de 1961, six escadrilles d''aviation légère de combat, les 460e à 465e, l''utilisent ; les 460e, 463e, 464e et 465e s''en séparent en 1966 et 1967, tandis que les 461e et 462e le gardent jusqu''en 1968 puis le reprennent de 1973 à 1977.\n\n## Place dans l''histoire\nLe 522 doit une part de sa célébrité au cinéma : dans les films de guerre tournés en Yougoslavie pendant les années 1960 et 1970, il joue le chasseur allemand Fw 190, notamment dans *La Bataille de la Neretva*, candidat yougoslave à l''Oscar, et dans *De l''or pour les braves* (*Kelly''s Heroes*), avec Clint Eastwood. Des exemplaires sont conservés à Belgrade, à Mostar, à Pivka en Slovénie et aux États-Unis, et l''un d''eux est resté en état de vol en France.',
    E'## Genesis\nThe **Soko 522** was designed by the Yugoslav engineers Šostarić, Marjanović and Čurčić at the Ikarus factory in Zemun. It carried on from the Vihor, whose formula it kept with a radial engine. The first prototype flew in February 1955. After this initial success, production was handed to the **Soko** factory at Mostar.\n\n## Design\nThe 522 was a two-seat training and light attack aircraft, powered by a 600 hp **Pratt & Whitney R-1340 Wasp** radial engine. It reached 351 km/h, had a service ceiling of 7,000 m and a range of 978 km. Its equipment included an AN/ARC-3 radio and an AN/ARN-6 radio compass.\n\n## Operational career\nProduction lasted until 1961 and totalled 110 aircraft. The Soko 522 was the primary trainer of the Yugoslav Air Force until its retirement in 1978. From 1961 six light combat aviation squadrons, the 460th to 465th, used it; the 460th, 463rd, 464th and 465th gave it up in 1966 and 1967, while the 461st and 462nd kept it until 1968 and took it up again from 1973 to 1977.\n\n## Place in history\nThe 522 owes part of its fame to the cinema: in war films shot in Yugoslavia in the 1960s and 1970s it played the German Fw 190 fighter, notably in *The Battle of Neretva*, a Yugoslav Oscar candidate, and in *Kelly''s Heroes*, starring Clint Eastwood. Examples are preserved in Belgrade, Mostar, Pivka in Slovenia and the United States, and one has remained airworthy in France.',
    (SELECT id FROM countries WHERE code = 'YUG'),
    NULL,
    '1955-02-01',
    '1957-01-01',
    351,
    978,
    (SELECT id FROM manufacturer WHERE code = 'SOKO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Soko 522'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Soko 522'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.2,
  wingspan          = 11.0,
  height            = 3.58,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = 7000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1340-AN-1 Wasp (600 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = 1961,
  units_built       = 110,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = '- **Soko 522** : biplace d''entraînement et d''attaque légère à moteur Wasp de 600 ch, environ 110 exemplaires',
  variants_en       = '- **Soko 522**: two-seat training and light attack aircraft with 600 hp Wasp engine, about 110 built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Soko_522',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Soko_522',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Belgrade Aviation Museum Photo Archive',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Soko 522';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Soko 522';
