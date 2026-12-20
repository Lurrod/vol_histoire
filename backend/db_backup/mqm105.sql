-- Lockheed MQM-105 Aquila
--
-- Photo : Lockheed XMQM-105 Aquila (8-22-2022).jpg
--   licence CC BY-SA 4.0 — ZLEA
--   https://commons.wikimedia.org/wiki/File:Lockheed_XMQM-105_Aquila_(8-22-2022).jpg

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
    'Lockheed MQM-105 Aquila',
    'Lockheed MQM-105 Aquila',
    'Lockheed MQM-105 Aquila',
    'Lockheed MQM-105 Aquila',
    'Le petit drone sans queue que l''armée de terre américaine voulait pour guider ses obus à laser',
    'The small tailless drone the US Army wanted to guide its laser-guided shells',
    '/assets/airplanes/lockheed-mqm105-aquila.jpg',
    E'## Genèse\nL''histoire du drone de champ de bataille de l''armée de terre commence en 1972 avec le programme RPAODS de la **DARPA**, qui explore trois pistes : **PRAIRIE**, de Philco Ford, avec caméra de télévision et désignateur laser ; **Calare**, de Melpar ; et **Aequare**, de JHU/APL. La DARPA n''a pas vocation à construire des systèmes opérationnels et passe le relais à l''Army Aviation Systems Command. En 1975, **Lockheed** remporte l''appel d''offres comme moins-disant. Son démonstrateur, qui vole jusqu''en 1979, est un appareil sans queue aux bouts d''aile inclinés vers le bas, lancé par un lanceur pneumatique et récupéré dans un filet : 149 vols entre décembre 1975 et novembre 1977. Lockheed obtient fin 1979 le contrat de développement complet : 22 appareils, quatre stations de contrôle au sol, trois lanceurs et trois systèmes de récupération.\n\n## Conception\nL''**Aquila** (« aigle ») est un appareil sans queue à faible signature radar, mû par un moteur à pistons qui entraîne une hélice propulsive de 660 mm. Sa tourelle ventrale regroupe caméra de télévision et désignateur laser, destiné aux obus **Copperhead** et aux missiles **Hellfire**. Il est lancé par une catapulte hydraulique montée sur un camion de 5 t et récupéré dans un filet vertical monté, lui aussi, sur camion .\n\n## Essais\nFaute d''une liaison de données sécurisée, un premier système, le Block I, vole 17 fois entre juillet et novembre 1982, puis passe dans une unité de l''armée de terre de juillet 1983 à juillet 1984. Le MQM-105 complet commence ses essais en vol en décembre 1983 à Fort Huachuca. En septembre 1985, les essais gouvernementaux sont suspendus : 21 des 149 spécifications ne sont pas atteintes. Lockheed corrige à ses frais, et le système passe les essais en mai 1986, sans résoudre ses problèmes de fiabilité. Malgré la demande de production de l''armée de terre, un comité du ministère de la Défense annule le programme en 1987.\n\n## Place dans l''histoire\nLes plans prévoyaient 780 appareils. Le programme a pâti de coupes budgétaires du Congrès, du déménagement du développement de Californie au Texas en 1984 et du transfert de la direction du programme en 1985, qui ont désorganisé ses équipes. Le drone, cellule peu coûteuse portant des capteurs chers, souffrait du reproche : « ce n''est qu''un avion de modèle réduit, pourquoi coûte-t-il si cher ? » Le soutien américain aux drones n''a bondi qu''après leur démonstration par Israël dans la vallée de la Bekaa en 1982. Des appareils résiduels servent encore lors de manœuvres américano-sud-coréennes en 1988.',
    E'## Genesis\nThe Army''s battlefield drone story begins in 1972 with **DARPA**''s RPAODS programme, which explored three avenues: **PRAIRIE**, from Philco Ford, with a television camera and laser designator; **Calare**, from Melpar; and **Aequare**, from JHU/APL. DARPA has no charter to build operational systems and passed the concept to the Army Aviation Systems Command. In 1975 **Lockheed** won the bidding as the lowest bidder. Its demonstrator, which flew until 1979, was a tailless aircraft with downturned wingtips, launched by a pneumatic launcher and recovered in a net: 149 flights between December 1975 and November 1977. Lockheed won the full development contract in late 1979: 22 air vehicles, four ground control stations, three launchers and three recovery systems.\n\n## Design\nThe **Aquila** ("eagle") is a tailless aircraft with a low radar signature, powered by a piston engine driving a 660 mm pusher propeller. Its belly turret combines a television camera and a laser designator, intended for **Copperhead** shells and **Hellfire** missiles. It is launched by a hydraulic catapult mounted on a 5-ton truck and recovered in a vertical net, also truck-mounted.\n\n## Testing\nFor lack of a secure data link, a first system, Block I, flew 17 times between July and November 1982, then served with an Army unit from July 1983 to July 1984. The complete MQM-105 began flight testing in December 1983 at Fort Huachuca. In September 1985 government testing was suspended: 21 of the 149 specifications had not been met. Lockheed made corrections at its own expense, and the system passed the tests in May 1986, though its reliability problems were not resolved. Despite the Army''s request for production, a Defense Department review board cancelled the programme in 1987.\n\n## Place in history\nThe plans called for 780 air vehicles. The programme suffered from congressional budget cuts, from the move of development from California to Texas in 1984 and from the transfer of programme management in 1985, which broke up its teams. The drone, a cheap airframe carrying expensive sensors, laboured under the reproach: "it''s just a model aeroplane, why does it cost so much?" American support for drones jumped only after Israel demonstrated them in the Bekaa Valley in 1982. Residual assets were still used in US Army and South Korean war games in 1988.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1979-01-01',
    '1982-07-01',
    NULL,
    210,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed MQM-105 Aquila'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Lockheed MQM-105 Aquila'), (SELECT id FROM tech WHERE name = 'Conception furtive'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed MQM-105 Aquila'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique')),
((SELECT id FROM airplanes WHERE name = 'Lockheed MQM-105 Aquila'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.08,
  wingspan          = 3.89,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 150,
  service_ceiling   = 4500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Virgo M15 (moteur à pistons à deux temps, 24 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Block I** : premier système, liaison de données non sécurisée, 17 vols en 1982\n- **MQM-105 Aquila** : version complète, essais en vol dès décembre 1983, programme annulé en 1987\n- **Aquila Lite** : proposition de loger les systèmes au sol sur des HMMWV plutôt que sur des camions de 5 t\n- **Altair** : variante envisagée pour l''exportation, faute de financement jamais lancée',
  variants_en       = E'- **Block I**: first system, unsecured data link, 17 flights in 1982\n- **MQM-105 Aquila**: full version, flight testing from December 1983, programme cancelled in 1987\n- **Aquila Lite**: proposal to carry the ground systems on HMMWVs instead of 5-ton trucks\n- **Altair**: variant considered for export, never launched for lack of funding',

  -- Strate 4 : qualitatif
  nickname          = 'Aquila',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_MQM-105_Aquila',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'ZLEA',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Lockheed MQM-105 Aquila';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Lockheed MQM-105 Aquila';
