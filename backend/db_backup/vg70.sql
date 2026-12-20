-- Arsenal VG 70
--
-- Photo : 01-ArsenalVG.70.01.png
--   licence CC BY-SA 2.0 — Vazken Andréassian
--   https://commons.wikimedia.org/wiki/File:01-ArsenalVG.70.01.png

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
    'Arsenal VG 70',
    'Arsenal VG 70',
    'Arsenal VG 70',
    'Arsenal VG 70',
    'Avion de recherche à aile en flèche en bois, mû par un réacteur allemand Jumo 004 capturé',
    'A swept-wing research aircraft with a wooden wing, powered by a captured German Jumo 004',
    '/assets/airplanes/arsenal-vg70.jpg',
    E'## Genèse\nÀ l''automne 1945, Jean Galtier, ingénieur en chef de l''**Arsenal de l''aéronautique**, décide de construire un avion de recherche à réaction pour étudier l''aérodynamique des ailes en flèche à grande vitesse, en s''appuyant sur les données allemandes capturées. Il avait travaillé sur un chasseur en bois, le VG-60, dès 1939 ; dès septembre 1944, son équipe cherche à adapter un **Junkers Jumo 004** sur cette cellule. La priorité industrielle de la France libérée est d''acquérir de l''expérience dans les ailes en flèche et la propulsion à réaction.\n\n## Conception\nLe **VG 70** est un monoplan monoplace dont le fuselage métallique dérive de la série VG-30, tandis que l''aile en flèche et les empennages sont en bois, grâce à l''expérience de l''Arsenal. Le bord d''attaque est balayé de 43° (certaines sources donnent 38°) et sept réservoirs prennent place dans la voilure à deux longerons ; des aérofreins s''ouvrent sur l''extrados. Le Jumo 004 de 8,8 kN se loge à l''arrière, alimenté par une grande entrée d''air semi-circulaire sous le poste de pilotage. Les essais en soufflerie montrent qu''elle n''est pas aussi efficace qu''espéré.\n\n## Essais\nLa construction s''achève en 1947 et les essais de roulage commencent en octobre, mais la soufflerie révèle des problèmes aérodynamiques qui retardent le premier vol de plus de six mois. Il a lieu le 23 juin 1948 à Melun-Villaroche, avec Modeste Vonner aux commandes. L''avion atteint 800 km/h malgré un moteur peu fiable (certaines sources donnent 760 km/h). Le programme est arrêté début 1949, après cinq vols seulement : la poussée insuffisante limite trop le type d''essais possibles.\n\n## Place dans l''histoire\nLe VG 70 est le deuxième avion à réaction français à avoir volé, après le SNCASO SO.6000 Triton. Il n''a pas produit de résultats majeurs, mais il ouvre à l''Arsenal le terrain de l''aile en flèche. Une version à moteur Rolls-Royce Derwent, le VG 71, reste à l''état de projet, et l''Arsenal reporte son effort sur le chasseur embarqué **VG 90**, dérivé du VG 80 jamais construit.',
    E'## Genesis\nIn autumn 1945 Jean Galtier, chief designer at the **Arsenal de l''aéronautique**, decided to build a jet research aircraft to study swept-wing aerodynamics at high speed, drawing on captured German data. He had worked on a wooden fighter, the VG-60, from 1939; by September 1944 his team was already looking at fitting a **Junkers Jumo 004** to that airframe. The priority for liberated France''s industry was to gain experience in swept wings and jet propulsion.\n\n## Design\nThe **VG 70** was a single-seat monoplane whose metal fuselage derived from the VG-30 series, while the swept wing and tail were wooden, thanks to the Arsenal''s experience. The leading edge was swept at 43° (some sources give 38°) and seven fuel tanks sat in the two-spar wing; dive brakes opened on its upper surface. The 8.8 kN Jumo 004 sat in the rear fuselage, fed through a large semi-circular intake under the cockpit. Wind-tunnel testing showed it was not as effective as hoped.\n\n## Testing\nConstruction was completed in 1947 and taxiing tests began in October, but the wind tunnel revealed aerodynamic problems that delayed the first flight by more than six months. It took place on 23 June 1948 at Melun-Villaroche, with Modeste Vonner at the controls. The aircraft reached 800 km/h despite an unreliable engine (some sources give 760 km/h). The programme was stopped in early 1949 after only five flights: the lack of thrust limited the kinds of tests too severely.\n\n## Place in history\nThe VG 70 was the second French jet aircraft to fly, after the SNCASO SO.6000 Triton. It produced no major results, but it opened the field of the swept wing to the Arsenal. A Rolls-Royce Derwent version, the VG 71, remained a proposal, and the Arsenal shifted its effort to the **VG 90** carrier fighter, developed from the never-built VG 80.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1945-10-01',
    '1948-06-23',
    NULL,
    800,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ARS'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Arsenal VG 70'), (SELECT id FROM tech WHERE name = 'Aile en flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Arsenal VG 70'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.7,
  wingspan          = 9.1,
  height            = NULL,
  wing_area         = 17.0,
  empty_weight      = NULL,
  mtow              = 3300,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Junkers Jumo 004B-2',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 8.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **VG 70** : avion de recherche à réacteur Jumo 004, un exemplaire construit\n- **VG 71** : version à réacteur Rolls-Royce Derwent 5, projet seulement\n- **VG 80** : chasseur embarqué à réacteur Rolls-Royce Nene, jamais construit, devenu le VG 90',
  variants_en       = E'- **VG 70**: research aircraft with a Jumo 004 turbojet, one built\n- **VG 71**: version with a Rolls-Royce Derwent 5 turbojet, proposal only\n- **VG 80**: carrier fighter with a Rolls-Royce Nene turbojet, never built, developed into the VG 90',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Arsenal_VG_70',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Arsenal_VG_70',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Vazken Andréassian',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Arsenal VG 70';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Arsenal VG 70';
