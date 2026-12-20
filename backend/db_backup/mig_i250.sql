-- Mikoyan-Gourevitch I-250 (MiG-13)
--
-- Photo : MiG I-250.jpg
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:MiG_I-250.jpg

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
    'MiG I-250',
    'MiG I-250',
    'Mikoyan-Gourevitch I-250 (MiG-13)',
    'Mikoyan-Gurevich I-250 (MiG-13)',
    'Chasseur à moteur mixte, un moteur à pistons relayé par un motoréacteur, dépassé avant d''entrer en service',
    'Mixed-power fighter, a piston engine backed by a motorjet, obsolete before it entered service',
    '/assets/airplanes/mig-i250.jpg',
    E'## Genèse\nEn 1944, l''Union soviétique sait que les Britanniques et les Américains ont des avions à réaction et que les Allemands s''apprêtent à déployer les leurs. Le 18 février, le GKO ordonne de centraliser la recherche sur les réacteurs et les bureaux d''études **Lavochkin**, **Sukhoi**, **Yakovlev** et **Mikoyan-Gourevitch** reçoivent l''ordre de construire des avions à réaction dans les plus brefs délais. Faute de turboréacteur mûr, le bureau Mikoyan choisit une solution transitoire, le motoréacteur **VRDK**, et en tire l''**I-250**, désigné en interne **Samolet N**.\n\n## Conception\nLe VRDK est un compresseur entraîné par le moteur à pistons **Klimov VK-107R** de 1 650 ch : l''air comprimé passe par une chambre de combustion où sept injecteurs pulvérisent du carburant, puis sort par une tuyère variable. À 7 000 m, la puissance équivalente atteint 2 800 ch, mais le dispositif ne peut fonctionner que dix minutes par sortie et ne fait que du poids mort le reste du temps. L''avion est un monoplan métallique à aile basse, au poste de pilotage reculé presque au pied de la dérive, armé de trois canons **Berezin B-20** de 20 mm.\n\n## Essais\nLe premier prototype sort le 26 février 1945 et vole le 4 avril (les sources divergent : certaines donnent le 3 mars). Il atteint 820 km/h à 6 700 m le 3 juillet, mais le pilote d''essai Alexandre Deyev se tue deux jours plus tard : le stabilisateur gauche cède après un dépassement de la limite de facteur de charge. Une présérie de dix appareils est pourtant commandée en juillet 1945, et le **Su-5** de Sukhoi est abandonné au profit de l''I-250. Le motoréacteur reste capricieux et l''usine n''a des moteurs que fin 1946 ; les essais officiels de 1947-1948 s''achèvent par un constat d''échec le 3 avril 1948. Selon une autre source, seize I-250 sont remis à l''aviation navale de la flotte de la Baltique à partir de juillet 1947 et retirés en mai 1948, sans jamais combattre.\n\n## Place dans l''histoire\nLe **MiG-9**, à turboréacteurs, est retenu comme chasseur principal dès le 29 novembre 1946, et l''arrivée des moteurs britanniques et de la technologie allemande rend le motoréacteur inutile. Staline exige néanmoins que les essais soient menés à terme. L''I-250 reste ainsi un chasseur de transition, rapide pour son époque mais dépassé avant d''avoir servi.',
    E'## Genesis\nIn 1944 the Soviet Union knew that the British and Americans had jet aircraft and that the Germans were about to deploy their own. On 18 February the GKO ordered jet research to be centralised, and the **Lavochkin**, **Sukhoi**, **Yakovlev** and **Mikoyan-Gurevich** design bureaus were told to build jet aircraft with the utmost speed. With no mature turbojet available, the Mikoyan bureau chose a stopgap, the **VRDK** motorjet, and built the **I-250** around it, known internally as **Samolet N**.\n\n## Design\nThe VRDK is a compressor driven by the 1,650 hp **Klimov VK-107R** piston engine: compressed air passes through a combustion chamber where seven nozzles spray fuel, then leaves by a variable nozzle. At 7,000 m the equivalent power reaches 2,800 hp, but the system can run for only ten minutes per sortie and is dead weight the rest of the time. The aircraft is a low-wing all-metal monoplane with the cockpit set far back, almost at the base of the fin, armed with three 20 mm **Berezin B-20** cannon.\n\n## Testing\nThe first prototype was completed on 26 February 1945 and flew on 4 April (sources differ: some give 3 March). It reached 820 km/h at 6,700 m on 3 July, but test pilot Alexandr Deyev was killed two days later when the port tailplane failed after he exceeded the g limit. A pre-production batch of ten was nonetheless ordered in July 1945, and Sukhoi''s **Su-5** was cancelled in favour of the I-250. The motorjet remained temperamental and the factory had no engines until late 1946; the official trials of 1947-1948 ended with a declared failure on 3 April 1948. According to another source, sixteen I-250s were handed to the Baltic Fleet naval air arm from July 1947 and withdrawn in May 1948, never having fought.\n\n## Place in history\nThe jet-powered **MiG-9** was chosen as the main fighter on 29 November 1946, and the arrival of British engines and German technology made the motorjet unnecessary. Stalin nevertheless insisted that the trials be completed. The I-250 remains a transitional fighter, fast for its day but obsolete before it had served.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1944-02-18',
    '1945-04-04',
    '1947-07-01',
    820,
    790,
    (SELECT id FROM manufacturer WHERE code = 'MIG'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'MiG I-250'), (SELECT id FROM tech WHERE name = 'Motoréacteur (VRDK)'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'MiG I-250'), (SELECT id FROM armement WHERE name = 'Berezin B-20'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'MiG I-250'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = 3.7,
  wing_area         = 14.99,
  empty_weight      = 2797,
  mtow              = 3650,
  service_ceiling   = 11900,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Klimov VK-107R (1 650 ch) et motoréacteur VRDK (2,9 kN)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine with motorjet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1945,
  production_end    = 1946,
  units_built       = 12,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **I-250 (Samolet N)** : deux prototypes de 1945, le premier armé de trois canons de 20 mm\n- **Présérie** : dix appareils commandés en juillet 1945 et livrés à partir de 1946\n- **MiG-13** : désignation présumée de la série de cinquante appareils commandée en 1946, jamais construite\n- **Exemplaire 3810102** : réservoirs supplémentaires de 218 litres pour les essais de 1947-1948',
  variants_en       = E'- **I-250 (Samolet N)**: two prototypes of 1945, the first armed with three 20 mm cannon\n- **Pre-production batch**: ten aircraft ordered in July 1945 and delivered from 1946\n- **MiG-13**: presumed designation of the fifty-aircraft series ordered in 1946, never built\n- **Aircraft 3810102**: extra 218-litre fuel tanks for the 1947-1948 trials',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Mikoyan-Gourevitch_MiG_I-250',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Mikoyan-Gurevich_I-250',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'MiG I-250';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'MiG I-250';
