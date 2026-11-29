-- Piaggio P.148
--
-- Photo : Italian Air Force Piaggio P.148.jpg
--   licence CC BY-SA 2.5 — SCDBob
--   https://commons.wikimedia.org/wiki/File:Italian_Air_Force_Piaggio_P.148.jpg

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
    'Piaggio P.148',
    'Piaggio P.148',
    'Piaggio P.148',
    'Piaggio P.148',
    'Avion-école à pistons de l''armée de l''Air italienne, rappelé en 1970 pour sélectionner les futurs pilotes',
    'Italian Air Force piston trainer, recalled in 1970 to screen future pilots',
    '/assets/airplanes/piaggio-p148.jpg',
    E'## Genèse\nEn 1950, les ingénieurs de **Piaggio** entreprennent l''étude d''un nouvel avion d''entraînement de base pour l''**Aeronautica Militare**, avec un cahier des charges qui exige aussi l''aptitude à la voltige. Le prototype est construit en quelques semaines et effectue son premier vol le 12 février 1951. Sa certification intervient début juillet de la même année, moins de six mois plus tard, et l''armée de l''Air italienne commande aussitôt 70 exemplaires pour ses écoles de pilotage.\n\n## Conception\nLe P.148 est un monoplan à aile basse cantilever entièrement métallique, à train classique fixe et roulette de queue orientable. Élève et instructeur sont assis côte à côte, avec la place d''un troisième siège en option. Un six-cylindres à plat **Lycoming O-435-A** de 190 ch entraîne une hélice bipale métallique à vitesse constante, pour une vitesse maximale de 234 km/h au niveau de la mer et une autonomie de 4 h 30. Bien que militaire, l''avion n''emporte aucun armement.\n\n## Carrière opérationnelle\nLe P.148 devient le principal avion d''entraînement de base de l''Aeronautica Militare, qui l''utilise de 1951 à 1979. Retiré une première fois avec l''adoption d''un cursus entièrement sur avions à réaction, il revient en service en 1970, quand l''avion à pistons retrouve un rôle dans la sélection des futurs pilotes. Réputé très sûr, il connaît peu d''accidents. En 1960, la Somalie tout juste indépendante en reçoit pour former ses premiers pilotes ; les sources divergent : appareils cédés par l''armée de l''Air italienne ou 22 exemplaires neufs. Le dernier P.148 somalien aurait été retiré vers 1991.\n\n## Place dans l''histoire\nAux 92 appareils militaires s''ajoutent 10 **P.148A**, version civile de voltige destinée aux aéroclubs italiens et dotée d''un strapontin pour un second élève ou un passager, soit 102 exemplaires au total. Le P.148 donne surtout naissance au **Piaggio P.149**, version agrandie à quatre places. Dans les écoles italiennes, il est finalement remplacé par le **SIAI-Marchetti SF.260**. Deux exemplaires sont conservés, l''un sur pylône au musée de l''aviation de Rimini, l''autre à l''entrée du musée Piaggio de Pontedera.',
    E'## Genesis\nIn 1950 **Piaggio**''s engineers began work on a new basic trainer for the **Italian Air Force**, to a specification that also called for aerobatic capability. The prototype was built in a few weeks and made its first flight on 12 February 1951. It was certified at the beginning of July that year, less than six months later, and the Italian Air Force immediately ordered 70 aircraft for its flying schools.\n\n## Design\nThe P.148 was an all-metal cantilever low-wing monoplane with fixed tailwheel landing gear and a steerable tailwheel. Student and instructor sat side by side, with room for an optional third seat. A 190 hp **Lycoming O-435-A** flat-six drove a two-bladed metal constant-speed propeller, giving a top speed of 234 km/h at sea level and an endurance of 4.5 hours. Although a military aircraft, it carried no armament.\n\n## Operational career\nThe P.148 became the Italian Air Force''s main basic trainer, in use from 1951 to 1979. First withdrawn when an all-jet training programme was introduced, it returned to service in 1970, when the basic piston-engined aircraft regained a role in selecting future pilots. Considered very safe, it suffered few accidents. In 1960 newly independent Somalia received some to train its first pilots; sources differ on whether these were aircraft sold on by the Italian Air Force or 22 new-build machines. The last Somali P.148 is believed to have been retired around 1991.\n\n## Place in history\nTo the 92 military aircraft were added 10 **P.148A**, a civil aerobatic version for Italian flying clubs with a folding seat for a second student or a passenger, making 102 in all. Above all, the P.148 gave rise to the **Piaggio P.149**, an enlarged four-seat version. In the Italian schools it was eventually replaced by the **SIAI-Marchetti SF.260**. Two examples survive, one on a pylon at the Rimini aviation museum, the other at the entrance of the Piaggio museum in Pontedera.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1950-01-01',
    '1951-02-12',
    NULL,
    234,
    923,
    (SELECT id FROM manufacturer WHERE code = 'PIAG'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Piaggio P.148'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Piaggio P.148'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.44,
  wingspan          = 11.12,
  height            = 2.4,
  wing_area         = 18.81,
  empty_weight      = 876,
  mtow              = 1280,
  service_ceiling   = 5000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming O-435-A (190 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1951,
  production_end    = NULL,
  units_built       = 102,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **P.148** : version militaire biplace côte à côte, 70 exemplaires commandés par l''Aeronautica Militare en 1951\n- **P.148 somaliens** : avions-écoles de l''aviation somalienne à partir de 1960\n- **P.148A** : version civile de voltige pour les aéroclubs, 10 exemplaires, avec strapontin\n- **Piaggio P.149** : dérivé agrandi à quatre places',
  variants_en       = E'- **P.148**: military side-by-side two-seater, 70 ordered by the Italian Air Force in 1951\n- **Somali P.148s**: trainers of the Somali air arm from 1960\n- **P.148A**: civil aerobatic version for flying clubs, 10 built, with a folding seat\n- **Piaggio P.149**: enlarged four-seat derivative',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Piaggio_P.148',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Piaggio_P.148',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'SCDBob',
  image_licence     = 'CC BY-SA 2.5'
WHERE name = 'Piaggio P.148';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Piaggio P.148';
