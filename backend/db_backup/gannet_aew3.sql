-- Fairey Gannet AEW.3
--
-- Photo : Gannet AEW3 XL502 1988.JPEG
--   licence Public domain — USAF
--   https://commons.wikimedia.org/wiki/File:Gannet_AEW3_XL502_1988.JPEG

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
    'Fairey Gannet AEW.3',
    'Fairey Gannet AEW.3',
    'Fairey Gannet AEW.3',
    'Fairey Gannet AEW.3',
    'Gannet au gros radôme ventral, dernier avion de guet embarqué de la Royal Navy',
    'A Gannet with a bulging belly radome, the Royal Navy''s last carrier-borne early-warning aircraft',
    '/assets/airplanes/gannet-aew3.jpg',
    E'## Genèse\nÀ la fin des années 1950, la Royal Navy assure le guet aérien de ses porte-avions avec des **Skyraider**, un dessin de la Seconde Guerre mondiale entré à son service en 1951 et désormais dépassé. Elle lance la directive AEW.154 et se tourne vers le **Gannet** anti-sous-marin de **Fairey** : la solution doit rester provisoire, en attendant un avion de guet conçu pour les futurs porte-avions CVA-01. Le prototype est commandé le 14 décembre 1954 et vole le 20 août 1958 à Northolt ; les essais sur le porte-avions **Centaur** suivent dès novembre.\n\n## Conception\nOn espérait se contenter de fixer sous un Gannet AS.1 le radar **AN/APS-20** du Skyraider. Mais le radôme ventral est trop grand pour la garde au sol : il faut allonger le train, ce qui grandit l''avion d''environ un mètre, agrandir la dérive pour compenser l''instabilité, remplacer les postes des observateurs par une cabine intérieure, accessible par des trappes, et déplacer les échappements. Si profonds sont les changements qu''on propose de le rebaptiser Albatross. Le pilote est seul à l''avant ; à l''arrière, deux observateurs interprètent l''image brute du radar, sans calculateur, et une liaison de données **Bellhop** la retransmet au navire. L''avion garde la turbine couplée **Double Mamba** et ses hélices contrarotatives ; en croisière, un seul des deux moteurs tourne, en alternance toutes les demi-heures.\n\n## Carrière opérationnelle\nFormée en août 1959 pour les essais, la 700G devient en janvier 1960 le détachement A du **849 Naval Air Squadron**, seul escadron opérationnel du type, qui embarque aussitôt sur l''**Ark Royal**. Ses détachements de quatre avions, accompagnés d''un Gannet COD.4 de liaison, servent sur cinq porte-avions britanniques, dont le **Victorious**, l''**Hermes** et l''**Eagle**. Ils guident la chasse vers les raids adverses ou les avions d''attaque vers leur cible. Les coupes budgétaires des années 1960 annulent les CVA-01 et leur futur avion de guet ; à mesure que les porte-avions sont retirés, les détachements disparaissent, jusqu''au dernier, embarqué sur l''Ark Royal : le 18 novembre 1978, un Gannet est le dernier avion récupéré à bord.\n\n## Place dans l''histoire\nLe 849 NAS est dissous en décembre 1978, laissant la flotte sans guet embarqué. Les radars des Gannet retirés passent sur des **Shackleton** de la Royal Air Force, chargés du guet au-dessus du Royaume-Uni. Mais la guerre des Malouines révèle le prix de ce vide : faute de guet embarqué, la flotte perd quatre navires, et des **Sea King** équipés en onze semaines du radar Searchwater rejoignent l''**Illustrious**.',
    E'## Genesis\nIn the late 1950s the Royal Navy provided airborne early warning for its carriers with the **Skyraider**, a Second World War design that had entered its service in 1951 and was by then obsolete. It issued directive AEW.154 and turned to **Fairey**''s anti-submarine **Gannet**: the solution was meant to be a stop-gap until a purpose-built early-warning aircraft arrived for the planned CVA-01 carriers. The prototype was ordered on 14 December 1954 and flew on 20 August 1958 at Northolt; carrier trials aboard **Centaur** followed in November.\n\n## Design\nThe hope was simply to fit the Skyraider''s **AN/APS-20** radar under a Gannet AS.1. But the belly radome was too large for the ground clearance: the undercarriage had to be lengthened, adding about a metre to the aircraft''s height, the fin enlarged to offset the instability, the observers'' cockpits replaced by an internal cabin reached through hatches near the wing trailing edge, and the exhausts moved to the leading edge. So deep were the changes that renaming it Albatross was suggested. The pilot sat alone up front; in the rear two observers interpreted the raw radar picture, with no onboard computer, while a **Bellhop** datalink relayed it to the ship. The aircraft kept the coupled **Double Mamba** turbine and its contra-rotating propellers; in cruise only one of the two engines ran, alternating every half hour.\n\n## Operational career\nFormed in August 1959 for trials, 700G Squadron became ''A'' Flight of **849 Naval Air Squadron** in January 1960, the type''s only operational squadron, and immediately embarked in **Ark Royal**. Its flights of four aircraft, each with a Gannet COD.4 for liaison, served on five British carriers, including **Victorious**, **Hermes** and **Eagle**. They directed fighter patrols against incoming raids or guided strike aircraft to their targets. The defence cuts of the 1960s cancelled CVA-01 and its future early-warning aircraft; as the carriers were withdrawn the flights disappeared, down to the last one aboard Ark Royal: on 18 November 1978 a Gannet was the last aircraft recovered by the ship.\n\n## Place in history\n849 NAS was disbanded in December 1978, leaving the fleet without embarked airborne early warning. The radars of the retired Gannets were fitted to Royal Air Force **Shackleton**s covering the United Kingdom. The Falklands War exposed the cost of that gap: lacking embarked early warning, the fleet lost four ships, and **Sea King**s fitted with the Searchwater radar within eleven weeks joined **Illustrious**.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1954-12-14',
    '1958-08-20',
    '1959-08-01',
    400,
    1127,
    (SELECT id FROM manufacturer WHERE code = 'FAI'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'), (SELECT id FROM tech WHERE name = 'Système navalisé')),
((SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'), (SELECT id FROM tech WHERE name = 'Système de décollage et d''atterrissage sur porte-avions')),
((SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.41,
  wingspan          = 16.56,
  height            = 5.13,
  wing_area         = 45.5,
  empty_weight      = NULL,
  mtow              = 11340,
  service_ceiling   = 7620,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Armstrong Siddeley Double Mamba ASMD.4 (3 875 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur à hélices contrarotatives',
  engine_type_en    = 'Contra-rotating turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1958,
  production_end    = 1963,
  units_built       = 44,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Prototype XJ440** : commandé le 14 décembre 1954, premier vol à Northolt le 20 août 1958\n- **Gannet AEW.3** : version de série, 44 exemplaires au total construits à Hayes, le dernier livré le 6 juin 1963\n- **Gannet COD.4** : version de liaison qui accompagnait chaque détachement de guet\n- **Gannet AEW.7** : projet de BAC à radôme rotatif dorsal et double dérive, jamais réalisé\n- **Après la Navy** : quelques avions civils pour des essais d''hélices (Hamilton Standard, Dowty Rotol) et les meetings aériens',
  variants_en       = E'- **Prototype XJ440**: ordered on 14 December 1954, first flight at Northolt on 20 August 1958\n- **Gannet AEW.3**: production version, 44 aircraft in all built at Hayes, the last delivered on 6 June 1963\n- **Gannet COD.4**: liaison version that accompanied each early-warning flight\n- **Gannet AEW.7**: BAC project with a dorsal rotodome and twin tail, never built\n- **After the Navy**: a few civil aircraft for propeller trials (Hamilton Standard, Dowty Rotol) and air shows',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fairey_Gannet_AEW.3',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Fairey Gannet AEW.3';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fairey Gannet AEW.3';
