-- Nord 3400 Norbarbe
--
-- Photo : Nord 3400 Gendarmerie.jpg
--   licence CC BY-SA 3.0 — PA
--   https://commons.wikimedia.org/wiki/File:Nord_3400_Gendarmerie.jpg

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
    'Nord 3400',
    'Nord 3400',
    'Nord 3400 Norbarbe',
    'Nord 3400 Norbarbe',
    'L''avion d''observation de l''ALAT, qui décollait en moins de 100 m pour remplacer les L-19 américains',
    'The French Army observation aircraft that took off in under 100 m to replace American L-19s',
    '/assets/airplanes/nord-3400.jpg',
    E'## Genèse\nEn 1956, le gouvernement français lance un programme d''avion léger d''observation et d''évacuation sanitaire pour l''**Aviation légère de l''armée de terre** (ALAT), qui doit remplacer ses **Piper L-18** et **Cessna L-19** américains. Le projet présenté par la **SNCAN** est le seul retenu par la commission d''examen, qui fait connaître son choix le 11 janvier 1957. Le cahier des charges demande un biplace pour un pilote et un observateur, l''évacuation des blessés venant en second.\n\n## Conception\nLe Nord 3400 est un monoplan à aile haute contreventée par un mât, à train classique fixe, dont la cabine fermée accueille pilote et observateur en tandem ; le siège de l''observateur peut pivoter sur 360°. Sa structure en tubes métalliques est en partie entoilée. L''aile rectangulaire, sans flèche et au dièdre de 2°, porte sur toute son envergure d''importants dispositifs hypersustentateurs, volets de courbure au centre et volets d''intrados sur les ailerons, et chaque demi-aile peut pivoter pour se replier. Deux réservoirs souples auto-obturants de 110 litres sont logés à l''emplanture. Moins de 100 m lui suffisent pour décoller comme pour atterrir, et sa vitesse de décrochage n''est que de 70 km/h.\n\n## Carrière opérationnelle\nLe prototype vole le 20 janvier 1958, piloté par **André Turcat**, avec un moteur **Potez 4D-30** de 240 ch. Un second prototype, à l''aile agrandie et au Potez 4D-34 de 260 ch, sert de modèle à la série : l''armée de terre commande 150 appareils, qu''elle réceptionne entre le 9 juillet 1959 et mars 1961. En 1965, l''hélice bipale Ratier d''origine cède la place à une tripale **Hartzell** à pas variable. L''ALAT cède six avions à la **Gendarmerie nationale**, qui les emploie comme avions d''observation de 1972 à 1974.\n\n## Place dans l''histoire\nConstruit à 152 exemplaires, prototypes compris, le Nord 3400 est la réponse française au besoin d''un avion d''observation capable d''opérer depuis des terrains sommaires, à l''heure où l''ALAT voulait remplacer ses avions de liaison américains. Rustique, avec sa structure entoilée et son train fixe, il privilégie la vue de l''observateur et les décollages courts sur la vitesse, limitée à 235 km/h.',
    E'## Genesis\nIn 1956 the French government launched a programme for a light observation and casualty-evacuation aircraft for the **French Army Light Aviation** (ALAT), to replace its American **Piper L-18s** and **Cessna L-19s**. The design submitted by **SNCAN** was the only one selected by the review board, which announced its choice on 11 January 1957. The requirement called for a two-seater for a pilot and an observer, with casualty evacuation as a secondary role.\n\n## Design\nThe Nord 3400 was a strut-braced high-wing monoplane with fixed tailwheel landing gear and an enclosed cabin seating pilot and observer in tandem; the observer''s seat could swivel through 360°. Its metal-tube structure was partly fabric-covered. The rectangular, unswept wing, with 2° of dihedral, carried large high-lift devices along its whole span, camber flaps in the centre section and lower-surface flaps on the ailerons, and each wing half could pivot to fold. Two 110-litre self-sealing flexible tanks were housed at the wing roots. It needed less than 100 m to take off or land, and its stalling speed was only 70 km/h.\n\n## Operational career\nThe prototype first flew on 20 January 1958, flown by **André Turcat**, with a 240 hp **Potez 4D-30** engine. A second prototype, with a larger wing and a 260 hp Potez 4D-34, set the pattern for production: the Army ordered 150 aircraft, accepted between 9 July 1959 and March 1961. In 1965 the original two-bladed Ratier propeller gave way to a three-bladed variable-pitch **Hartzell**. The ALAT transferred six aircraft to the **Gendarmerie nationale**, which used them as observation aircraft from 1972 to 1974.\n\n## Place in history\nBuilt in 152 examples including prototypes, the Nord 3400 was France''s answer to the need for an observation aircraft able to operate from rough strips, at a time when the ALAT wanted to replace its American liaison aircraft. Rugged, with its fabric-covered structure and fixed undercarriage, it put the observer''s view and short take-offs ahead of speed, which was limited to 235 km/h.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1956-01-01',
    '1958-01-20',
    '1959-07-09',
    235,
    1000,
    (SELECT id FROM manufacturer WHERE code = 'NRD'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Nord 3400'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.42,
  wingspan          = 13.11,
  height            = 3.1,
  wing_area         = 20.82,
  empty_weight      = 920,
  mtow              = 1350,
  service_ceiling   = NULL,
  climb_rate        = 7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Potez 4D-34 (260 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1959,
  production_end    = 1961,
  units_built       = 152,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Nord 3400-01** : premier prototype, Potez 4D-30 de 240 ch, aile de 12,7 m et 19,5 m², premier vol le 20 janvier 1958\n- **Nord 3400** : second prototype et 150 avions de série de l''ALAT, Potez 4D-34 de 260 ch et aile agrandie\n- **Hélice Hartzell (1965)** : tripale à pas variable remplaçant la bipale Ratier d''origine\n- **Gendarmerie nationale** : six avions cédés par l''ALAT, employés en observation de 1972 à 1974',
  variants_en       = E'- **Nord 3400-01**: first prototype, 240 hp Potez 4D-30, 12.7 m / 19.5 m² wing, first flown on 20 January 1958\n- **Nord 3400**: second prototype and 150 ALAT production aircraft, 260 hp Potez 4D-34 and larger wing\n- **Hartzell propeller (1965)**: three-bladed variable-pitch unit replacing the original two-bladed Ratier\n- **Gendarmerie nationale**: six aircraft transferred by the ALAT, used for observation from 1972 to 1974',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Nord_3400_Norbarbe',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Nord_3400',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'PA',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Nord 3400';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Nord 3400';
