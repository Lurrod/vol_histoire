-- Baykar Bayraktar Mini UAV
--
-- Photo : ISTANBUL DHA GOZCU1.jpg
--   licence CC BY-SA 4.0 — Bayhaluk
--   https://commons.wikimedia.org/wiki/File:ISTANBUL_DHA_GOZCU1.jpg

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
    'Bayraktar Mini',
    'Bayraktar Mini',
    'Baykar Bayraktar Mini UAV',
    'Baykar Bayraktar Mini UAV',
    'Le petit drone électrique lancé à la main qui a lancé les drones de Baykar',
    'The small hand-launched electric drone that started Baykar''s drone line',
    '/assets/airplanes/bayraktar-mini.jpg',
    E'## Genèse\nLes travaux sur le **Bayraktar Mini** commencent en 2004, avec l''idée d''un système de reconnaissance et de surveillance de jour comme de nuit, à courte portée. Le premier prototype, le **Bayraktar A**, est mis au point en 2005 ; après des démonstrations de vol autonome réussies, **Baykar** obtient un contrat de série. Le premier lot commandé par les forces armées turques compte 19 appareils, déployés surtout dans le sud-est de la Turquie pour des opérations antiterroristes.\n\n## Conception\nC''est un drone miniature à moteur électrique et batterie, entièrement en composites, lancé à la main et récupéré en se posant sur le ventre, ou sous parachute. Le **Bayraktar A** mesure 1,2 m pour 1,6 m d''envergure et 3,5 kg ; le **Bayraktar B** passe à 1,9 m d''envergure et 4,5 kg, avec une portée de liaison de 15 km, plus d''une heure d''autonomie et une vitesse de croisière de 110 km/h. Il emporte une caméra CCD et une caméra thermique, orientables selon les versions. Navigation par points de passage, communication numérique sécurisée, retour automatique au point de départ et atterrissage sous parachute en cas de perte de liaison : le système est pensé pour de petites unités, en terrain et météo difficiles.\n\n## Carrière opérationnelle\nAprès des centaines d''heures d''essais et des retours d''expérience, le système est profondément modifié : le **Bayraktar B** devient opérationnel en décembre 2007 dans les forces armées turques. Il est présenté au grand public en 2010, lors de l''exercice Efes. Le Qatar l''achète en 2012, et la liste des utilisateurs mentionne aussi la Libye en 2020 et l''Ukraine en 2022. En 2021, le système cumule plus de 100 000 heures de vol. Selon l''entreprise, la version la plus récente, le Mini UAV D, offre une portée de liaison double et une altitude maximale triple de ses prédécesseurs.\n\n## Place dans l''histoire\nLe Mini est l''un des premiers produits en série de **Baykar** dans le domaine des drones, bien avant les **Bayraktar TB2** et **Akıncı** qui ont fait la réputation de l''entreprise. Plus de 500 exemplaires ont été construits. Son principe, un drone que le fantassin sort d''un sac et lance à la main, est resté celui des petits drones tactiques d''observation.',
    E'## Genesis\nWork on the **Bayraktar Mini** began in 2004, with the idea of a short-range day-and-night reconnaissance and surveillance system. The first prototype, the **Bayraktar A**, was developed in 2005; after successful autonomous flight demonstrations, **Baykar** received a production contract. The first batch ordered by the Turkish Armed Forces consisted of 19 aircraft, deployed mainly in south-eastern Turkey for counter-terrorism operations.\n\n## Design\nIt is a miniature drone with an electric motor and battery, entirely composite, launched by hand and recovered by belly landing or parachute. The **Bayraktar A** is 1.2 m long with a 1.6 m span and weighs 3.5 kg; the **Bayraktar B** grows to a 1.9 m span and 4.5 kg, with a 15 km link range, over an hour of endurance and a cruise speed of 110 km/h. It carries a CCD camera and a thermal camera, steerable depending on the version. Waypoint navigation, secure digital communication, automatic return to the launch point and parachute landing if the link is lost: the system is designed for small units in harsh terrain and weather.\n\n## Operational career\nAfter hundreds of hours of trials and feedback, the system was heavily modified: the **Bayraktar B** became operational in December 2007 with the Turkish Armed Forces. It was shown to the general public in 2010, during the Efes exercise. Qatar bought it in 2012, and the list of users also names Libya in 2020 and Ukraine in 2022. By 2021 the system had logged more than 100,000 flight hours. According to the company, the latest version, the Mini UAV D, has twice the link range and three times the maximum altitude of its predecessors.\n\n## Place in history\nThe Mini is one of **Baykar**''s first series-produced drones, long before the **Bayraktar TB2** and **Akıncı** that made the company''s name. More than 500 have been built. Its principle, a drone the infantryman takes out of a bag and throws into the air, has remained that of small tactical observation drones.',
    (SELECT id FROM countries WHERE code = 'TUR'),
    '2004-01-01',
    '2006-10-01',
    '2007-12-01',
    NULL,
    15,
    (SELECT id FROM manufacturer WHERE code = 'BAY'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Bayraktar Mini'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Bayraktar Mini'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Bayraktar Mini'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Bayraktar Mini'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.2,
  wingspan          = 1.9,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 4.5,
  service_ceiling   = 3658,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique sur batterie',
  engine_count      = 1,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 500,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 4,
  variants          = E'- **Bayraktar A** : prototype de 2005, 1,6 m d''envergure et 3,5 kg, caméras fixes\n- **Bayraktar B** : version opérationnelle depuis décembre 2007, 1,9 m d''envergure et 4,5 kg, caméras orientables\n- **Mini UAV D** : version la plus récente, portée de liaison et altitude maximale accrues\n- **Station portative** : terminal de commande au sol transportable en sac',
  variants_en       = E'- **Bayraktar A**: 2005 prototype, 1.6 m span and 3.5 kg, fixed cameras\n- **Bayraktar B**: operational version since December 2007, 1.9 m span and 4.5 kg, steerable cameras\n- **Mini UAV D**: latest version, greater link range and maximum altitude\n- **Portable station**: ground control terminal carried in a bag',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Mini_UAV_Baykar_Bayraktar',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Bayraktar_Mini',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Bayhaluk',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Bayraktar Mini';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Bayraktar Mini';
