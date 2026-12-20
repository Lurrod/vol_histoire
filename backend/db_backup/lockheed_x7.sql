-- Lockheed X-7 « Flying Stove Pipe »
--
-- Photo : Lockheed X-7.jpg
--   licence CC BY-SA 4.0 — Richard Stephen Haynes
--   https://commons.wikimedia.org/wiki/File:Lockheed_X-7.jpg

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
    'Lockheed X-7',
    'Lockheed X-7',
    'Lockheed X-7 « Flying Stove Pipe »',
    'Lockheed X-7 "Flying Stove Pipe"',
    'Un fuseau d''acier largué d''un B-29 pour éprouver les statoréacteurs jusqu''à Mach 4',
    'A steel dart dropped from a B-29 to prove ramjets up to Mach 4',
    '/assets/airplanes/lockheed-x7.jpg',
    E'## Genèse\nEn décembre 1946, l''**US Air Force** réclame un banc d''essai sans pilote, propulsé par un statoréacteur, capable d''atteindre au moins Mach 3 et d''éprouver au passage des techniques de guidage de missiles. Le projet est suivi sous le code **MX-883** ; chez **Lockheed** il devient le modèle **L-171**, que l''armée de l''air désigne d''abord PTV-A-1 avant de le rebaptiser **X-7** en 1951. Le premier lancement, en avril 1951, est un échec ; le statoréacteur est repris et les essais suivants réussissent.\n\n## Conception\nLe X-7 est un long fuseau d''environ 10 m pour 3,70 m d''envergure. Ses ailes sont en acier inoxydable et son fuselage en alliage de nickel : l''aluminium ne résisterait pas à l''échauffement de l''air à ces vitesses, et le titane n''est pas encore d''usage courant. Largué en vol par un **B-29** ou un **B-50**, il est d''abord poussé par un booster à poudre (467 kN pendant 4 secondes) puis le statoréacteur prend le relais. En fin de vol, un parachute à plusieurs étages le ralentit et la longue tige du nez se plante dans le sol, ce qui le garde droit et préserve la cellule : l''engin est remis en état pour le vol suivant.\n\n## Essais\nEntre avril 1951 et juillet 1960, le X-7 effectue **130 vols**. Il sert à éprouver des statoréacteurs, mais aussi des équipements de transmission soumis à de fortes accélérations, l''aérodynamique, des propergols de booster, la thermodynamique et des parachutes. Prévu pour environ 1 600 km/h une fois le booster éteint, il est redessiné pour approcher Mach 4,3. En 1954, la version **X-7A-3** reçoit une aile remaniée et deux petits boosters, un sous chaque aile ; le largage se fait alors par un simple dispositif sous le fuselage, à la place du système encombrant sous l''aile.\n\n## Place dans l''histoire\nLe X-7A-3 est à l''origine de la cible supersonique **Q-5 Kingfisher** (AQM-60), employée pour mettre à l''épreuve la défense américaine contre une attaque de missiles. Opposée aux missiles sol-air **Nike Ajax**, **Nike Hercules** et **Bomarc**, elle fait mieux qu''eux : très peu de coups au but sont enregistrés. Les statoréacteurs conçus pour fonctionner peu de temps ont ensuite été refaits avec de meilleurs matériaux pour le drone hypersonique **Lockheed D-21**.',
    E'## Genesis\nIn December 1946 the **US Air Force** called for an unmanned, ramjet-powered test bed able to reach at least Mach 3 and to try out missile guidance techniques along the way. The project was tracked under the code **MX-883**; at **Lockheed** it became the **L-171**, which the air force first designated PTV-A-1 before renaming it **X-7** in 1951. The first launch, in April 1951, was a failure; the ramjet was reworked and the following tests succeeded.\n\n## Design\nThe X-7 was a long dart about 10 m long with a 3.7 m wingspan. Its wings were stainless steel and its fuselage a nickel alloy: aluminium could not withstand the heating of the air at these speeds, and titanium was not yet in common use. Dropped in flight from a **B-29** or **B-50**, it was first pushed by a solid-fuel booster (467 kN for 4 seconds) before the ramjet took over. At the end of the flight a multi-stage parachute slowed it and the long rod on the nose stuck into the ground, keeping it upright and protecting the airframe: the vehicle was refurbished for the next flight.\n\n## Testing\nBetween April 1951 and July 1960 the X-7 made **130 flights**. It tried out ramjets, but also communication equipment under high acceleration, aerodynamics, booster propellants, thermodynamics and parachutes. Planned for about 1,600 km/h once the booster burned out, it was redesigned to approach Mach 4.3. In 1954 the **X-7A-3** version received a modified wing and two small boosters, one under each wing; it was then dropped by a simple fuselage-mounted system, in place of the bulky under-wing one.\n\n## Place in history\nThe X-7A-3 was the basis of the **Q-5 Kingfisher** (AQM-60) supersonic target, used to test American defences against a missile attack. Pitted against the **Nike Ajax**, **Nike Hercules** and **Bomarc** surface-to-air missiles, it outperformed them: very few hits were scored. The ramjets built to run for a short time were later redesigned with better materials for the hypersonic **Lockheed D-21** drone.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1946-12-01',
    '1951-04-26',
    NULL,
    4710,
    210,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed X-7'), (SELECT id FROM tech WHERE name = 'Statoréacteur')),
((SELECT id FROM airplanes WHERE name = 'Lockheed X-7'), (SELECT id FROM tech WHERE name = 'Conception en acier inoxydable')),
((SELECT id FROM airplanes WHERE name = 'Lockheed X-7'), (SELECT id FROM tech WHERE name = 'Moteur-fusée'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed X-7'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.98,
  wingspan          = 3.7,
  height            = 2.1,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 3600,
  service_ceiling   = 32000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Statoréacteur Lockheed, booster Alleghany Ballistics Laboratory X202-C3 (467 kN)',
  engine_count      = 1,
  engine_type       = 'Statoréacteur',
  engine_type_en    = 'Ramjet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **X-7A-1** : version de base, 9,98 m, Mach 4,31 maximum\n- **X-7A-3** : version remaniée de 1954, aile modifiée, deux boosters sous les ailes, largage sous le fuselage\n- **Q-5 Kingfisher (AQM-60)** : cible supersonique dérivée du X-7A-3',
  variants_en       = E'- **X-7A-1**: base version, 9.98 m, Mach 4.31 maximum\n- **X-7A-3**: 1954 reworked version, modified wing, two wing boosters, fuselage-mounted release\n- **Q-5 Kingfisher (AQM-60)**: supersonic target derived from the X-7A-3',

  -- Strate 4 : qualitatif
  nickname          = 'Flying Stove Pipe',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_X-7',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_X-7',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Richard Stephen Haynes',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Lockheed X-7';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed X-7';
