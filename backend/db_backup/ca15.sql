-- CAC CA-15 Kangaroo
--
-- Photo : CA-15 from Lincoln.jpg
--   licence Public domain — JohnnyOneSpeed
--   https://commons.wikimedia.org/wiki/File:CA-15_from_Lincoln.jpg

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
    'CAC CA-15',
    'CAC CA-15',
    'CAC CA-15 Kangaroo',
    'CAC CA-15 Kangaroo',
    'Le chasseur australien à moteur Griffon, né trop tard pour la guerre et devancé par le réacteur',
    'The Griffon-engined Australian fighter, born too late for the war and overtaken by the jet',
    '/assets/airplanes/cac-ca15.jpg',
    E'## Genèse\nEn 1943, la **Commonwealth Aircraft Corporation** (CAC) vient de réussir la conception et la production rapides du chasseur **Boomerang**, déjà dépassé par des appareils japonais comme le Zero. Sir Lawrence Wackett, à sa tête, propose de dessiner un chasseur d''interception et d''escorte entièrement neuf. L''équipe de Fred David, auteur du Boomerang, reçoit l''approbation du gouvernement et de la RAAF en juin 1943, avec la spécification 2/43. Une recommandation de Wackett de construire plutôt des **P-51 Mustang** sous licence ralentit toutefois le projet.\n\n## Conception\nLe dessin s''inspire de chasseurs contemporains, en particulier du **Focke-Wulf Fw 190**, connu par les rapports de renseignement sur des appareils capturés. Il ressemble au Mustang sans en dériver et vise des performances différentes. Prévu longtemps avec un moteur en étoile Pratt & Whitney R-2800 turbocompressé, il perd ce moteur, indisponible, et reçoit finalement un **Rolls-Royce Griffon 61** de 2 035 ch, loué à Rolls-Royce pour le prototype.\n\n## Essais\nLa guerre finie, le prototype **A62-1001** vole le 4 mars 1946, piloté par Jim Schofield. Selon l''historien Darren Crick, il atteint en palier 721 km/h à 8 046 m. Le 10 décembre 1946, une panne hydraulique contraint le Flt Lt J. A. L. Archer à tourner pour brûler son carburant, le train principal à moitié sorti ; à l''atterrissage la roulette de queue touche la première, l''avion rebondit puis glisse sur le ventre, lourdement endommagé. Réparé, il revient à l''unité d''essais de la RAAF en 1948, et Archer aurait atteint 803 km/h au-dessus de Melbourne en piqué le 25 mai 1948.\n\n## Place dans l''histoire\nIl est alors évident que le réacteur a un bien meilleur avenir : aucun autre exemplaire n''est construit. Le prototype est mis à la ferraille en 1950 et ses moteurs sont rendus à Rolls-Royce. Le CA-15 reste un exemplaire unique, jamais engagé au combat.',
    E'## Genesis\nIn 1943 the **Commonwealth Aircraft Corporation** (CAC) had just succeeded in rapidly designing and mass-producing the **Boomerang** fighter, already outclassed by Japanese aircraft such as the Zero. Sir Lawrence Wackett, its head, proposed designing an entirely new interceptor and escort fighter. The team of Fred David, the Boomerang''s designer, won government and RAAF approval in June 1943, under specification 2/43. A recommendation from Wackett to build **P-51 Mustangs** under licence instead slowed the project down, however.\n\n## Design\nThe design drew on contemporary fighters, particularly the **Focke-Wulf Fw 190**, known from intelligence reports on captured aircraft. It looked like the Mustang without being derived from it, and aimed at different performance. Long planned around a turbocharged Pratt & Whitney R-2800 radial, it lost that engine, which became unavailable, and finally received a 2,035 hp **Rolls-Royce Griffon 61**, leased from Rolls-Royce for the prototype.\n\n## Testing\nWith the war over, prototype **A62-1001** flew on 4 March 1946, piloted by Jim Schofield. According to historian Darren Crick it reached 448 mph (721 km/h) in level flight at 26,400 ft (8,046 m). On 10 December 1946 a hydraulic failure forced Flt Lt J. A. L. Archer to orbit and burn off fuel with the main gear half down; on landing the tailwheel struck first, the aircraft porpoised and then slid on its belly, heavily damaged. Repaired, it returned to the RAAF test unit in 1948, and Archer reportedly reached 803 km/h over Melbourne in a dive on 25 May 1948.\n\n## Place in history\nBy then it was clear that the jet had a far better future: no further example was built. The prototype was scrapped in 1950 and its engines returned to Rolls-Royce. The CA-15 remains a single aircraft, never committed to combat.',
    (SELECT id FROM countries WHERE code = 'AUS'),
    '1943-06-01',
    '1946-03-04',
    NULL,
    711,
    1850,
    (SELECT id FROM manufacturer WHERE code = 'CWA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'CAC CA-15'), (SELECT id FROM armement WHERE name = 'M3 Browning 12,7 mm')),
((SELECT id FROM airplanes WHERE name = 'CAC CA-15'), (SELECT id FROM armement WHERE name = '1000 lb GP'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'CAC CA-15'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.15,
  wingspan          = 10.82,
  height            = 4.75,
  wing_area         = 23.5,
  empty_weight      = 3420,
  mtow              = 5597,
  service_ceiling   = 10000,
  climb_rate        = 25,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Griffon 61 (2 035 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1946,
  production_end    = 1946,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **CA-15** : prototype unique A62-1001, moteur Griffon 61\n- **Armement prévu** : six mitrailleuses de 12,7 mm, dix roquettes ou deux bombes de 450 kg\n- **Moteurs envisagés** : Pratt & Whitney R-2800 en étoile avec turbocompresseur, indisponible, puis Griffon 61 en ligne',
  variants_en       = E'- **CA-15**: single prototype A62-1001, Griffon 61 engine\n- **Planned armament**: six 12.7 mm machine guns, ten rockets or two 450 kg bombs\n- **Engines considered**: turbocharged Pratt & Whitney R-2800 radial, unavailable, then inline Griffon 61',

  -- Strate 4 : qualitatif
  nickname          = 'Kangaroo',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/CAC_CA-15_Kangaroo',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/CAC_CA-15',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'JohnnyOneSpeed',
  image_licence     = 'Public domain'
WHERE name = 'CAC CA-15';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'CAC CA-15';
