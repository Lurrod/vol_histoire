-- Praga E-55
--
-- Photo : Praga E-55-5.jpg
--   licence CC0 — anonimus
--   https://commons.wikimedia.org/wiki/File:Praga_E-55-5.jpg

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
    'Praga E-55',
    'Praga E-55',
    'Praga E-55',
    'Praga E-55',
    'Un avion d''observation à double dérive, trop lourd et trop faible, abandonné en 1950',
    'A twin-tail observation aircraft, overweight and underpowered, abandoned in 1950',
    '/assets/airplanes/praga-e55.jpg',
    E'## Genèse\nEn novembre 1947, le ministère tchécoslovaque de la Défense demande deux avions légers pour soutenir l''armée : un biplace propulsé par un Walter Minor 4-III, et un triplace plus grand, à Walter Minor 6-III, pour l''observation, la liaison, l''évacuation sanitaire et le remorquage de planeurs. À l''été 1948, la proposition de **ČKD-Praga**, le **E-55** de l''ingénieur en chef **Jaroslav Šlechta**, est retenue pour le triplace, tandis que l''**Aero Ae 50** est choisi pour le biplace.\n\n## Conception\nLe E-55 est un monoplan à aile haute, à hélice tractive, de formule fuselage-nacelle et poutre. Sa nacelle courte, très vitrée, abrite pilote et observateur côte à côte et un troisième siège à l''arrière ; la double dérive est portée par une poutre tubulaire. Le siège avant droit peut être déposé pour installer deux brancards superposés. L''aile est dotée de fentes de bord d''attaque sur toute l''envergure et de volets, le train tricycle est fixe, et l''appareil devait pouvoir être remorqué derrière une voiture.\n\n## Essais\nLe prototype vole à l''automne 1949 et se révèle trop lourd et sous-motorisé. Son roulage au décollage dépasse de 93 % la distance exigée, l''atterrissage de 45 %, et il perd dangereusement de la hauteur quand on rentre les volets après le décollage. En juin 1950, le gouvernement abandonne ses programmes d''avions d''observation : l''E-55 comme l''Ae 50 déçoivent, et l''industrie est orientée vers la fabrication sous licence d''avions de combat soviétiques.\n\n## Place dans l''histoire\nUn moteur M-8 de 215 ch et une version d''épandage, l''E-55-H, restent à l''état de projets. Fin 1952, l''unique exemplaire passe au **Svazarm**, qui l''utilise pour le parachutisme et le remorquage de planeurs. Gravement endommagé à l''atterrissage à Mladá Boleslav le 29 juin 1953, il n''est pas réparé : son aile sert d''outil d''instruction à l''académie militaire de Brno, et son moteur équipe le prototype du Zlín Z-226.',
    E'## Genesis\nIn November 1947 the Czechoslovak Ministry of Defence asked for two light aircraft to support the army: a two-seater powered by a Walter Minor 4-III, and a larger three-seater with a Walter Minor 6-III for observation, liaison, casualty evacuation and glider towing. In the summer of 1948 the proposal from **ČKD-Praga**, the **E-55** by chief designer **Jaroslav Šlechta**, was selected for the three-seater, while the **Aero Ae 50** was chosen for the two-seater.\n\n## Design\nThe E-55 is a high-wing tractor monoplane of pod-and-boom layout. Its short, heavily glazed nacelle holds the pilot and observer side by side with a third seat behind; the twin tail is carried on a tubular boom. The right front seat can be removed to fit two stretchers one above the other. The wing has full-span leading-edge slots and flaps, the tricycle undercarriage is fixed, and the aircraft had to be towable behind a car.\n\n## Testing\nThe prototype flew in the autumn of 1949 and proved overweight and underpowered. Its take-off run exceeded the required distance by 93% and its landing run by 45%, and it lost height dangerously when the flaps were retracted after take-off. In June 1950 the government abandoned its observation aircraft programmes: the E-55 and the Ae 50 had both disappointed, and industry was directed towards licence-building Soviet combat aircraft.\n\n## Place in history\nA 215 hp M-8 engine and an agricultural version, the E-55-H, stayed on paper. In late 1952 the sole example passed to **Svazarm**, which used it for parachute training and glider towing. Badly damaged in a landing accident at Mladá Boleslav on 29 June 1953, it was not repaired: its wing became a teaching aid at the Brno military academy, and its engine went into the prototype of the Zlín Z-226.',
    (SELECT id FROM countries WHERE code = 'CSK'),
    '1947-11-01',
    '1949-10-01',
    NULL,
    167,
    450,
    (SELECT id FROM manufacturer WHERE code = 'PRAG'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Praga E-55'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Praga E-55'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.13,
  wingspan          = 11.5,
  height            = 2.28,
  wing_area         = 17.62,
  empty_weight      = 723,
  mtow              = 1207,
  service_ceiling   = 3250,
  climb_rate        = 2,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Walter Minor 6-III (118 kW, 160 ch)',
  engine_count      = 1,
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
  operators_count   = 1,
  variants          = E'- **E-55** : prototype unique, premier vol à l''automne 1949\n- **E-55-H** : version d''épandage proposée en 1951, non construite\n- **E-55 à moteur M-8** : projet à moteur de 215 ch, resté sans moteur disponible',
  variants_en       = E'- **E-55**: sole prototype, first flown in autumn 1949\n- **E-55-H**: crop-spraying version proposed in 1951, not built\n- **E-55 with M-8 engine**: 215 hp engine project, the engine never became available',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Praga_E-55',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'anonimus',
  image_licence     = 'CC0'
WHERE name = 'Praga E-55';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Praga E-55';
