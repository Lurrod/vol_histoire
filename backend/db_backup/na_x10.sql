-- North American X-10 (RTV-A-5)
--
-- Photo : The X-10 deployed a parachute to shorten its landing roll.jpg
--   licence Public domain — USAF
--   https://commons.wikimedia.org/wiki/File:The_X-10_deployed_a_parachute_to_shorten_its_landing_roll.jpg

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
    'North American X-10',
    'North American X-10',
    'North American X-10 (RTV-A-5)',
    'North American X-10 (RTV-A-5)',
    'Le banc d''essai sans pilote du missile Navaho, delta à plan canard poussé jusqu''à Mach 2',
    'The unmanned test vehicle of the Navaho missile, a canard delta flown up to Mach 2',
    '/assets/airplanes/north-american-x10.jpg',
    E'## Genèse\nEn 1951, **North American Aviation** développe le missile de croisière à longue portée **SM-64 Navaho**. Avant de risquer le missile lui-même, l''US Air Force finance un banc d''essai réutilisable à échelle réduite, le **RTV-A-5**, que l''on connaît sous le nom de **X-10** : un engin sans pilote chargé de valider l''aérodynamique jusqu''à Mach 2, la centrale inertielle, les commandes de vol et le système de récupération. L''étude préliminaire s''achève en février 1951 et le premier exemplaire est livré à la base d''Edwards en mai 1953.\n\n## Conception\nLe X-10 associe une aile delta à un plan canard entièrement mobile, une formule très efficace aux vitesses transsoniques et supersoniques mais instable : un calculateur de bord doit le piloter en permanence, à la manière des chasseurs modernes. Les ordres arrivent par radioguidage, mais passent par cet ordinateur qui les exécute ; les derniers exemplaires embarquent une centrale à inertie **N-6** qui conduit seule la phase de croisière. Deux turboréacteurs **Westinghouse J40** à postcombustion le propulsent, et un train d''atterrissage classique lui permet de décoller et de se poser comme un avion.\n\n## Essais\nLe premier vol a lieu le 14 octobre 1953. De 1953 à 1955, cinq X-10 effectuent quinze vols à Edwards, jusqu''à Mach 1,84 et 12 000 m environ, des performances que seul le **YF-104** surpassait parmi les avions à turboréacteur. Le programme passe en 1955 à Cap Canaveral, où une nouvelle série d''appareils valide la centrale N-6 en supersonique, atteint Mach 2,05 et 15 000 m, et franchit jusqu''à 1 009 km. En 1958, trois X-10 sont désignés comme cibles rapides pour le missile sol-air **BOMARC**, avec l''idée de les récupérer intacts, mais aucun ne termine son vol : deux se détruisent à l''atterrissage et le troisième doit être jeté dans l''Atlantique après une panne mécanique.\n\n## Place dans l''histoire\nLes pertes ont été lourdes : une seule cellule a survécu, le numéro 51-9307, premier X-10 à avoir volé, exposée depuis 1957 au National Museum of the United States Air Force, à Dayton. Les sources divergent sur le nombre exact d''exemplaires construits (treize selon la fiche technique). Le X-10 reste un jalon discret : il a fait voler, dès le début des années 1950, un engin instable piloté par calculateur et guidé par inertie, les deux briques que le Navaho devait réunir.',
    E'## Genesis\nIn 1951 **North American Aviation** was developing the long-range **SM-64 Navaho** cruise missile. Before risking the missile itself, the US Air Force funded a reusable subscale test vehicle, the **RTV-A-5**, known as the **X-10**: an unmanned aircraft meant to prove the aerodynamics up to Mach 2, the inertial guidance unit, the flight controls and the recovery system. Preliminary design was completed in February 1951 and the first vehicle was delivered to Edwards Air Force Base in May 1953.\n\n## Design\nThe X-10 combined a delta wing with an all-moving canard, a layout that is very efficient at transonic and supersonic speeds but unstable: an on-board computer had to fly it at all times, much like modern fighters. Commands arrived by radio guidance but passed through that computer, which carried them out; the later vehicles carried an **N-6** inertial navigation system that controlled the cruise phase on its own. Two afterburning **Westinghouse J40** turbojets powered it, and a conventional undercarriage let it take off and land like an aeroplane.\n\n## Testing\nThe first flight took place on 14 October 1953. From 1953 to 1955 five X-10s made fifteen flights at Edwards, reaching Mach 1.84 and about 12,000 m, performance that only the **YF-104** exceeded among turbojet aircraft. In 1955 the programme moved to Cape Canaveral, where a new batch of vehicles proved the N-6 system at supersonic speed, reached Mach 2.05 and 15,000 m, and covered up to 1,009 km. In 1958 three X-10s were assigned as high-speed targets for the **BOMARC** surface-to-air missile, the plan being to recover them intact, but none completed its flight: two were lost on landing and the third had to be flown into the Atlantic after a mechanical failure.\n\n## Place in history\nLosses were heavy: only one airframe survived, number 51-9307, the first X-10 to fly, on display since 1957 at the National Museum of the United States Air Force in Dayton. Sources differ on the exact number built (thirteen according to the data sheet). The X-10 remains a quiet milestone: as early as the 1950s it flew an unstable, computer-controlled, inertially guided vehicle, the two building blocks the Navaho was meant to combine.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1951-01-01',
    '1953-10-14',
    NULL,
    2100,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'NAA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'North American X-10'), (SELECT id FROM tech WHERE name = 'Aile delta-canard')),
((SELECT id FROM airplanes WHERE name = 'North American X-10'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'North American X-10'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'North American X-10'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 23.5,
  wingspan          = 8.59,
  height            = 4.39,
  wing_area         = 39.5,
  empty_weight      = 11703,
  mtow              = 19187,
  service_ceiling   = 13700,
  climb_rate        = 26.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Westinghouse XJ40-WE-1',
  engine_count      = 2,
  engine_type       = 'Turboréacteur avec postcombustion',
  engine_type_en    = 'Afterburning turbojet',
  thrust_dry        = NULL,
  thrust_wet        = 48.5,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 13,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **X-10 (RTV-A-5)** : démonstrateur sans pilote à aile delta et plan canard, deux turboréacteurs J40\n- **Série d''Edwards** : cinq appareils, quinze vols de 1953 à 1955, jusqu''à Mach 1,84\n- **Série de Cap Canaveral** : essais de la centrale à inertie N-6, jusqu''à Mach 2,05\n- **Cibles pour BOMARC** : trois appareils désignés en 1958, aucun n''a terminé son vol\n- **Exemplaire 51-9307** : seul survivant, exposé à Dayton (Ohio)',
  variants_en       = E'- **X-10 (RTV-A-5)**: unmanned delta-wing, canard demonstrator with two J40 turbojets\n- **Edwards series**: five vehicles, fifteen flights from 1953 to 1955, up to Mach 1.84\n- **Cape Canaveral series**: tests of the N-6 inertial navigation system, up to Mach 2.05\n- **BOMARC targets**: three vehicles assigned in 1958, none completed its flight\n- **Vehicle 51-9307**: the only survivor, displayed at Dayton, Ohio',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/North_American_X-10',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/North_American_X-10',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'North American X-10';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'North American X-10';
