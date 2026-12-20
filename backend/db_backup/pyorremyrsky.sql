-- VL Pyörremyrsky
--
-- Photo : VL Pyörremyrsky (35546407236).jpg
--   licence Public domain — Valtion Lentokonetehtaan kokoelma / Suomen Ilmailumuseon kuva-arkisto
--   https://commons.wikimedia.org/wiki/File:VL_Py%C3%B6rremyrsky_(35546407236).jpg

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
    'VL Pyörremyrsky',
    'VL Pyörremyrsky',
    'VL Pyörremyrsky',
    'VL Pyörremyrsky',
    'Chasseur finlandais presque entièrement en bois, surnommé Puu-Mersu, resté à un seul exemplaire',
    'Finnish fighter built largely of wood, nicknamed Puu-Mersu, never built beyond a single prototype',
    '/assets/airplanes/vl-pyorremyrsky.jpg',
    E'## Genèse\nLe 26 novembre 1942, l''armée de l''air finlandaise commande deux prototypes du **Pyörremyrsky** (« Ouragan »), à construire pour mai 1944 ; l''un sera annulé et un seul appareil verra le jour. L''ingénieur Torsti Verkkola le dessine à la fabrique d''État d''aéronefs (Valtion lentokonetehdas), parfois désignée VMT depuis la création des Fabriques métallurgiques d''État. Le bois y est utilisé au maximum à cause de la pénurie de métaux, avec pour objectif des qualités de vol proches de celles du **Messerschmitt Bf 109G**.\n\n## Conception\nLe moteur et l''hélice viennent directement du Bf 109G. Le train, en revanche, est considérablement élargi et fixé à l''aile plutôt qu''au fuselage, pour mieux se poser sur les terrains sommaires : les manœuvres au sol, le décollage et l''atterrissage y gagnent, au prix d''une vitesse un peu réduite, l''aile devant être épaissie pour loger l''hydraulique. Les lettres de code PM du prototype lui ont valu le surnom de *Puu-Mersu*, le « Messerschmitt de bois », alors que l''appareil est bien une conception indépendante.\n\n## Essais\nLe **PM-1** décolle pour la première fois le 21 novembre 1945 à Härmälä, avec Esko Halme aux commandes. Au bout de 25 minutes, une pièce du capot se détache et des fumées du moteur envahissent le poste : le pilote doit se poser, sauvé par son masque à oxygène. Après deux autres vols à Tampere, dont un transfert à Kuorevesi le 16 janvier 1946, l''appareil y effectue 31 vols d''essai, pour 27 heures au total, entre les mains de huit pilotes. Le dernier, de 20 minutes, a lieu le 22 juillet 1947 avec le capitaine Osmo Kauppinen. L''avion grimpe plus vite que le Bf 109G-6 et se montre très maniable ; son seul défaut sérieux est une colle de mauvaise qualité dans les assemblages.\n\n## Place dans l''histoire\nLa guerre est finie avant que le prototype ne vole, les crédits fondent, et les Bf 109G restants suffisent à équiper la force de chasse que permet l''armistice : le programme s''arrête, alors que l''avion était presque prêt pour la série. Le PM-1 est rayé des listes le 1er avril 1953. Sa voilure sera reprise pour l''entraîneur métallique **Valmet Vihuri**, et l''appareil est aujourd''hui exposé au musée de l''aviation de Finlande-Centrale, à Tikkakoski.',
    E'## Genesis\nOn 26 November 1942 the Finnish Air Force ordered two prototypes of the **Pyörremyrsky** ("Hurricane"), to be ready by May 1944; one was cancelled and only a single aircraft was ever built. Engineer Torsti Verkkola designed it at the State Aircraft Factory (Valtion lentokonetehdas), sometimes designated VMT since its merger into the State Metal Factories. Wood was used as much as possible because of the scarcity of metals, with the goal of flight qualities close to those of the **Messerschmitt Bf 109G**.\n\n## Design\nThe engine and propeller came straight from the Bf 109G. The undercarriage, however, was considerably widened and mounted on the wing rather than the fuselage, to cope better with field airfields: ground handling, take-off and landing benefited, at the cost of a slightly lower top speed, the wing having to be thickened to house the hydraulics. The prototype''s PM code letters earned it the nickname *Puu-Mersu*, the "wooden Messerschmitt", although the aircraft was an independent design.\n\n## Testing\nThe **PM-1** first flew on 21 November 1945 at Härmälä with Esko Halme at the controls. After 25 minutes a piece of the cowling came off and engine fumes filled the cockpit: the pilot had to land, saved by his oxygen mask. After two further flights at Tampere, one of them a transfer to Kuorevesi on 16 January 1946, the aircraft made 31 test flights there, 27 hours in all, with eight pilots. The last, lasting 20 minutes, took place on 22 July 1947 with Captain Osmo Kauppinen. The aircraft out-climbed the Bf 109G-6 and proved very manoeuvrable; its only serious fault was poor-quality glue in the joints.\n\n## Place in history\nThe war was over before the prototype flew, funds dwindled, and the surviving Bf 109Gs were enough to equip the fighter force permitted under the armistice: the programme stopped although the aircraft was almost ready for production. The PM-1 was struck off the lists on 1 April 1953. Its wing construction was later reused for the all-metal **Valmet Vihuri** trainer, and the aircraft is now displayed at the Aviation Museum of Central Finland in Tikkakoski.',
    (SELECT id FROM countries WHERE code = 'FIN'),
    '1942-11-26',
    '1945-11-21',
    NULL,
    620,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'VL'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'VL Pyörremyrsky'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.13,
  wingspan          = 10.38,
  height            = 3.89,
  wing_area         = 19.0,
  empty_weight      = 2619,
  mtow              = 3310,
  service_ceiling   = 11250,
  climb_rate        = 18.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Daimler-Benz DB 605AC (1 500 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **PM-1** : unique prototype construit, premier vol le 21 novembre 1945\n- **Second prototype** : commandé en 1942, annulé avant sa construction\n- **Version de série envisagée** : deux mitrailleuses de 12,7 mm et un canon de 20 mm, non montés sur le prototype',
  variants_en       = E'- **PM-1**: the single prototype built, first flown on 21 November 1945\n- **Second prototype**: ordered in 1942, cancelled before construction\n- **Planned production version**: two 12.7 mm machine guns and one 20 mm cannon, not fitted to the prototype',

  -- Strate 4 : qualitatif
  nickname          = 'Puu-Mersu',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/VL_Pyörremyrsky',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Valtion Lentokonetehtaan kokoelma / Suomen Ilmailumuseon kuva-arkisto',
  image_licence     = 'Public domain'
WHERE name = 'VL Pyörremyrsky';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'VL Pyörremyrsky';
