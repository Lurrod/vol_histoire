-- AeroVironment Helios Prototype
--
-- Photo : Helios in flight2.jpg
--   licence Public domain — Carla Thomas for NASA
--   https://commons.wikimedia.org/wiki/File:Helios_in_flight2.jpg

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
    'AeroVironment Helios',
    'AeroVironment Helios',
    'AeroVironment Helios Prototype',
    'AeroVironment Helios Prototype',
    'Aile solaire sans pilote de 75 m d''envergure, montée à près de 30 000 m en 2001',
    'Unmanned 75 m solar wing that climbed to almost 30,000 m in 2001',
    '/assets/airplanes/nasa-helios.jpg',
    E'## Genèse\nLe **Helios Prototype** est le quatrième et dernier d''une série évolutive d''ailes volantes sans pilote, à énergie solaire et à pile à combustible, conçues par **AeroVironment** dans le cadre du programme **ERAST** de la NASA. Après le **Pathfinder** et le **Centurion**, il doit mettre au point les technologies d''avions capables de rester longtemps à très haute altitude, comme des satellites atmosphériques, pour la recherche atmosphérique ou les communications. La NASA lui fixe deux objectifs : voler durablement vers 30 000 m et tenir au moins 24 heures, dont 14 au-dessus de 15 000 m. Le Centurion devient Helios par l''ajout d''un sixième tronçon d''aile de 12 m et d''une cinquième nacelle ; il vole le 8 septembre 1999.\n\n## Conception\nL''Helios est une aile volante ultralégère de 75,3 m d''envergure, plus que le C-5 Galaxy ou le Boeing 747, pour une corde de 2,4 m seulement. Faite de fibre de carbone, de Kevlar et de polystyrène sous un film plastique transparent, elle porte sous l''aile cinq nacelles qui abritent le train, les batteries, les calculateurs et l''instrumentation. Sans gouverne de direction, il vire en jouant sur la puissance de ses moteurs électriques de 1,5 kW, tandis que 72 gouvernes de profondeur occupent tout le bord de fuite. Le HP01, à batteries et cellules solaires, vise l''altitude ; le HP03, doté d''une pile à combustible hydrogène-air pour la nuit et de dix moteurs au lieu de quatorze, vise l''endurance.\n\n## Essais\nAprès des vols sur batteries fin 1999 au centre Dryden de la NASA, le HP01 reçoit en 2000-2001 une nouvelle avionique et plus de 62 000 cellules solaires **SunPower** sur l''extrados. Le 13 août 2001, piloté à distance par **Greg Kendall**, il atteint 29 524 m, record du monde d''altitude en vol horizontal soutenu pour un avion à voilure fixe. Le 26 juin 2003, lors d''un vol de vérification au large de Kauai, à Hawaï, avant un essai d''endurance, l''aile rencontre des turbulences vers 850 m, se cambre en un fort dièdre, entre en oscillations de tangage divergentes, puis se disloque et tombe dans le Pacifique.\n\n## Place dans l''histoire\nL''enquête met en cause l''absence de méthodes d''analyse adaptées, qui a fait sous-estimer le risque des changements de configuration, et le passage d''une charge répartie sur toute l''aile à des masses concentrées, qui a réduit ses marges de sécurité. Dernier de la lignée ERAST, Helios a montré qu''une aile solaire sans pilote pouvait monter à près de 30 000 m. D''autres projets ont repris l''idée du pseudo-satellite solaire, du **Zephyr** de QinetiQ et Airbus, en vol dès 2008, au PHASA-35.',
    E'## Genesis\nThe **Helios Prototype** was the fourth and last of an evolutionary series of unmanned solar and fuel-cell powered flying wings developed by **AeroVironment** under NASA''s **ERAST** programme. After the **Pathfinder** and the **Centurion**, it was to develop the technologies for aircraft able to stay at very high altitude for long periods, like atmospheric satellites, to study the atmosphere or serve as communications relays. NASA set it two goals: sustained flight near 30,000 m and an endurance of at least 24 hours, 14 of them above 15,000 m. The Centurion became the Helios with the addition of a sixth 12 m wing section and a fifth pod; it flew on 8 September 1999.\n\n## Design\nThe Helios is an ultra-light flying wing with a 75.3 m span, more than the C-5 Galaxy or the Boeing 747, for a chord of only 2.4 m. Made of carbon fibre, Kevlar and Styrofoam under a transparent plastic film, it had five pods under the wing carrying the landing gear, batteries, computers and instrumentation. With no rudder, it turned by varying the power of its 1.5 kW electric motors, while 72 elevators ran along the whole trailing edge. The HP01, with batteries and solar cells, aimed at altitude; the HP03, with a hydrogen-air fuel cell for the night and ten motors instead of fourteen, aimed at endurance.\n\n## Testing\nAfter battery-powered flights at NASA''s Dryden centre in late 1999, the HP01 received new avionics in 2000-2001 and more than 62,000 **SunPower** solar cells on its upper surface. On 13 August 2001, flown remotely by **Greg Kendall**, it reached 29,524 m, a world record for sustained horizontal flight by a winged aircraft. On 26 June 2003, during a checkout flight off Kauai, Hawaii, ahead of an endurance test, the wing met turbulence at about 850 m, bent into a high dihedral, entered diverging pitch oscillations, then broke up and fell into the Pacific.\n\n## Place in history\nThe investigation blamed two factors: a lack of adequate analysis methods, which led to an underestimate of the risk of configuration changes, and the shift from a load spread along the whole wing to concentrated masses, which reduced its safety margins. Last of the ERAST line, the Helios showed that an unmanned solar wing could climb to almost 30,000 m. Other projects have taken up the solar pseudo-satellite idea, from the QinetiQ and Airbus **Zephyr**, flying from 2008, to BAE Systems'' PHASA-35.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1999-09-08',
    NULL,
    44,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AV'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'AeroVironment Helios'), (SELECT id FROM tech WHERE name = 'Aile volante')),
((SELECT id FROM airplanes WHERE name = 'AeroVironment Helios'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'AeroVironment Helios'), (SELECT id FROM tech WHERE name = 'Conception aérodynamique pour haute altitude'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'AeroVironment Helios'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.6,
  wingspan          = 75.3,
  height            = NULL,
  wing_area         = 183.6,
  empty_weight      = 600,
  mtow              = 929,
  service_ceiling   = 29524,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteurs électriques de 1,5 kW (2 ch)',
  engine_count      = 10,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Centurion** : aile de 61,8 m à quatorze moteurs, transformée en Helios par l''ajout d''un sixième tronçon d''aile\n- **Helios HP01** : configuration d''altitude, batteries et cellules solaires, quatorze moteurs ; record de 29 524 m le 13 août 2001\n- **Helios HP03** : configuration d''endurance, pile à combustible hydrogène-air, dix moteurs, longueur portée à 5 m ; détruit le 26 juin 2003',
  variants_en       = E'- **Centurion**: 61.8 m wing with fourteen motors, turned into the Helios by adding a sixth wing section\n- **Helios HP01**: altitude configuration, batteries and solar cells, fourteen motors; 29,524 m record on 13 August 2001\n- **Helios HP03**: endurance configuration, hydrogen-air fuel cell, ten motors, length increased to 5 m; destroyed on 26 June 2003',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Helios_(avion)',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/AeroVironment_Helios_Prototype',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Carla Thomas, NASA',
  image_licence     = 'Public domain'
WHERE name = 'AeroVironment Helios';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'AeroVironment Helios';
