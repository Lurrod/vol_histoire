-- Lockheed WC-130 Hercules
--
-- Photo : RIAT 2023 WC-130 Hercules (cropped).jpg
--   licence CC BY-SA 2.0 — Airwolfhound
--   https://commons.wikimedia.org/wiki/File:RIAT_2023_WC-130_Hercules_(cropped).jpg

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
    'Lockheed WC-130',
    'Lockheed WC-130',
    'Lockheed WC-130 Hercules',
    'Lockheed WC-130 Hercules',
    'Le Hercules chasseur d''ouragans : des sondes larguées dans l''œil des cyclones depuis 1965',
    'The Hercules that hunts hurricanes: dropsondes released into the eye of storms since 1965',
    '/assets/airplanes/lockheed-wc130.jpg',
    E'## Genèse\nLe service météorologique de l''US Air Force (Air Weather Service, AWS) reçoit son premier **C-130 Hercules** en 1962, pour des missions de prélèvement atmosphérique : l''Union soviétique vient de reprendre ses essais nucléaires, au lendemain de l''approbation, le 31 août 1961, d''un plan qui confie ces missions à l''AWS. Cinq **C-130B** neufs, configurés en usine pour cette tâche, sont les premiers Hercules météo. Dans le même temps, l''AWS cherche à remplacer ses WB-50, usés par la fatigue du métal et victimes de six accidents entre 1956 et 1960, puis ses WB-47E ; en 1965, elle juge le WC-130 mieux adapté.\n\n## Conception\nLe WC-130 est un C-130 doté d''instruments météo et d''un système de largage de sondes, avec un météorologue à bord. Matériel et pupitres sont montés sur des palettes amovibles à l''avant de la soute, ce qui garde une capacité de fret. La sonde, un cylindre de 41 cm pour 1,1 kg freiné par un petit parachute, mesure en descendant température, humidité, pression et vent. La désignation WC-130 est fixée le 25 août 1965. Sur le WC-130J, des réservoirs de voilure permettent près de 18 heures de vol, et un radiomètre à fréquence variable, posé en 2007-2008, mesure en continu le vent de surface et la pluie.\n\n## Carrière opérationnelle\nLa première mission de « chasse à l''ouragan » est volée le 27 août 1965 dans l''œil de **Betsy**, la tempête la plus destructrice enregistrée jusque-là. Au Vietnam, trois C-130A cédés par le Tactical Air Command en 1966 conduisent l''**opération Popeye**, une opération de pluie provoquée en Asie du Sud-Est ; équipés de sondes début 1967, ils volent depuis Udorn, en Thaïlande, avec le 54e escadron, avant de redevenir des C-130A en 1971. Après l''ouragan Camille (1969) et le retrait des WB-47, douze C-130B sont modifiés pour le programme **Seek Cloud**, puis quinze HC-130H deviennent des **WC-130H** en 1973-1975. Le 12 octobre 1974, un WC-130H du 54e escadron et ses six hommes disparaissent dans le typhon Bess, sans trace retrouvée. Le **WC-130J**, premier modèle neuf depuis 1965, entre en service en 1999.\n\n## Place dans l''histoire\nLe WC-130 est la principale source de données du National Hurricane Center : il traverse les cyclones tropicaux entre 150 et 3 050 m d''altitude, jusque dans l''œil, et ses relevés transmis par satellite accroissent la précision des prévisions d''ouragans jusqu''à 30 %. Depuis 1965, 50 WC-130 de cinq versions ont servi. En mai 2014, les dix WC-130J de la réserve de l''US Air Force, au 53e escadron de reconnaissance météorologique, en étaient les seuls exemplaires en service.',
    E'## Genesis\nThe US Air Force''s Air Weather Service (AWS) received its first **C-130 Hercules** in 1962 for air sampling missions: the Soviet Union had just resumed nuclear testing, the day after a plan giving these missions to the AWS was approved on 31 August 1961. Five new **C-130B**s, factory-configured for the task, were the first weather Hercules. At the same time the AWS was looking to replace its WB-50s, worn down by metal fatigue and the victims of six accidents between 1956 and 1960, then its WB-47Es; by 1965 it judged the WC-130 better suited.\n\n## Design\nThe WC-130 is a C-130 fitted with weather instruments and a dropsonde system, with a meteorologist on board. Equipment and consoles sit on removable pallets at the front of the cargo compartment, which keeps a freight capability. The sonde, a 41 cm cylinder weighing 1.1 kg slowed by a small parachute, measures temperature, humidity, pressure and wind as it falls. The WC-130 designation was fixed on 25 August 1965. On the WC-130J, wing tanks allow almost 18 hours aloft, and a stepped-frequency microwave radiometer, fitted in 2007-2008, continuously measures surface wind and rainfall.\n\n## Operational career\nThe first ''hurricane hunting'' mission was flown on 27 August 1965 into the eye of **Betsy**, the most destructive storm recorded up to that time. In Vietnam, three C-130As obtained from Tactical Air Command in 1966 flew **Operation Popeye**, a rain-making operation in Southeast Asia; fitted with dropsondes in early 1967, they flew from Udorn, Thailand, with the 54th squadron before reverting to C-130A standard in 1971. After Hurricane Camille (1969) and the withdrawal of the WB-47s, twelve C-130Bs were modified for the **Seek Cloud** programme, then fifteen HC-130Hs became **WC-130H**s in 1973-1975. On 12 October 1974 a WC-130H of the 54th squadron and its six crew disappeared in Typhoon Bess, with no trace ever found. The **WC-130J**, the first new-build model since 1965, entered service in 1999.\n\n## Place in history\nThe WC-130 is the National Hurricane Center''s main data source: it flies through tropical cyclones between 150 and 3,050 m, into the eye itself, and its readings relayed by satellite improve the accuracy of hurricane forecasts by up to 30%. Since 1965, 50 WC-130s in five versions have served. In May 2014 the ten WC-130Js of the US Air Force Reserve, with the 53rd Weather Reconnaissance Squadron, were the only ones in service.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    '1962-01-01',
    670,
    3000,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed WC-130'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Lockheed WC-130'), (SELECT id FROM tech WHERE name = 'Système de prélèvement atmosphérique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed WC-130'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'Lockheed WC-130'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed WC-130'), (SELECT id FROM wars WHERE name = 'Guerre froide')),
((SELECT id FROM airplanes WHERE name = 'Lockheed WC-130'), (SELECT id FROM wars WHERE name = 'Guerre du Vietnam'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 29.79,
  wingspan          = 40.41,
  height            = 11.84,
  wing_area         = 162.1,
  empty_weight      = NULL,
  mtow              = 70307,
  service_ceiling   = 8500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 5,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce AE 2100D3 (4 637 ch)',
  engine_count      = 4,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1962,
  production_end    = NULL,
  units_built       = 50,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **WC-130B** : cinq C-130B neufs en 1962, puis douze autres modifiés en 1970-1971 (Seek Cloud)\n- **WC-130E** : six appareils en 1965 pour remplacer les WB-47E à Guam, retirés en 1993\n- **WC-130A** : trois C-130A de 1967 à 1970, pour l''opération Popeye et la météo en Asie du Sud-Est\n- **WC-130H** : quinze HC-130H convertis en 1973-1975, remplacés par le J entre 1999 et 2005\n- **WC-130J** : dix appareils neufs, en service depuis 1999',
  variants_en       = E'- **WC-130B**: five new C-130Bs in 1962, then twelve more modified in 1970-1971 (Seek Cloud)\n- **WC-130E**: six aircraft in 1965 to replace the WB-47Es at Guam, retired in 1993\n- **WC-130A**: three C-130As from 1967 to 1970, for Operation Popeye and weather reconnaissance in Southeast Asia\n- **WC-130H**: fifteen HC-130Hs converted in 1973-1975, replaced by the J between 1999 and 2005\n- **WC-130J**: ten new-build aircraft, in service since 1999',

  -- Strate 4 : qualitatif
  nickname          = 'Hurricane Hunter',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_WC-130',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_WC-130',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Airwolfhound',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Lockheed WC-130';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed WC-130';
