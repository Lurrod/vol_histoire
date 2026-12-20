-- Ukrspecsystems Shark
--
-- Photo : SHARK UAV.jpg
--   licence CC BY-SA 4.0 — Karpenko01
--   https://commons.wikimedia.org/wiki/File:SHARK_UAV.jpg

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
    'Ukrspecsystems Shark',
    'Ukrspecsystems Shark',
    'Ukrspecsystems Shark',
    'Ukrspecsystems Shark',
    'Un drone de 12,5 kg conçu en pleine invasion pour guider l''artillerie ukrainienne',
    'A 12.5 kg drone designed in the middle of the invasion to guide Ukrainian artillery',
    '/assets/airplanes/ukrspecsystems-shark.jpg',
    E'## Genèse\nLe **Shark** (en ukrainien ШАРК) est un drone de surveillance de la société ukrainienne **Ukrspecsystems**. Elle en entame le développement le 24 février 2022, le jour de l''invasion russe à grande échelle, et les essais en vol commencent moins de six mois plus tard. Il reprend l''expérience acquise au combat avec les drones plus grands des séries **PD-1** et **PD-2**, et sert à surveiller le champ de bataille et à régler les tirs.\n\n## Conception\nCe monoplan à hélice propulsive, de 3,4 m d''envergure, ne pèse que 12,5 kg. Lancé à la catapulte, il monte jusqu''à 3 000 m, croise à 75 km/h, atteint 130 km/h en pointe et se pose sous parachute. Sa liaison chiffrée en AES256 lui permet de pénétrer jusqu''à 80 km derrière les lignes adverses malgré la guerre électronique, pour une portée maximale d''environ 300 km. Sa caméra Full HD à zoom optique ×30 observe une cible à 5 km ; une version thermique voit de nuit. Un seul poste de contrôle peut conduire plusieurs appareils.\n\n## Carrière opérationnelle\nEn 2022, la fondation de **Serhiy Prytula** annonce l''achat d''un système Shark pour les forces armées ukrainiennes ; elle en a acquis trois en 2023. Le 1er novembre 2022, OKKO et la fondation **Come Back Alive** lancent une collecte de 325 millions de hryvnias pour 25 systèmes, soit 75 drones, 25 véhicules Torsus de Pulsar Expo aménagés en postes de commandement et 25 lanceurs. Un système complet, avec trois drones et un véhicule, revient à environ 325 000 dollars.\n\n## Place dans l''histoire\nLe Shark appartient à la génération de drones ukrainiens conçus après février 2022 et financés en partie par des collectes. Il vise un besoin précis : un appareil léger, résistant au brouillage et aux conditions météo difficiles, capable de guider longtemps l''artillerie de gros calibre. Ses acheteurs sont des fondations plutôt que l''État, ce qui dit autant de la guerre que de l''appareil.',
    E'## Genesis\nThe **Shark** (Ukrainian ШАРК) is a surveillance drone from the Ukrainian company **Ukrspecsystems**. It began development on 24 February 2022, the day of the full-scale Russian invasion, and flight tests started less than six months later. It builds on combat experience with the larger **PD-1** and **PD-2** series drones and is used to watch the battlefield and adjust fire.\n\n## Design\nThis pusher-propeller monoplane, 3.4 m in span, weighs only 12.5 kg. Launched by catapult, it climbs to 3,000 m, cruises at 75 km/h, reaches 130 km/h at best and lands by parachute. Its AES256-encrypted data link lets it penetrate up to 80 km behind enemy lines despite electronic warfare, for a maximum range of about 300 km. Its Full HD camera with 30x optical zoom observes a target 5 km away; a thermal version sees at night. A single control station can fly several aircraft.\n\n## Operational career\nIn 2022 the **Serhiy Prytula** charity foundation announced the purchase of a Shark system for the Ukrainian armed forces; it had acquired three by 2023. On 1 November 2022 OKKO and the **Come Back Alive** foundation launched a fundraiser of 325 million hryvnias for 25 systems: 75 drones, 25 Torsus vehicles from Pulsar Expo fitted out as command posts and 25 launchers. A complete system, with three drones and a vehicle, costs about $325,000.\n\n## Place in history\nThe Shark belongs to the generation of Ukrainian drones designed after February 2022 and partly paid for by fundraising. It answers a precise need: a light aircraft that resists jamming and difficult weather and can guide heavy-calibre artillery for long periods. Its buyers are foundations rather than the state, which says as much about the war as about the aircraft.',
    (SELECT id FROM countries WHERE code = 'UKR'),
    '2022-02-24',
    NULL,
    NULL,
    130,
    300,
    (SELECT id FROM manufacturer WHERE code = 'UKRS'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Ukrspecsystems Shark'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Ukrspecsystems Shark'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Ukrspecsystems Shark'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Ukrspecsystems Shark'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 3.4,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 12.5,
  mtow              = NULL,
  service_ceiling   = 3000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **USG-231** : module de jour, caméra Full HD à zoom optique ×30 et zoom numérique ×3, protection contre la buée\n- **USG-231-T** : module de nuit à imageur thermique non refroidi, rotation sur 360°\n- **Système complet** : trois drones, lanceur au sol et équipements, monté sur un véhicule Torsus aménagé en poste de commandement',
  variants_en       = E'- **USG-231**: day module, Full HD camera with 30x optical and 3x digital zoom, anti-fogging protection\n- **USG-231-T**: night module with an uncooled thermal imager, 360° rotation\n- **Complete system**: three drones, ground launcher and equipment, carried on a Torsus vehicle fitted out as a command post',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Ukrspecsystems_Shark',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Karpenko01',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Ukrspecsystems Shark';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Ukrspecsystems Shark';
