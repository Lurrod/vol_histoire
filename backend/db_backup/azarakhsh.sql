-- HESA Azarakhsh
--
-- Photo : An IRIAF HESA Azarakhsh in Vahdati Airbase Air Show.JPG
--   licence CC BY-SA 3.0 — Marjan-shivA
--   https://commons.wikimedia.org/wiki/File:An_IRIAF_HESA_Azarakhsh_in_Vahdati_Airbase_Air_Show.JPG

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
    'HESA Azarakhsh',
    'HESA Azarakhsh',
    'HESA Azarakhsh',
    'HESA Azarakhsh',
    'Premier chasseur à réaction iranien selon Téhéran, F-5 reconstruit et rebaptisé selon les observateurs',
    'Iran''s first home-built jet fighter according to Tehran, a rebuilt and renamed F-5 according to observers',
    '/assets/airplanes/hesa-azarakhsh.jpg',
    E'## Genèse\nEn avril 1997, le général de brigade **Arasteh**, chef d''état-major adjoint des forces armées iraniennes, annonce que l''Iran a conçu, construit et essayé avec succès son premier avion de combat : l''**Azarakhsh**, « foudre » en persan. Le programme réunit à Ispahan l''armée, le ministère de la Défense et l''avionneur **HESA**. Téhéran le présente comme le premier chasseur à réaction fabriqué dans le pays.\n\n## Conception\nVu de l''extérieur, rien ne distingue l''Azarakhsh du **Northrop F-5E Tiger II** américain : aucune différence connue n''a été relevée entre les deux appareils. Ce constat, ajouté au très petit nombre d''exemplaires aperçus depuis l''annonce de la production, conduit la plupart des observateurs à y voir des F-5 existants reconstruits et rebaptisés, plutôt que des avions neufs. L''Iran n''a publié aucune donnée sur l''appareil : sa motorisation, ses performances et ses capacités réelles restent inconnues.\n\n## Carrière opérationnelle\nSelon l''Iran, la production commence à la fin de 1997 ; à la mi-2000, quatre avions seraient en essais opérationnels, avec une cadence annoncée d''une dizaine d''appareils par an. Le 17 mai 2000, le commandant par intérim de l''armée de l''air déclare l''Azarakhsh entré en production de série, et six exemplaires sont signalés en service en 2001. Le 5 août 2007, un Azarakhsh réussit un vol d''essai ; le lendemain, le ministre de la Défense **Mostafa Mohammad-Najjar** affirme qu''il en est au stade de la production industrielle et que la série démarrera « à l''avenir ». Aucun engagement au combat n''est connu.\n\n## Place dans l''histoire\nL''Azarakhsh ouvre une lignée plus qu''il ne crée un avion. Le **HESA Saeqeh**, qui en dérive, entrerait en service le 22 septembre 2007 sans qu''aucune performance n''ait été publiée ; le **HESA Kowsar**, dévoilé en août 2018 en versions monoplace et biplace, suit à son tour. Tous partagent la cellule du F-5 et sont présentés comme des créations nationales. L''Azarakhsh marque ainsi les débuts d''une industrie iranienne qui prolonge et rebaptise les chasseurs américains dont elle dispose déjà.',
    E'## Genesis\nIn April 1997, Brigadier General **Arasteh**, a deputy head of the General Staff of the Iranian Armed Forces, announced that Iran had successfully designed, built and tested its first combat aircraft: the **Azarakhsh**, Persian for “thunderbolt”. The programme brought together in Isfahan the military, the Ministry of Defence and the aircraft manufacturer **HESA**. Tehran presented it as the first jet fighter manufactured in the country.\n\n## Design\nFrom the outside, nothing sets the Azarakhsh apart from the American **Northrop F-5E Tiger II**: no difference between the two aircraft has been identified. That observation, added to the very small number of examples seen since production was announced, leads most observers to regard them as existing F-5s rebuilt and renamed rather than new aircraft. Iran has released no data on the aircraft: its engines, performance and real capabilities remain unknown.\n\n## Operational career\nAccording to Iran, production began in late 1997; by mid-2000 four aircraft were said to be undergoing operational tests, at an announced rate of around ten aircraft a year. On 17 May 2000 the acting commander of the air force declared that the Azarakhsh had reached mass production, and six examples were reported in service in 2001. On 5 August 2007 an Azarakhsh completed a successful test flight; the next day Defence Minister **Mostafa Mohammad-Najjar** stated that it had reached the stage of industrial production and that mass production would start “in the future”. No combat use is known.\n\n## Place in history\nThe Azarakhsh opened a line more than it created an aircraft. The **HESA Saeqeh**, derived from it, reportedly entered service on 22 September 2007 without any performance figures being released; the **HESA Kowsar**, unveiled in August 2018 in single-seat and two-seat versions, followed in turn. All share the F-5 airframe and all are presented as national creations. The Azarakhsh thus marks the beginning of an Iranian industry that extends and renames the American fighters it already has.',
    (SELECT id FROM countries WHERE code = 'IRN'),
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'HESA'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Azarakhsh'), (SELECT id FROM tech WHERE name = 'Aile en flèche légère'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Azarakhsh'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1997,
  production_end    = NULL,
  units_built       = 6,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Azarakhsh** : monoplace annoncé en avril 1997, sans différence connue avec le F-5E ; six exemplaires signalés en service en 2001\n- **Saeqeh** : dérivé de l''Azarakhsh, entré en service selon l''Iran le 22 septembre 2007\n- **Kowsar** : dévoilé en août 2018 en versions monoplace et biplace, sur la même cellule de F-5',
  variants_en       = E'- **Azarakhsh**: single-seater announced in April 1997, with no known difference from the F-5E; six reported in service in 2001\n- **Saeqeh**: derived from the Azarakhsh, in service according to Iran from 22 September 2007\n- **Kowsar**: unveiled in August 2018 in single-seat and two-seat versions, on the same F-5 airframe',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/HESA_Azarakhsh',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/HESA_Azarakhsh',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Marjan-shivA',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'HESA Azarakhsh';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'HESA Azarakhsh';
