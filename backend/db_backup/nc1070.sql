-- SNCAC NC.1070
--
-- Photo : SNCAC NC.1070 prototype 1947.jpg
--   licence Public domain — Unknown authorUnknown author
--   https://commons.wikimedia.org/wiki/File:SNCAC_NC.1070_prototype_1947.jpg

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
    'SNCAC NC.1070',
    'SNCAC NC.1070',
    'SNCAC NC.1070',
    'SNCAC NC.1070',
    'Bimoteur à double dérive qui devait torpiller et piquer sur les navires, abandonné après un atterrissage sur le ventre',
    'A twin-boom twin-fin bomber meant to dive-bomb and torpedo ships, abandoned after a belly landing',
    '/assets/airplanes/sncac-nc1070.jpg',
    E'## Genèse\nEn 1943, la France est encore occupée quand la Marine nationale lance clandestinement un programme de bimoteur embarqué pour le bombardement en piqué, le torpillage et la lutte anti-sous-marine. À la Libération, le projet de la **SNCAC**, conçu par le bureau d''études d''Issy-les-Moulineaux, d''abord désigné SO.1070 quand il dépendait de la SNCASO, est retenu au même titre que celui de la SNCAN, le **Nord 1500 Noréclair**. L''aviation navale estime alors avoir besoin de 105 appareils de ce type ; une commande de trois prototypes est passée le 20 août 1945, puis réduite à deux en avril 1946.\n\n## Conception\nLe **NC.1070** est un bimoteur entièrement métallique à fuselage triple : les berceaux des deux moteurs en étoile **SNECMA 14R** de 14 cylindres se prolongent en poutres qui portent deux dérives et un plan fixe. Trois hommes l''occupent : le bombardier dans un nez partiellement vitré, le pilote, et le mitrailleur dans une tourelle de queue. L''aile, qui peut se replier pour passer de 20 m à 7,5 m d''envergure (le prototype n''a pas le système hydraulique), et le train tricycle de Messier, dont la jambe avant est décalée pour la visée, complètent une machine pensée pour porter une torpille, des bombes ou des grenades, et deux canons de 30 mm.\n\n## Essais\nLe premier vol a lieu le 23 mai 1947 avec Fernand Lasne aux commandes (certaines sources donnent le 25 mai). Pendant près d''un an, les essais révèlent de bonnes qualités de vol mais des performances décevantes, faute de puissance. Le 9 mars 1948, après une panne de sortie du train, le prototype se pose sur le ventre près de Toussus-le-Noble ; peu endommagé, il n''est pas réparé, les autorités ayant perdu intérêt. Le second prototype, entre-temps converti, devient le **NC.1071**, propulsé par deux **Rolls-Royce Nene**, qui vole le 12 octobre 1948.\n\n## Place dans l''histoire\nLe NC.1070 ne sera jamais produit en série : les versions de chasse tout temps NC.1072 et d''attaque NC.1073 restent à l''étude et le programme s''arrête avec les essais du NC.1071. Son jumeau à réaction reste pourtant le premier avion français à plusieurs turboréacteurs à avoir volé. Concurrent malheureux du Noréclair, le NC.1070 illustre les années où l''industrie française rouvrait ses bureaux d''études et cherchait sa voie entre hélice et réaction.',
    E'## Genesis\nIn 1943, with France still occupied, the Navy secretly launched a programme for a carrier-capable twin-engined aircraft for dive-bombing, torpedo attack and anti-submarine warfare. At the Liberation the **SNCAC** design, drawn up by the Issy-les-Moulineaux design office and first designated SO.1070 when it belonged to SNCASO, was selected alongside the SNCAN project, the **Nord 1500 Noréclair**. Naval aviation estimated it needed 105 aircraft of this kind; an order for three prototypes was placed on 20 August 1945, then cut to two in April 1946.\n\n## Design\nThe **NC.1070** was an all-metal twin-boom aircraft: the nacelles of its two 14-cylinder **SNECMA 14R** radial engines extended into booms carrying two fins and a fixed tailplane. Three men crewed it: the bomb aimer in a partly glazed nose, the pilot, and a gunner in a tail turret. A wing that could fold from 20 m to 7.5 m span (the prototype lacked the hydraulic system) and a Messier tricycle undercarriage, with the nose leg offset to ease aiming, completed a machine meant to carry a torpedo, bombs or depth charges, and two 30 mm cannon.\n\n## Testing\nThe first flight took place on 23 May 1947 with Fernand Lasne at the controls (some sources give 25 May). For nearly a year the tests showed good handling but disappointing performance, for want of power. On 9 March 1948, after a landing gear failure, the prototype belly-landed near Toussus-le-Noble; barely damaged, it was not repaired because the authorities had lost interest. The second prototype, converted in the meantime, became the **NC.1071**, powered by two **Rolls-Royce Nene** jets, and flew on 12 October 1948.\n\n## Place in history\nThe NC.1070 was never put into production: the NC.1072 all-weather fighter and NC.1073 attack versions stayed on the drawing board and the programme ended with the NC.1071''s flight tests. Its jet twin nevertheless remains the first French multi-jet aircraft to have flown. An unlucky rival to the Noréclair, the NC.1070 shows the years when French industry was reopening its design offices and searching for a path between propeller and jet.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1945-08-20',
    '1947-05-23',
    NULL,
    578,
    3400,
    (SELECT id FROM manufacturer WHERE code = 'SNCAC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'SNCAC NC.1070'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SNCAC NC.1070'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.2,
  wingspan          = 20.0,
  height            = 4.6,
  wing_area         = 50.0,
  empty_weight      = 7850,
  mtow              = 10700,
  service_ceiling   = 9950,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'SNECMA 14R (1 200 kW, 1 600 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **NC.1070** : premier prototype à moteurs en étoile SNECMA 14R, abandonné après l''atterrissage sur le ventre du 9 mars 1948\n- **NC.1071** : second prototype à deux Rolls-Royce Nene, premier vol le 12 octobre 1948\n- **NC.1072** : version de chasse tout temps étudiée, non construite\n- **NC.1073** : version d''attaque étudiée, non construite',
  variants_en       = E'- **NC.1070**: first prototype with SNECMA 14R radial engines, abandoned after the belly landing of 9 March 1948\n- **NC.1071**: second prototype with two Rolls-Royce Nenes, first flown on 12 October 1948\n- **NC.1072**: all-weather fighter version considered, not built\n- **NC.1073**: attack version considered, not built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/SNCAC_NC.1070',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/SNCAC_NC.1070',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'SNCAC NC.1070';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SNCAC NC.1070';
