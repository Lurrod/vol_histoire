-- Dornier Aerodyne E-1
--
-- Photo : Dornier Aerodyne E1.jpg
--   licence CC BY-SA 3.0 — Baier at de.wikipedia
--   https://commons.wikimedia.org/wiki/File:Dornier_Aerodyne_E1.jpg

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
    'Dornier Aerodyne',
    'Dornier Aerodyne',
    'Dornier Aerodyne E-1',
    'Dornier Aerodyne E-1',
    'Un drone sans aile conçu par Lippisch, porté par une soufflante carénée, abandonné après quelques mois d''essais',
    'A wingless drone conceived by Lippisch and lifted by a ducted fan, dropped after a few months of testing',
    '/assets/airplanes/dornier-aerodyne.jpg',
    E'## Genèse\nLe **Dornier Aerodyne**, aussi appelé Lippisch-Dornier Aerodyne ou E-1, est un drone expérimental sans aile à décollage et atterrissage verticaux. L''idée vient de l''ingénieur allemand **Alexander Lippisch**, qui commence à y travailler dans les années 1950 ; il obtient un brevet en 1959 et affine le concept au début des années 1960. Le ministère fédéral allemand de la Défense s''y intéresse au milieu des années 1960 et, en 1967, charge **Dornier** de construire un prototype.\n\n## Conception\nLe principe est de réunir portance et poussée dans un même canal : une soufflante carénée à deux hélices contrarotatives de cinq pales, de 1,10 m de diamètre, entraînée par un turbomoteur MTU 6022 A-3 de 280 kW. Des volets en sortie de canal dévient le flux pour produire de la portance, de la poussée ou un mélange des deux. Pour le vol en palier, l''appareil de 5,50 m de long et 435 kg reçoit des empennages classiques. Sans pilote, il est piloté par radiocommande.\n\n## Essais\nIl faut cinq ans pour mettre au point l''Aerodyne et construire l''unique prototype. Le premier vol a lieu le 18 septembre 1972 ; l''appareil enchaîne ensuite des vols stationnaires et des essais de contrôle, dont les résultats sont jugés satisfaisants. Le programme est pourtant arrêté le 30 novembre 1972, faute d''intérêt de la Bundeswehr, qui préfère confier les missions prévues à des hélicoptères pilotés.\n\n## Place dans l''histoire\nL''Aerodyne devait servir de drone de reconnaissance, depuis le sol ou depuis des navires. Sans suite, il reste un démonstrateur d''une formule rare, la soufflante carénée dirigée par volets. Le prototype est exposé depuis 2000 au Deutsches Museum, à Schleißheim.',
    E'## Genesis\nThe **Dornier Aerodyne**, also called the Lippisch-Dornier Aerodyne or E-1, is a wingless experimental VTOL drone. The idea came from the German engineer **Alexander Lippisch**, who began work on it in the 1950s; he obtained a patent in 1959 and refined the concept in the early 1960s. The West German Federal Ministry of Defence took an interest in the mid-1960s and, in 1967, had **Dornier** build a prototype.\n\n## Design\nThe principle is to combine lift and thrust in a single channel: a ducted fan with two contra-rotating five-blade propellers, 1.10 m in diameter, driven by a 280 kW MTU 6022 A-3 turboshaft. Flaps at the end of the duct divert the airflow to produce lift, thrust or a mixture of both. For forward flight, the 5.50 m long, 435 kg aircraft has a conventional tail. Unmanned, it was flown by remote control.\n\n## Testing\nIt took five years to develop the Aerodyne and build the sole prototype. The first flight took place on 18 September 1972; the aircraft then carried out hovering flights and control tests, the results of which were judged successful. The programme was nevertheless stopped on 30 November 1972, for lack of interest from the Bundeswehr, which preferred to give the planned tasks to manned helicopters.\n\n## Place in history\nThe Aerodyne was meant to serve as a reconnaissance drone, operated from the ground or from ships. With no follow-on, it remains a demonstrator of a rare formula, the ducted fan steered by flaps. The prototype has been on display since 2000 at the Deutsches Museum, at Schleissheim.',
    (SELECT id FROM countries WHERE code = 'DEU'),
    '1967-01-01',
    '1972-09-18',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'DOR'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Dornier Aerodyne'), (SELECT id FROM tech WHERE name = 'Soufflante carénée'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Dornier Aerodyne'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 5.5,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 435,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'MTU 6022 A-3 (280 kW, 370 ch)',
  engine_count      = 1,
  engine_type       = 'Turbomoteur',
  engine_type_en    = 'Turboshaft',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = '- **Aerodyne E-1** : unique prototype, vol stationnaire et essais de contrôle en 1972',
  variants_en       = '- **Aerodyne E-1**: sole prototype, hovering and control tests in 1972',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Dornier_Aerodyne',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Dornier_Aerodyne',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Baier',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Dornier Aerodyne';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Dornier Aerodyne';
