-- DRDO Lakshya (cible aérienne téléguidée)
--
-- Photo : Lakshya PTA (pilotless target aircraft) at HAL 7686.JPG
--   licence CC BY-SA 3.0 — Rameshng
--   https://commons.wikimedia.org/wiki/File:Lakshya_PTA_(pilotless_target_aircraft)_at_HAL_7686.JPG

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
    'DRDO Lakshya',
    'DRDO Lakshya',
    'DRDO Lakshya (cible aérienne téléguidée)',
    'DRDO Lakshya pilotless target aircraft',
    'La cible volante indienne qui a remplacé les Chukar américains pour l''entraînement au tir',
    'The Indian target drone that replaced the American Chukars for live-fire training',
    '/assets/airplanes/drdo-lakshya.jpg',
    E'## Genèse\nLe besoin d''une cible aérienne téléguidée apparaît en 1976. Un cahier des charges commun aux trois armées est arrêté en janvier 1977, et le gouvernement lance en septembre 1980 le projet de l''**Aeronautical Development Establishment** (ADE, laboratoire de la DRDO), pour 170 millions de roupies et cinq ans de travail. En parallèle, **HAL** reçoit la charge d''un turboréacteur national, le **PTAE-7**.\n\n## Conception\n**Lakshya** (« cible » en hindi) se lance sans piste, depuis une rampe de longueur nulle, grâce à un booster à poudre ; un pilote le guide depuis une station au sol, ou il suit un plan de vol programmé. Il tracte deux cibles secondaires qui servent aux tirs réels et peuvent porter un système de mesure de distance d''impact. La récupération se fait par un parachute à deux étages, à terre comme en mer, et un nez écrasable absorbe le choc.\n\n## Essais et service\nEntre décembre 1985 et juillet 1986, quatre prototypes à moteur Microturbo TRI-60-5 sont lancés : les deux premiers volent 20 et 38 minutes, les deux suivants échouent. Le projet est clos en juin 1994, après 43 essais et dix prototypes perdus. Les premiers exemplaires sont livrés à l''armée de l''Air indienne en 1998-1999, et l''appareil est officiellement mis en service le 9 novembre 2000 à Chandipur ; une première commande de 25 exemplaires suit en novembre 2002. Il remplace les **Northrop BQM-74 Chukar** américains pour l''entraînement.\n\n## Place dans l''histoire\nDes versions plus ambitieuses ont suivi : le **Lakshya-2**, qui vole à 12-15 m au-dessus de la mer pour imiter un missile de croisière (essais de 2010, 2012 et 2017), et une variante de reconnaissance équipée de caméras obliques. L''appareil a aussi servi de souche à la cible remorquée **Abhyas**.',
    E'## Genesis\nThe requirement for a pilotless target aircraft arose in 1976. A common requirement for the three services was drawn up in January 1977, and in September 1980 the government sanctioned the project at the **Aeronautical Development Establishment** (ADE, a DRDO laboratory), for 170 million rupees and five years of work. In parallel, **HAL** was tasked with an indigenous turbojet, the **PTAE-7**.\n\n## Design\n**Lakshya** ("target" in Hindi) is launched without a runway, from a zero-length launcher using a rocket booster; an operator flies it from a ground station, or it follows a pre-programmed flight path. It tows two sub-targets for live firing, which can carry a miss-distance scoring system. Recovery is by a two-stage parachute, over land or sea, and a crushable nose absorbs the impact.\n\n## Testing and service\nBetween December 1985 and July 1986 four prototypes powered by the Microturbo TRI-60-5 were launched: the first two flew for 20 and 38 minutes, the next two failed. The project was closed in June 1994, after 43 trials and ten prototypes lost. The first examples were delivered to the Indian Air Force in 1998-1999, and the aircraft was formally inducted on 9 November 2000 at Chandipur; a first order for 25 followed in November 2002. It replaced the American **Northrop BQM-74 Chukar** for training.\n\n## Place in history\nMore ambitious versions followed: the **Lakshya-2**, which flies 12-15 m above the sea to mimic a cruise missile (tests in 2010, 2012 and 2017), and a reconnaissance variant fitted with oblique cameras. The design also gave rise to the **Abhyas** towed target.',
    (SELECT id FROM countries WHERE code = 'IND'),
    '1976-01-01',
    '1985-12-01',
    '2000-11-09',
    857,
    150,
    (SELECT id FROM manufacturer WHERE code = 'ADE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'DRDO Lakshya'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.385,
  wingspan          = 5.0,
  height            = NULL,
  wing_area         = 2.27,
  empty_weight      = NULL,
  mtow              = 705,
  service_ceiling   = 9000,
  climb_rate        = 25,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'HAL PTAE-7',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 3.73,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = 450000,
  unit_cost_year    = 2007,
  operators_count   = 3,
  variants          = E'- **Lakshya** : cible de base, moteur Microturbo TRI-60-5 sur les prototypes puis HAL PTAE-7.\n- **Lakshya-1** : version de l''armée de l''Air à moteur à régulation numérique (essai du 23 août 2012).\n- **Lakshya-2** : vol très basse altitude, 15 à 25 m au-dessus de la mer.\n- **Version de reconnaissance** : caméras obliques et liaison de données plus rapide.',
  variants_en       = E'- **Lakshya**: baseline target, Microturbo TRI-60-5 engine on the prototypes then the HAL PTAE-7.\n- **Lakshya-1**: Air Force version with a digitally controlled engine (tested 23 August 2012).\n- **Lakshya-2**: very low-altitude flight, 15 to 25 m above the sea.\n- **Reconnaissance version**: oblique cameras and a faster data link.',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/DRDO_Lakshya',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Rameshng',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'DRDO Lakshya';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'DRDO Lakshya';
