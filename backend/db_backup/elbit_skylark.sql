-- Elbit Systems Skylark
--
-- Photo : Elbit Skylark.jpg
--   licence CC BY-SA 4.0 — CroPatriot
--   https://commons.wikimedia.org/wiki/File:Elbit_Skylark.jpg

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
    'Elbit Skylark',
    'Elbit Skylark',
    'Elbit Systems Skylark',
    'Elbit Systems Skylark',
    'Mini-drone israélien lancé à la main, qui se pose en décrochage sur un coussin gonflable',
    'Hand-launched Israeli mini-drone that lands in a deep stall on an inflatable cushion',
    '/assets/airplanes/elbit-skylark.jpg',
    E'## Genèse\nLe Skylark répond à un besoin simple : donner aux unités au sol un œil au-delà de la colline. **Elbit Systems** le conçoit comme un mini-drone de surveillance et de reconnaissance tactiques, porté à dos d''homme et lancé à la main. Les premiers modèles entrent en service en 2008 ; en mars de la même année, les forces spéciales françaises du Commando parachutiste de l''air n° 10 le choisissent à leur tour.\n\n## Conception\nLe **Skylark I** mesure 2,2 m de long pour 2,4 m d''envergure et pèse 5,5 kg. Sa charge utile, une caméra CCD de jour ou, en option, une caméra infrarouge FLIR pour la nuit, envoie une vidéo en temps réel à une station sol portable. Il vole de 37 à 74 km/h, jusqu''à 4 900 m, pendant deux heures. Pour revenir, il effectue un décrochage profond et se pose sur un petit coussin gonflable. Le **Skylark II**, dévoilé en 2006, change d''échelle : 5 m d''envergure, 43 kg, un moteur électrique de 4 kW, deux opérateurs et un véhicule de la classe du Humvee.\n\n## Carrière opérationnelle\nDéployé en Afghanistan et en Irak, le Skylark est d''abord l''outil de l''armée israélienne. Pendant l''opération **Bordure protectrice**, lancée le 8 juillet 2014, chaque brigade d''active et de réserve reçoit au moins deux appareils et les fait voler sans relâche ; au 12 août, quelque 18 systèmes ont accumulé plusieurs centaines d''heures, en transmettant renseignements et données d''acquisition d''objectifs aux combattants. Sa petite taille a un revers : le 22 juillet 2015, les Brigades al-Qassam du Hamas en capturent un et affirment le réutiliser, et pendant la **guerre Israël-Hamas** de 2023, le Hamas et le Jihad islamique palestinien en auraient capturé au moins deux.\n\n## Place dans l''histoire\nLe Skylark a été choisi par plus de vingt utilisateurs, de la République tchèque au Mexique et à la Corée du Sud, mais pas toujours pour longtemps : l''Australie l''a remplacé par le Wasp III et le Canada par le **RQ-11 Raven** d''AeroVironment. La famille s''est élargie avec le **Skylark 3**, dévoilé en février 2016 : lancé par catapulte pneumatique, il emporte 10 kg de charge utile à plus de 100 km, et sa version hybride tient l''air jusqu''à 18 heures.',
    E'## Genesis\nThe Skylark answers a simple need: giving ground units an eye over the hill. **Elbit Systems** designed it as a man-packed, hand-launched mini-drone for tactical surveillance and reconnaissance. The first models entered service in 2008; in March that year France''s special forces of Commando Parachutiste de l''Air No. 10 also selected it.\n\n## Design\nThe **Skylark I** is 2.2 m long with a 2.4 m span and weighs 5.5 kg. Its payload, a daylight CCD camera or an optional FLIR for night operations, sends real-time video to a portable ground station. It flies at 37 to 74 km/h, up to 4,900 m, for two hours. To come home it performs a deep stall and lands on a small inflatable cushion. The **Skylark II**, unveiled in 2006, moved up a size: a 5 m span, 43 kg, a 4 kW electric motor, a two-person crew and a Humvee-class vehicle.\n\n## Operational career\nDeployed in Afghanistan and Iraq, the Skylark is above all a tool of the Israeli army. During Operation **Protective Edge**, launched on 8 July 2014, every active and reserve brigade received at least two air vehicles and flew them continuously; by 12 August some 18 systems had logged several hundred hours, streaming intelligence and target-acquisition data to soldiers on the ground. Its small size has a downside: on 22 July 2015 Hamas''s al-Qassam Brigades captured one and claimed to reuse it, and during the **Israel–Hamas war** of 2023 Hamas and Palestinian Islamic Jihad reportedly captured at least two.\n\n## Place in history\nThe Skylark has been selected by more than 20 users, from the Czech Republic to Mexico and South Korea, though not always for long: Australia replaced it with the Wasp III and Canada with AeroVironment''s **RQ-11 Raven**. The family grew with the **Skylark 3**, unveiled in February 2016: launched by pneumatic catapult, it carries a 10 kg payload more than 100 km, and its hybrid version stays aloft for up to 18 hours.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    NULL,
    NULL,
    '2008-01-01',
    74,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ELB'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Elbit Skylark'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Elbit Skylark'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.2,
  wingspan          = 2.4,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 5.5,
  service_ceiling   = 4900,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 10,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = 1,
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
  operators_count   = NULL,
  variants          = E'- **Skylark I** : mini-drone lancé à la main, 5,5 kg, deux heures d''endurance\n- **Skylark I-LEX** : nouvelle génération à propulsion électrique, 7,5 kg, 40 km de portée, trois heures\n- **Skylark C** : version embarquée pour patrouilleurs et petits navires, 15 kg, cinq heures\n- **Skylark II** : drone tactique de courte portée dévoilé en 2006, 5 m d''envergure, 43 kg\n- **Skylark 3** : dévoilé en février 2016, lancé par catapulte pneumatique, plus de 100 km de portée\n- **Skylark 3 Hybrid** : propulsion hybride électrique et thermique, jusqu''à 18 heures d''endurance',
  variants_en       = E'- **Skylark I**: hand-launched mini-drone, 5.5 kg, two hours'' endurance\n- **Skylark I-LEX**: new-generation electric-powered version, 7.5 kg, 40 km range, three hours\n- **Skylark C**: shipborne version for patrol boats and small vessels, 15 kg, five hours\n- **Skylark II**: close-range tactical drone unveiled in 2006, 5 m span, 43 kg\n- **Skylark 3**: unveiled in February 2016, pneumatic catapult launch, over 100 km range\n- **Skylark 3 Hybrid**: hybrid electric and combustion propulsion, up to 18 hours'' endurance',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Elbit_Skylark',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Elbit_Skylark',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'CroPatriot',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Elbit Skylark';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Elbit Skylark';
