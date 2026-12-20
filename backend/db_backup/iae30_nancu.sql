-- I.Ae. 30 Ñancú
--
-- Photo : IAe30.jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:IAe30.jpg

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
    'I.Ae. 30 Ñancú',
    'I.Ae. 30 Ñancú',
    'I.Ae. 30 Ñancú',
    'I.Ae. 30 Ñancú',
    'Chasseur d''escorte bimoteur argentin à Merlin, cédé au profit du Pulqui à réaction',
    'Argentine twin-Merlin escort fighter, dropped in favour of the jet Pulqui',
    '/assets/airplanes/iae30-nancu.jpg',
    E'## Genèse\nÀ la fin des années 1940, l''Institut aéronautique argentin (Instituto Aerotécnico) cherche à se doter d''un chasseur d''escorte rapide, à associer aux bombardiers **Avro Lincoln** de l''armée de l''Air argentine. Le projet est confié à l''ingénieur italien **Cesare Pallavicino**, arrivé en Argentine en 1946, qui dirige une équipe de techniciens argentins. L''appareil prend le nom d''un aigle indigène de Patagonie, le **Ñancú**. Fin 1947, un contrat est reçu pour le premier de trois prototypes.\n\n## Conception\nLe Ñancú rappelle le **de Havilland Hornet**, mais il est construit en métal plutôt qu''en bois. Il est animé par deux **Rolls-Royce Merlin 604** de 1 800 ch entraînant des hélices quadripales. L''armement prévu comprend six canons Oerlikon de 20 mm dans le nez, remplacés ensuite par des Hispano-Suiza de même calibre, une bombe de 250 kg sous le fuselage et deux batteries de cinq roquettes de 83 mm sous les ailes ; les prototypes restent toutefois désarmés.\n\n## Essais\nLe premier prototype est prêt pour les essais au sol le 9 juin 1948 et vole le 17 juillet, piloté par le capitaine Edmundo Osvaldo Weiss. Les essais montrent de bonnes qualités de vol et des performances conformes au cahier des charges : lors d''un vol de Córdoba à Buenos Aires, l''avion atteint 780 km/h en palier, un record de vitesse sud-américain pour un avion à pistons. Début 1949, le pilote Carlos Fermín Bergaglio juge mal un atterrissage et endommage gravement le prototype, dont il sort indemne.\n\n## Place dans l''histoire\nL''armée de l''Air songeait déjà à l''**I.Ae. 27 Pulqui I**, à réaction, pour son futur chasseur. L''appareil aurait pu être réparé, mais la Fábrica Militar de Aviones abandonne le projet : l''épave et les deux prototypes inachevés sont détruits. Deux dérivés à réacteurs, les Pallavicino I et II, restent à l''état de projets.',
    E'## Genesis\nIn the late 1940s the Argentine Aeronautical Institute (Instituto Aerotécnico) set out to build a high-speed escort fighter to work alongside the Argentine Air Force''s **Avro Lincoln** bombers. The project was given to the Italian engineer **Cesare Pallavicino**, who had come to Argentina in 1946 and led a team of Argentine technicians. The aircraft was named after an indigenous eagle of Patagonia, the **Ñancú**. By the end of 1947 a contract had been received for the first of three prototypes.\n\n## Design\nThe Ñancú resembled the **de Havilland Hornet**, but was built of metal rather than wood. It was powered by two **Rolls-Royce Merlin 604** engines of 1,800 hp driving four-bladed propellers. The planned armament comprised six 20 mm Oerlikon cannon in the nose, later replaced by Hispano-Suiza guns of the same calibre, a 250 kg bomb under the fuselage and two batteries of five 83 mm rockets under the wings; the prototypes, however, were unarmed.\n\n## Testing\nThe first prototype was ready for ground tests on 9 June 1948 and flew on 17 July, piloted by Captain Edmundo Osvaldo Weiss. The tests showed good flying characteristics and performance meeting the specification: on a flight from Córdoba to Buenos Aires the aircraft reached 780 km/h in level flight, a South American speed record for a piston-engined aircraft. In early 1949 the pilot Carlos Fermín Bergaglio misjudged a landing and badly damaged the prototype, though he walked away unhurt.\n\n## Place in history\nThe air force was already looking to the jet-powered **I.Ae. 27 Pulqui I** for its future fighter. The aircraft could have been repaired, but the Fábrica Militar de Aviones abandoned the project: the wreck and the two unfinished prototypes were scrapped. Two jet-powered derivatives, the Pallavicino I and II, remained paper projects.',
    (SELECT id FROM countries WHERE code = 'ARG'),
    NULL,
    '1948-07-17',
    NULL,
    780,
    2700,
    (SELECT id FROM manufacturer WHERE code = 'FMA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'I.Ae. 30 Ñancú'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.52,
  wingspan          = 15,
  height            = 5.16,
  wing_area         = 35.32,
  empty_weight      = 6208,
  mtow              = 7600,
  service_ceiling   = 8000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Merlin 604 (1 800 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **I.Ae. 30 Ñancú** : trois prototypes commandés, un seul achevé et essayé\n- **I.Ae. 30 Pallavicino I** : projet de chasseur à deux réacteurs Rolls-Royce Derwent, jamais construit\n- **I.Ae. 30 Pallavicino II** : projet de bombardier léger biplace à aile en flèche, jamais construit',
  variants_en       = E'- **I.Ae. 30 Ñancú**: three prototypes ordered, only one completed and tested\n- **I.Ae. 30 Pallavicino I**: projected fighter with two Rolls-Royce Derwent jets, never built\n- **I.Ae. 30 Pallavicino II**: projected two-seat light bomber with swept wings, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/I.Ae._30_Ñancú',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'I.Ae. 30 Ñancú';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'I.Ae. 30 Ñancú';
