-- PAC CT/4 Airtrainer
--
-- Photo : OH 09-0092-31 - Flickr - NZ Defence Force.jpg
--   licence CC BY 2.0 — New Zealand Defence Force from Wellington, New Zealand
--   https://commons.wikimedia.org/wiki/File:OH_09-0092-31_-_Flickr_-_NZ_Defence_Force.jpg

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
    'PAC CT/4 Airtrainer',
    'PAC CT/4 Airtrainer',
    'PAC CT/4 Airtrainer',
    'PAC CT/4 Airtrainer',
    'Entraîneur acrobatique néo-zélandais tout métal, né d''un appel d''offres australien et vendu en Asie du Sud-Est',
    'All-metal New Zealand aerobatic trainer, born of an Australian requirement and sold across the region',
    '/assets/airplanes/pac-ct4.jpg',
    E'## Genèse\nEn 1971, la Royal Australian Air Force cherche un remplaçant au **CAC Winjeel**, qui forme ses pilotes à Point Cook. La société néo-zélandaise **Aero Engine Services Ltd** (AESL) répond avec le dessin de son ingénieur en chef **P. W. C. Monk**, tiré de l''**Aircruiser**, un quadriplace dérivé du Victa Airtourer dont elle avait racheté les droits.\n\n## Conception\nMonk reprend la cellule renforcée de l''Aircruiser, y ajoute un moteur plus puissant, une verrière en bulle et un siège côte à côte pour l''élève et l''instructeur. La structure est entièrement métallique et renforcée pour la voltige, de +6 g à -3 g. Le premier prototype, équipé d''un Continental IO-360 de 210 ch, vole le 23 février 1972 ; un second prototype, à simple commande, suit.\n\n## Carrière opérationnelle\nLa production démarre avec une commande de 24 appareils de la Royal Thai Air Force, livrés à partir d''octobre 1973, puis l''Australie choisit à son tour le **CT/4A**. La Nouvelle-Zélande reçoit le **CT/4B** ; ses « Red Checkers » en font l''équipe de voltige de l''école de pilotage à partir de 1980. Quatorze CT/4B commandés par une société suisse pour le compte de la Rhodésie sont placés sous embargo, stockés six ans, puis cédés à l''Australie. En 1991, un prototype à turbopropulseur échoue à séduire l''US Air Force, mais le **CT/4E**, à moteur Lycoming de 300 ch, est commandé en 1998 par la Nouvelle-Zélande et la Thaïlande.\n\n## Place dans l''histoire\nL''affaire rhodésienne mit le constructeur en difficulté et aboutit à la création de Pacific Aerospace Corporation. L''avion a formé des pilotes en Nouvelle-Zélande jusqu''au 4 décembre 2014 et en Thaïlande jusqu''en 2020 ; en Australie, on l''appelle le « plastic parrot », bien qu''il soit tout en aluminium. Cent cinquante-cinq exemplaires ont été construits.',
    E'## Genesis\nIn 1971 the Royal Australian Air Force needed a replacement for the **CAC Winjeel**, which trained its pilots at Point Cook. The New Zealand company **Aero Engine Services Ltd** (AESL) answered with a design by its chief designer **P. W. C. Monk**, drawn from the **Aircruiser**, a four-seater developed from the Victa Airtourer whose rights it had bought.\n\n## Design\nMonk kept the stronger Aircruiser airframe and added a more powerful engine, a bubble canopy and side-by-side seating for student and instructor. The structure was all-metal and strengthened for aerobatics, from +6 g to -3 g. The first prototype, fitted with a 210 hp Continental IO-360, flew on 23 February 1972; a second, single-control prototype followed.\n\n## Operational career\nProduction began with an order for 24 from the Royal Thai Air Force, delivered from October 1973, and Australia then chose the **CT/4A** in turn. New Zealand received the **CT/4B**; its "Red Checkers" became the flying school''s aerobatic team from 1980. Fourteen CT/4Bs ordered by a Swiss company on behalf of Rhodesia were embargoed, stored for six years, and then sold to Australia. In 1991 a turboprop prototype failed to win over the US Air Force, but the **CT/4E**, with a 300 hp Lycoming engine, was ordered in 1998 by New Zealand and Thailand.\n\n## Place in history\nThe Rhodesian affair left the manufacturer in financial difficulty and led to the creation of Pacific Aerospace Corporation. The aircraft trained pilots in New Zealand until 4 December 2014 and in Thailand until 2020; in Australia it is known as the "plastic parrot", although it is built entirely of aluminium. One hundred and fifty-five were built.',
    (SELECT id FROM countries WHERE code = 'NZL'),
    '1971-01-01',
    '1972-02-23',
    '1973-10-01',
    387,
    963,
    (SELECT id FROM manufacturer WHERE code = 'AESL'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'PAC CT/4 Airtrainer'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.2,
  wingspan          = 7.92,
  height            = 2.59,
  wing_area         = 11.98,
  empty_weight      = 770,
  mtow              = 1180,
  service_ceiling   = 5550,
  climb_rate        = 9.3,
  g_limit_pos       = 6,
  g_limit_neg       = -3,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming AEIO-540-L1B5 (300 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1972,
  production_end    = 2008,
  units_built       = 155,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 5,
  variants          = E'- **CT/4A** : première version de série, moteur Continental de 210 ch, livrée à la Thaïlande et à l''Australie\n- **CT/4B** : version de la Nouvelle-Zélande, dérivée du CT/4A avec peu de changements, instrumentation revue\n- **CT/4C** : prototype à turbopropulseur Allison 250 (1991), jamais produit\n- **CT/4E** : version à moteur Lycoming de 300 ch et hélice tripale, produite à partir de 1998 pour la Nouvelle-Zélande et la Thaïlande\n- **CT-4F Akala** : démonstrateur de 2007 à cockpit numérique, proposé à l''Australie avec Raytheon',
  variants_en       = E'- **CT/4A**: first production version, 210 hp Continental engine, delivered to Thailand and Australia\n- **CT/4B**: New Zealand version, a CT/4A with few changes and revised instruments\n- **CT/4C**: Allison 250 turboprop prototype (1991), never produced\n- **CT/4E**: 300 hp Lycoming engine and three-bladed propeller, built from 1998 for New Zealand and Thailand\n- **CT-4F Akala**: 2007 demonstrator with a glass cockpit, offered to Australia with Raytheon',

  -- Strate 4 : qualitatif
  nickname          = 'Plastic parrot',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/PAC_CT/4_Airtrainer',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/PAC_CT/4_Airtrainer',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'New Zealand Defence Force',
  image_licence     = 'CC BY 2.0'
WHERE name = 'PAC CT/4 Airtrainer';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'PAC CT/4 Airtrainer';
