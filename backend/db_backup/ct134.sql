-- Beechcraft CT-134 Musketeer
--
-- Photo : Beechcraft CT-134 (cn M-1335, sn 134211, 211) 2011-10-24 Andre Gerwing Collection ID 002867.jpg
--   licence CC BY-SA 4.0 — André Gerwing
--   https://commons.wikimedia.org/wiki/File:Beechcraft_CT-134_(cn_M-1335,_sn_134211,_211)_2011-10-24_Andre_Gerwing_Collection_ID_002867.jpg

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
    'Beechcraft CT-134 Musketeer',
    'Beechcraft CT-134 Musketeer',
    'Beechcraft CT-134 Musketeer',
    'Beechcraft CT-134 Musketeer',
    'Le Musketeer des forces canadiennes, avion d''école qui a formé environ 5 000 pilotes en vingt et un ans',
    'The Canadian Forces'' Musketeer, an elementary trainer that taught about 5,000 pilots in twenty-one years',
    '/assets/airplanes/beechcraft-ct134.jpg',
    E'## Genèse\nAu début des années 1960, l''élève pilote de l''Aviation royale du Canada apprend sur le **de Havilland DHC-1 Chipmunk** avant de passer au jet **Canadair CT-114 Tutor**. Le quartier général décide de retirer les Chipmunk sans les remplacer, jugeant le Tutor assez facile pour s''en passer. Le taux d''échec des élèves sur jet approche alors 95 %, et il devient clair qu''un avion d''initiation est nécessaire. L''aviation canadienne, déjà cliente de **Beechcraft** pour l''Expeditor bimoteur, achète à la hâte vingt-quatre Musketeer B23 en 1971.\n\n## Conception\nDésignés **CT-134 Musketeer** dans les Forces armées canadiennes, ces appareils sont des B23 de série à moteur Lycoming O-360-A4G de 180 ch, un monomoteur à aile basse, quatre places et train fixe. Un becquet de capot, un becquet de stabilisateur horizontal et une dérive ventrale sont ajoutés pour améliorer la récupération de la vrille. Les premiers numéros de série 13401 à 13424 deviennent 134001 à 134024 pour éviter les confusions. Fin 1981, vingt-quatre Sundowner C23 de 1982 remplacent le premier lot sous le nom de **CT-134A Musketeer II**.\n\n## Carrière opérationnelle\nLe premier CT-134 arrive à la base de Portage la Prairie, au Manitoba, le 23 mars 1971. Les deux lots servent à la 3e école d''instruction en vol des Forces canadiennes, à l''école des instructeurs et à l''école centrale de pilotage de Winnipeg, avec une voltige limitée : boucles, tonneaux, chandelles et huit paresseux. Peu d''accidents sont à déplorer ; le plus grave, le 23 mars 1990, est la panne de moteur du 134229 au décollage d''Erickson, par manque de carburant. Surnommé « Muskrat » par ses élèves et instructeurs, le CT-134 est remplacé en 1992 par le Slingsby Firefly exploité sous contrat par Bombardier.\n\n## Place dans l''histoire\nEn vingt et un ans, les CT-134 et CT-134A ont formé environ 5 000 pilotes militaires canadiens. À leur retrait, leur cellule, fatiguée par des années de voltige, interdit toute revente pour le vol : ils sont donnés à des musées ou servent à l''instruction des mécaniciens. Quelques-uns subsistent comme monuments dans d''anciennes bases ou des salles de la Légion royale canadienne, un sort rare pour un avion léger de cette classe.',
    E'## Genesis\nIn the early 1960s a Royal Canadian Air Force student pilot learned on the **de Havilland DHC-1 Chipmunk** before moving to the **Canadair CT-114 Tutor** jet. Headquarters decided to withdraw the Chipmunks without replacing them, judging the Tutor easy enough to fly. The failure rate among student jet pilots then approached 95%, and it became clear an elementary trainer was needed. Already a **Beechcraft** customer for the twin-engine Expeditor, the air force hastily bought twenty-four Musketeer B23s in 1971.\n\n## Design\nDesignated **CT-134 Musketeer** in the Canadian Armed Forces, they were standard B23s with a 180 hp Lycoming O-360-A4G engine, a single-engine low-wing four-seater with fixed undercarriage. A cowling strake, a horizontal stabiliser strake and a ventral fin were added to improve spin recovery. The first serial numbers 13401 to 13424 were changed to 134001 to 134024 to avoid confusion. In late 1981 twenty-four 1982-model Sundowner C23s replaced the first batch as the **CT-134A Musketeer II**.\n\n## Operational career\nThe first CT-134 arrived at Portage la Prairie, Manitoba, on 23 March 1971. Both batches served with 3 Canadian Forces Flying Training School, the Flying Instructor School and the Central Flying School at Winnipeg, with limited aerobatics: loops, rolls, chandelles and lazy eights. Few accidents occurred; the most serious, on 23 March 1990, was the engine failure of 134229 on take-off from Erickson, caused by fuel starvation. Nicknamed ''Muskrat'' by students and instructors, the CT-134 was replaced in 1992 by the Slingsby Firefly operated under contract by Bombardier.\n\n## Place in history\nIn twenty-one years the CT-134 and CT-134A trained about 5,000 Canadian military pilots. On retirement their airframes, worn by years of aerobatics, ruled out resale for flying: they were donated to museums or used for maintenance training. A few survive as monuments at former bases and Royal Canadian Legion halls, a rare fate for a light aircraft of this class.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    '1971-03-23',
    237,
    1187,
    (SELECT id FROM manufacturer WHERE code = 'BEE'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Beechcraft CT-134 Musketeer'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.85,
  wingspan          = 9.98,
  height            = 2.51,
  wing_area         = 13.6,
  empty_weight      = 678,
  mtow              = 1111,
  service_ceiling   = 3800,
  climb_rate        = 4.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming O-360-A4K (180 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1971,
  production_end    = 1982,
  units_built       = 48,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **CT-134** : version militaire du Musketeer B23, Lycoming O-360-A4G de 180 ch, 24 exemplaires\n- **CT-134A Musketeer II** : version militaire du Sundowner C23, Lycoming O-360-A4K de 180 ch, 24 exemplaires\n- **Modifications canadiennes** : becquets de capot et de stabilisateur, dérive ventrale pour la récupération de vrille',
  variants_en       = E'- **CT-134**: military version of the Musketeer B23, 180 hp Lycoming O-360-A4G, 24 built\n- **CT-134A Musketeer II**: military version of the Sundowner C23, 180 hp Lycoming O-360-A4K, 24 built\n- **Canadian modifications**: cowling and stabiliser strakes, ventral fin for spin recovery',

  -- Strate 4 : qualitatif
  nickname          = 'Muskrat',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Beechcraft_CT-134_Musketeer',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'André Gerwing',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Beechcraft CT-134 Musketeer';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Beechcraft CT-134 Musketeer';
