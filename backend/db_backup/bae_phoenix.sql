-- BAE Systems Phoenix
--
-- Photo : Phoenix UAV.jpg
--   licence CC BY-SA 3.0 — Orp20
--   https://commons.wikimedia.org/wiki/File:Phoenix_UAV.jpg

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
    'BAE Systems Phoenix',
    'BAE Systems Phoenix',
    'BAE Systems Phoenix',
    'BAE Systems Phoenix',
    'Drone bipoutre de l''artillerie britannique, lancé depuis un camion et récupéré sous parachute',
    'Twin-boom drone of the British artillery, launched from a truck and recovered by parachute',
    '/assets/airplanes/bae-phoenix.jpg',
    E'## Genèse\nLe nom de **Phoenix** vient du projet du même nom, une étude de la fin des années 1970 sur la surveillance et l''acquisition d''objectifs, lancée après l''abandon du programme Westland MRUASTAS destiné à remplacer le **Midge**. Le drone, d''abord produit par **GEC-Marconi**, devient la troisième génération de drones de l''armée britannique, au sein de la Royal Artillery, après le SD/1 et le **Canadair Midge**. Son premier vol a lieu en 1986, pour une entrée en service espérée en 1989.\n\n## Conception\nLe Phoenix est un bipoutre en Kevlar et autres matières plastiques, mû par un moteur à pistons de 20 kW avec hélice tractive. Cette hélice à l''avant gênerait une tourelle de capteurs : la charge utile, centrée sur un imageur infrarouge, est donc suspendue bien en dessous du fuselage. Le drone part de « longueur zéro », projeté depuis un rail monté sur un camion, et revient sous parachute en se posant sur le dos, une bosse écrasable absorbant le choc. Les images sont transmises à une station au sol, qui pilote aussi l''appareil et les relaie aux artilleurs ; un premier drone peut être lancé dans l''heure suivant l''arrivée sur site, un second huit minutes plus tard.\n\n## Carrière opérationnelle\nAprès de nombreux retards, le Phoenix entre en service en 1999. Il est employé de façon limitée par le contingent britannique de la **KFOR** au Kosovo, puis en 2003 en **Irak**, lors de l''opération *Telic*, où le 32nd Regiment Royal Artillery l''utilise pour régler les tirs d''artillerie. Les pertes y sont élevées : l''armée britannique indique que certaines étaient volontaires, le drone étant maintenu sur zone au-delà du moment où l''on pouvait le récupérer plutôt que de laisser échapper des cibles.\n\n## Place dans l''histoire\nLa dernière sortie opérationnelle date de mai 2006, et le retrait officiel du 20 mars 2008. Le programme **Watchkeeper**, lancé en 2002 et remporté fin 2004 par un groupe mené par Thales autour des Hermes 180 et 450 d''Elbit, prend la suite ; un système provisoire, le Hermes 450, est déployé dès 2007. Un Phoenix est conservé à l''ancien musée de la technologie du REME à Arborfield.',
    E'## Genesis\nThe **Phoenix** takes its name from Project Phoenix, a late-1970s study into surveillance and target acquisition, set up after the cancellation of the Westland MRUASTAS programme meant to replace the **Midge**. The drone, first produced by **GEC-Marconi**, became the third generation of British Army drone in Royal Artillery service, after the SD/1 and the **Canadair Midge**. It first flew in 1986, with service entry expected in 1989.\n\n## Design\nThe Phoenix is a twin-boom aircraft made of Kevlar and other plastics, powered by a 20 kW piston engine driving a tractor propeller. That propeller at the front would obstruct a sensor turret, so the payload, built around an infrared imager, is slung well beneath the fuselage. The drone is launched from "zero length", projected from a rail on a truck, and returns by parachute, landing on its back with a crushable hump taking the impact. Imagery goes to a ground station that also flies the aircraft and relays it to the gunners; a first drone can be launched within an hour of reaching the site, a second eight minutes later.\n\n## Operational career\nAfter numerous delays the Phoenix entered service in 1999. It saw limited use with the British contingent of **KFOR** in Kosovo, then in 2003 in **Iraq** during Operation *Telic*, where the 32nd Regiment Royal Artillery used it to adjust artillery fire. Losses were high there: the British Army says some were deliberate, the drone being kept on station beyond the point where it could be recovered rather than let targets escape.\n\n## Place in history\nThe last operational sortie dates from May 2006, and the formal retirement from 20 March 2008. The **Watchkeeper** programme, launched in 2002 and won in late 2004 by a Thales-led group around Elbit''s Hermes 180 and 450, took over; an interim system, the Hermes 450, was deployed from 2007. One Phoenix is preserved at the former REME Museum of Technology at Arborfield.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    NULL,
    '1986-01-01',
    '1999-01-01',
    166,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BAE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'), (SELECT id FROM wars WHERE name = 'Guerre d''Irak'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 5.6,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 175,
  service_ceiling   = 2800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Weslake WAE 342 (25 ch)',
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
  variants          = E'- **Phoenix** : drone d''observation à double poutre, d''abord GEC-Marconi puis BAE Systems\n- **Station de contrôle au sol** : commande jusqu''à deux drones et reçoit leurs images',
  variants_en       = E'- **Phoenix**: twin-boom observation drone, first GEC-Marconi then BAE Systems\n- **Ground control station**: controls up to two drones and receives their imagery',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/BAE_Systems_Phoenix',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Orp20',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'BAE Systems Phoenix';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'BAE Systems Phoenix';
