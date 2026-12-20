-- FAdeA IA-100 Malvina
--
-- Photo : IA-100 despegando.jpg
--   licence CC BY 2.5 ar — Casa Rosada.
--   https://commons.wikimedia.org/wiki/File:IA-100_despegando.jpg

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
    'FAdeA IA-100 Malvina',
    'FAdeA IA-100 Malvina',
    'FAdeA IA-100 Malvina',
    'FAdeA IA-100 Malvina',
    'Le démonstrateur en composites qui doit préparer le futur entraîneur argentin',
    'The composite demonstrator meant to prepare Argentina''s future trainer',
    '/assets/airplanes/ia100-malvina.jpg',
    E'## Genèse\nÀ partir de décembre 2014, la **Fábrica Argentina de Aviones** (FAdeA) lance l''IA-100 pour montrer ses capacités actuelles de conception et de production, et en faire la base d''un futur entraîneur argentin. Le projet comprend quatre phases : un démonstrateur technologique, un avion utilitaire certifié FAR 23, une version militaire de l''armée de l''air (l''**IA-74**) et un quadriplace à moteur plus puissant.\n\n## Conception\nL''avion s''inspire de l''appareil allemand **Grob G 120**. C''est un monomoteur biplace côte à côte, à aile basse et train fixe, entièrement en matériaux composites, des procédés courants dans l''industrie mais encore neufs pour FAdeA. Il reçoit un **Lycoming AEIO-360** de 180 ch et peut voler aux instruments ; une partie des pièces est conçue et fabriquée par des PME argentines.\n\n## Essais\nMontré au public en 2015 comme démonstrateur, le prototype vole pour la première fois le 8 août 2016, pour 58 minutes. La force aérienne argentine demande ensuite des modifications pour le rendre apte à un usage militaire plus exigeant : voltige, avionique de vol aux instruments avec planche de bord tout écran et train d''atterrissage rétractable.\n\n## Place dans l''histoire\nEn août 2020, le ministère argentin de la Défense baptise l''appareil « Malvina », nom espagnol des îles Malouines. L''IA-100 est resté un démonstrateur en exemplaire unique ; sa vocation est de servir de point de départ à un entraîneur militaire national, l''IA-74 demandé par l''armée de l''air.',
    E'## Genesis\nFrom December 2014 the **Fábrica Argentina de Aviones** (FAdeA) launched the IA-100 to show its current design and production capabilities, and to make it the basis of a future Argentine trainer. The project has four phases: a technology demonstrator, a utility aircraft certified to FAR 23, a military version for the air force (the **IA-74**) and a four-seater with a more powerful engine.\n\n## Design\nThe aircraft draws on the German **Grob G 120**. It is a single-engined, side-by-side two-seater with a low wing and fixed undercarriage, built entirely of composite materials, processes common in industry but still new to FAdeA. It has a 180 hp **Lycoming AEIO-360** and can fly on instruments; part of the components were designed and made by Argentine small companies.\n\n## Testing\nShown to the public in 2015 as a demonstrator, the prototype first flew on 8 August 2016, for 58 minutes. The Argentine air force then asked for changes to make it suitable for more demanding military use: aerobatics, instrument-flight avionics with a glass cockpit and a retractable undercarriage.\n\n## Place in history\nIn August 2020 the Argentine Ministry of Defence named the aircraft "Malvina", the Spanish name of the Falkland Islands. The IA-100 remains a single demonstrator; its purpose is to serve as the starting point of a national military trainer, the IA-74 requested by the air force.',
    (SELECT id FROM countries WHERE code = 'ARG'),
    '2014-12-01',
    '2016-08-08',
    NULL,
    250,
    850,
    (SELECT id FROM manufacturer WHERE code = 'FADA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'En développement',
    'In development'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'FAdeA IA-100 Malvina'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'FAdeA IA-100 Malvina'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.8,
  wingspan          = 9.4,
  height            = 2.4,
  wing_area         = 12.5,
  empty_weight      = 637,
  mtow              = 950,
  service_ceiling   = 5486,
  climb_rate        = 6.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming AEIO-360-B1F (180 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 2016,
  production_end    = 2016,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **IA-100A** : prototype biplace, démonstrateur de 2016\n- **IA-100B** : version de série prévue, triplace, moteur de 260 ch, hélice tripale, train rétractable\n- **IA-74** : variante militaire envisagée, voltige et avionique de vol aux instruments',
  variants_en       = E'- **IA-100A**: two-seat prototype, the 2016 demonstrator\n- **IA-100B**: planned production version, three seats, 260 hp engine, three-blade propeller, retractable undercarriage\n- **IA-74**: planned military variant, aerobatic and instrument-flight avionics',

  -- Strate 4 : qualitatif
  nickname          = 'Malvina',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/IA-100',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/FAdeA_IA-100_Malvina',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Casa Rosada',
  image_licence     = 'CC BY 2.5 AR'
WHERE name = 'FAdeA IA-100 Malvina';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'FAdeA IA-100 Malvina';
