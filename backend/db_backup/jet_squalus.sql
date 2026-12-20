-- Promavia F.1300 Jet Squalus
--
-- Photo : Promavia F.1300 Jet Squalus Farnborough 10.09.88R.jpg
--   licence CC BY 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:Promavia_F.1300_Jet_Squalus_Farnborough_10.09.88R.jpg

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
    'Promavia Jet Squalus',
    'Promavia Jet Squalus',
    'Promavia F.1300 Jet Squalus',
    'Promavia F.1300 Jet Squalus',
    'Un entraîneur à réaction dessiné par Stelio Frati, soutenu par l''État belge mais jamais commandé',
    'A jet trainer drawn by Stelio Frati, backed by the Belgian state but never ordered',
    '/assets/airplanes/promavia-jet-squalus.jpg',
    E'## Genèse\nLe **Promavia F.1300 Jet Squalus** est un biplace à réaction dessiné par l''ingénieur italien **Stelio Frati** et produit en Belgique par **Promavia**, avec le soutien du gouvernement belge. L''étude commence au début des années 1980, quand l''idée de Frati intéresse plusieurs acteurs belges, qui forment Promavia. En 1983, un consortium d''industriels et d''institutions financières belges mène l''étude de marché. L''appareil est vu d''abord comme le remplaçant du **SIAI-Marchetti SF.260**, la Force aérienne belge étant un client possible.\n\n## Conception\nDérivé des entraîneurs légers de Frati, le **F.5 Trento** et le **F.400 Cobra**, le Jet Squalus est un monoplan à aile basse cantilever. Ses deux sièges côte à côte, éjectables (Martin-Baker), sont couverts par une verrière monobloc. Un seul turbofan Garrett TFE109 de 5,92 kN, alimenté par des entrées au-dessus des emplantures d''aile, lui donne 519 km/h ; quatre points d''emport permettent d''accrocher armements ou réservoirs. Outre l''entraînement, on lui prévoit la surveillance maritime, le remorquage de cibles et, en version bimoteur, l''attaque légère.\n\n## Essais\nLe premier prototype, I-SQAL, vole le 30 avril 1987. Évalué à la mi-1988 par la Force aérienne belge, il ne débouche sur aucune commande ; il est exposé à Farnborough en septembre 1988. Promavia vise le programme américain JPATS avec l''ATTA 3000, s''associe à Mikoyan (d''où le nom MiG-ATTA) et prévoit un moteur Williams-Rolls FJ44 quand le soutien au moteur d''origine disparaît avec l''abandon du Fairchild T-46 en 1986.\n\n## Place dans l''histoire\nLes accords annoncés avec Sabena et OGMA (100 appareils, en 1989) puis avec la province canadienne du Saskatchewan (1991) n''aboutissent pas. Seul le premier prototype a volé ; un deuxième a été construit sans jamais voler, un troisième a été commencé. Le premier appareil a été signalé en dernier lieu remisé dans un hangar de Foothills Regional Airport, en Alberta (Canada).',
    E'## Genesis\nThe **Promavia F.1300 Jet Squalus** is a two-seat jet designed by the Italian engineer **Stelio Frati** and produced in Belgium by **Promavia**, with the support of the Belgian government. Development began in the early 1980s, when Frati''s concept drew the interest of several Belgian parties, who formed Promavia. In 1983 a consortium of Belgian industrial and financial institutions carried out market research. The aircraft was first seen as a replacement for the **SIAI-Marchetti SF.260**, with the Belgian Air Force as a possible customer.\n\n## Design\nDerived from Frati''s lightweight trainers, the **F.5 Trento** and the **F.400 Cobra**, the Jet Squalus is a cantilever low-wing monoplane. Its two side-by-side ejection seats (Martin-Baker) sit under a one-piece canopy. A single 5.92 kN Garrett TFE109 turbofan, fed by intakes above the wing roots, gives it 519 km/h; four hardpoints can carry weapons or fuel tanks. Besides training, it was intended for maritime surveillance, target towing and, in a twin-engine version, light attack.\n\n## Testing\nThe first prototype, I-SQAL, flew on 30 April 1987. Evaluated by the Belgian Air Force in mid-1988, it led to no order; it was shown at Farnborough in September 1988. Promavia aimed at the American JPATS programme with the ATTA 3000, teamed up with Mikoyan (hence the name MiG-ATTA) and planned a Williams-Rolls FJ44 engine when support for the original engine vanished with the demise of the Fairchild T-46 in 1986.\n\n## Place in history\nThe agreements announced with Sabena and OGMA (100 aircraft, in 1989), then with the Canadian province of Saskatchewan (1991), came to nothing. Only the first prototype ever flew; a second was built but never flew, and a third was started. The first aircraft was last reported stored in a hangar at Foothills Regional Airport, Alberta, Canada.',
    (SELECT id FROM countries WHERE code = 'BEL'),
    NULL,
    '1987-04-30',
    NULL,
    519,
    1850,
    (SELECT id FROM manufacturer WHERE code = 'PROM'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Promavia Jet Squalus'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Promavia Jet Squalus'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Promavia Jet Squalus'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.36,
  wingspan          = 9.04,
  height            = 3.6,
  wing_area         = 13.58,
  empty_weight      = 1300,
  mtow              = 2400,
  service_ceiling   = 11275,
  climb_rate        = 13,
  g_limit_pos       = 7,
  g_limit_neg       = -3.5,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Garrett TFE109-1 (5,92 kN)',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 5.92,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **F.1300 NGT** : version de base d''entraîneur à réaction\n- **ATTA 3000** : version proposée au programme américain JPATS, monomoteur ou bimoteur\n- **ARA 3600** : projet d''attaque et de reconnaissance à deux TFE109-3\n- **F.1300 AWS** : projets de surveillance maritime, reconnaissance, entraînement à l''armement et remorquage de cibles',
  variants_en       = E'- **F.1300 NGT**: baseline jet trainer version\n- **ATTA 3000**: version proposed for the American JPATS programme, single- or twin-engine\n- **ARA 3600**: attack and reconnaissance project with two TFE109-3 engines\n- **F.1300 AWS**: maritime surveillance, reconnaissance, weapons training and target towing projects',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Promavia_Jet_Squalus',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Promavia Jet Squalus';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Promavia Jet Squalus';
