-- Grumman XF10F-1 Jaguar
--
-- Photo : Grumman XF10F-1 in flight c1952.jpg
--   licence Public domain — USAF
--   https://commons.wikimedia.org/wiki/File:Grumman_XF10F-1_in_flight_c1952.jpg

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
    'Grumman XF10F Jaguar',
    'Grumman XF10F Jaguar',
    'Grumman XF10F-1 Jaguar',
    'Grumman XF10F-1 Jaguar',
    'Un chasseur embarqué à aile à géométrie variable, dont seul le mécanisme de balayage fonctionnait sans défaut',
    'A carrier fighter with a swing wing, of which only the sweep mechanism worked flawlessly',
    '/assets/airplanes/grumman-xf10f.jpg',
    E'## Genèse\nL''intérêt de la Navy pour l''aile à géométrie variable vient de l''alourdissement constant de ses chasseurs à réaction, qui rend les opérations sur porte-avions délicates. Les hautes performances exigent des ailes en flèche, peu favorables au décollage : les associer à une aile variable est séduisant. Conçu à l''origine comme une version à ailes en flèche du **F9F Panther**, le projet est reconfiguré en février-mars 1948, avec une dérive en T et finalement une aile à géométrie variable.\n\n## Conception\nL''empennage en T porte un stabilisateur flottant, commandé par un petit plan canard pivotant au nez, et une grande aile delta montée haut sur la dérive. L''aile, placée en épaule, passe de 13,5° de flèche pour le décollage et l''atterrissage à 42,5° pour le vol rapide. Un seul turboréacteur Westinghouse XJ40 est alimenté par des entrées d''air latérales. Il ne produit que 30,2 kN, au lieu des 49 kN espérés, et sa fiabilité chronique rend l''avion dangereusement sous-motorisé. Le XF10F-1 n''est pas armé, mais les avions de série auraient sans doute eu quatre canons de 20 mm.\n\n## Essais\nLe XF10F-1 vole le 19 mai 1952 et accomplit environ 32 vols d''essais dans l''année. Corwin « Corky » Meyer, le seul pilote à l''avoir fait voler, le décrit comme amusant à piloter « parce qu''il y avait tant de choses qui n''allaient pas ». Le stabilisateur à commande aérodynamique est inefficace et provoque des oscillations induites par le pilote ; Grumman finit par monter les surfaces horizontales du **F9F Cougar**. Une fois, la verrière s''ouvre sans pouvoir être refermée ni éjectée tandis que le moteur perd de la puissance ; Meyer se pose sans éjecter. On découvre ensuite une vis de près de 13 cm qui broyait les circuits du moteur, là où les autres mesuraient environ 1 cm.\n\n## Place dans l''histoire\nSeul le mécanisme de balayage de l''aile fonctionne sans défaut. En avril 1953, la Navy annule le programme et ses 112 avions de série, d''autant que les nouveaux porte-avions à pont oblique et catapultes à vapeur rendaient l''aile variable inutile. Les travaux ouvrent néanmoins la voie au **F-111** de General Dynamics et au **F-14 Tomcat** de Grumman.',
    E'## Genesis\nThe Navy''s interest in the variable-geometry wing stemmed from the ever-increasing weight of its jet fighters, which made carrier operations troublesome. High-speed performance demanded swept wings, which did not lend themselves to good take-off characteristics: combining the two was enticing. Originally conceived as a swept-wing version of the **F9F Panther**, the design was reconfigured in February-March 1948, with a T-tail and ultimately a variable-geometry wing.\n\n## Design\nThe T-tail carried a free-floating stabiliser controlled by a small pivoting canard at the nose, and a large delta main wing mounted high on the fin. The shoulder-mounted wing moved between 13.5 degrees of sweep for take-off and landing and 42.5 degrees for high-speed flight. A single Westinghouse XJ40 turbojet was fed by cheek intakes. It developed only 30.2 kN instead of the 49 kN expected, and its chronic unreliability left the aircraft dangerously underpowered. The XF10F-1 was not armed, but production aircraft would probably have had four 20 mm cannon.\n\n## Testing\nThe XF10F-1 first flew on 19 May 1952 and made about 32 test flights that year. Corwin "Corky" Meyer, the only pilot to fly it, described it as entertaining to fly "because there was so much wrong with it". The aerodynamically controlled stabiliser was ineffective and caused pilot-induced oscillations; Grumman eventually fitted the horizontal surfaces of the **F9F Cougar**. On one flight the canopy opened and could be neither closed nor jettisoned while the engine lost power; Meyer landed without ejecting. A screw nearly 13 cm long was then found mangling the engine''s circuits, where the others measured about 1 cm.\n\n## Place in history\nOnly the wing-sweep mechanism worked flawlessly. In April 1953 the Navy cancelled the programme and its 112 production aircraft, all the more so as new carriers with angled decks and steam catapults made the variable wing unnecessary. The work nevertheless paved the way for General Dynamics'' **F-111** and Grumman''s own **F-14 Tomcat**.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1948-02-01',
    '1952-05-19',
    NULL,
    1140,
    2690,
    (SELECT id FROM manufacturer WHERE code = 'GRU'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Grumman XF10F Jaguar'), (SELECT id FROM tech WHERE name = 'Aile à géométrie variable'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Grumman XF10F Jaguar'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 17.01,
  wingspan          = 15.44,
  height            = 4.95,
  wing_area         = 43.38,
  empty_weight      = 9265,
  mtow              = 16080,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Westinghouse XJ40-WE-8',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 30.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XF10F-1** : prototype volant, seul exemplaire à avoir effectué des vols d''essais (une trentaine en 1952)\n- **Second prototype** : inachevé, envoyé avec le premier à Philadelphie pour des essais de barrière d''arrêt\n- **Cellule d''essais statiques** : plus tard utilisée comme cible de tir\n- **Série prévue** : 112 appareils commandés puis annulés en avril 1953, probablement avec quatre canons de 20 mm',
  variants_en       = E'- **XF10F-1**: flying prototype, the only example to make test flights (about thirty in 1952)\n- **Second prototype**: uncompleted, shipped with the first to Philadelphia for barricade testing\n- **Static test airframe**: later used as a gunnery target\n- **Planned production**: 112 aircraft ordered then cancelled in April 1953, probably with four 20 mm cannon',

  -- Strate 4 : qualitatif
  nickname          = 'Jaguar',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Grumman_XF10F_Jaguar',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Grumman_XF10F_Jaguar',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Grumman XF10F Jaguar';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Grumman XF10F Jaguar';
