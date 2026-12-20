-- Fuji TACOM (drone polyvalent lancé en vol)
--
-- Photo : JASDF UAV(1001) at Gifu Air Base October 25, 2015 01.jpg
--   licence CC BY-SA 4.0 — Hunini
--   https://commons.wikimedia.org/wiki/File:JASDF_UAV(1001)_at_Gifu_Air_Base_October_25,_2015_01.jpg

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
    'Fuji TACOM',
    'Fuji TACOM',
    'Fuji TACOM (drone polyvalent lancé en vol)',
    'Fuji TACOM air-launched multi-role UAV',
    'Un drone furtif japonais à ailes repliables, largué par un F-4EJ puis un F-15J',
    'A Japanese stealthy drone with folding wings, dropped from an F-4EJ and later an F-15J',
    '/assets/airplanes/fuji-tacom.jpg',
    E'## Genèse\nEn 1995, l''Institut de recherche et développement technique (TRDI) japonais lance le programme **TACOM** (de l''anglais *Tayouto Cogata Mujinki*, « petit drone polyvalent ») pour étudier un drone lancé depuis un avion de la force aérienne d''autodéfense. Aucune mission précise n''est visée ; renseignement, reconnaissance, guerre électronique, leurre ou cible figurent parmi les emplois envisagés. **Fuji Heavy Industries** reçoit le contrat la même année.\n\n## Conception\nLe drone adopte une aile delta repliable, une prise d''air unique au-dessus du fuselage avec conduit en S pour réduire la signature radar, et un turbofan **Teledyne CAE 382-10J**. Ses petites ailes ne le commandent pas : il se pilote par ses empennages, avec des dérives ventrales pour la stabilité. Airbags et parachute assurent la récupération. Entre 1995 et 1998, Fuji construit six appareils, la station au sol et les kits qui permettent à un **F-4EJ** de les emporter.\n\n## Essais\nLes essais s''étendent de 1997 à 2001. Le 7 mai 1999, le TACOM accomplit son premier vol entièrement autonome. Le programme s''achève en 2001 avec 22 vols du F-4EJ et cinq vols indépendants du drone. Un second programme, le « système de recherche de drone », court de 2004 à 2011 pour 10,3 milliards de yens : le drone, agrandi, reçoit un anticollision, un transpondeur de contrôle aérien et des capteurs ventraux, et est largué depuis un **F-15J** depuis la base de Gifu.\n\n## Place dans l''histoire\nLe TACOM n''est jamais entré en service : c''est un banc d''essai qui a validé quatre techniques, soit la forme furtive à grande vitesse, le déploiement des ailes, la navigation hybride GPS et le suivi autonome de cible. Il est retiré en 2011.',
    E'## Genesis\nIn 1995 Japan''s Technical Research and Development Institute (TRDI) began the **TACOM** programme (from the Japanese *Tayouto Cogata Mujinki*, "multi-role small UAV") to study an air-launched drone for the Japan Air Self-Defense Force. No specific mission was set; intelligence, reconnaissance, electronic warfare, decoy and aerial target were among the roles envisaged. **Fuji Heavy Industries** won the contract that same year.\n\n## Design\nThe drone has a foldable delta wing, a single intake above the fuselage with an S-duct to cut radar signature, and a **Teledyne CAE 382-10J** turbofan. Its small wings carry no control surfaces: it is steered by its stabilisers, with ventral fins for stability. Airbags and a parachute recover it. Between 1995 and 1998 Fuji built six aircraft, the ground station and the kits that let an **F-4EJ** carry them.\n\n## Testing\nTrials ran from 1997 to 2001. On 7 May 1999 the TACOM made its first fully autonomous flight. The programme ended in 2001 with 22 F-4EJ flights and five independent flights by the drone. A second programme, the "Unmanned Aerial Research System", ran from 2004 to 2011 for 10.3 billion yen: the enlarged drone gained a collision-avoidance system, an air traffic control transponder and ventral sensors, and was dropped from an **F-15J** operating from Gifu.\n\n## Place in history\nThe TACOM never entered service: it was a test bed that validated four technologies, namely a high-speed stealthy shape, wing deployment, hybrid GPS navigation and autonomous target tracking. It was retired in 2011.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    '1995-01-01',
    '1999-05-07',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'FUJ'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fuji TACOM'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'Fuji TACOM'), (SELECT id FROM tech WHERE name = 'Conception furtive'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fuji TACOM'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 4.7,
  wingspan          = 2.5,
  height            = 1.6,
  wing_area         = NULL,
  empty_weight      = 619,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Teledyne CAE 382-10J',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1995,
  production_end    = 1998,
  units_built       = 6,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **TACOM (1re génération)** : 4,7 m, 619 kg à vide, largué par un F-4EJ (1997-2001).\n- **Système de recherche de drone (2004-2011)** : 5,2 m, 700 kg, anticollision, transpondeur et capteurs ventraux, largué par un F-15J.',
  variants_en       = E'- **TACOM (first generation)**: 4.7 m, 619 kg empty, dropped from an F-4EJ (1997-2001).\n- **Unmanned Aerial Research System (2004-2011)**: 5.2 m, 700 kg, collision avoidance, transponder and ventral sensors, dropped from an F-15J.',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fuji_TACOM',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Hunini',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Fuji TACOM';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'moderee' WHERE name = 'Fuji TACOM';
