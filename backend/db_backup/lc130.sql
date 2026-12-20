-- Lockheed LC-130 Hercules
--
-- Photo : Air Force Salutes Upstate New York.JPG
--   licence Public domain — Tech. Sgt. Gabriel Enders
--   https://commons.wikimedia.org/wiki/File:Air_Force_Salutes_Upstate_New_York.JPG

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
    'Lockheed LC-130',
    'Lockheed LC-130',
    'Lockheed LC-130 Hercules',
    'Lockheed LC-130 Hercules',
    'L''Hercules à skis qui ravitaille l''Antarctique et le Groenland depuis la fin des années 1950',
    'The ski-equipped Hercules that has supplied Antarctica and Greenland since the late 1950s',
    '/assets/airplanes/lockheed-lc130.jpg',
    E'## Genèse\nEn 1956, l''état-major de l''US Navy s''intéresse au nouveau **C-130A** pour les missions polaires, et un C-130A reçoit des skis. En janvier 1957, Lockheed fait voler un C-130A (55-0021) à skis et roues, capable d''utiliser aussi bien les pistes classiques que la neige et la glace. Le mois suivant, la Task Force Slide, à Bemidji (Minnesota), met au point les procédures sur les lacs gelés, avec des décollages assistés par fusées (RATO). À la fin de 1958, douze C-130A sont équipés de skis et de circuits hydrauliques ; devenus **C-130D**, ils rejoignent le 61st Troop Carrier Squadron et aident à construire deux stations radar de la ligne DEW sur la calotte glaciaire du Groenland.\n\n## Conception\nLe LC-130 est une version à skis rétractables du C-130, qui conserve les roues pour les pistes classiques. Il porte des emplacements pour huit fusées RATO, quatre de chaque côté du fuselage, utilisées sur neige molle, collante ou non préparée, ou quand il faut un décollage court. Les bouteilles, d''abord largables, ont reçu des fixations qui interdisent de les lâcher en vol, après plusieurs accidents survenus quand l''une d''elles s''était détachée au décollage. En 1959, les quatre premiers Hercules à skis de série sont produits pour la Navy sous la désignation UV-1L, devenue C-130BL puis **LC-130F** lors de l''harmonisation des désignations de 1962 ; en 1968, la Navy acquiert un **LC-130R**, dérivé du C-130H. La National Science Foundation, qui reprend la direction du programme antarctique au début des années 1970, achète cinq autres LC-130R, livrés trois en 1974 et deux en 1976.\n\n## Carrière opérationnelle\nLe squadron VX-6, devenu VXE-6 en 1969, exploite d''abord ces appareils. Leur mission première est de soutenir la communauté scientifique en Antarctique : fret et passagers de la station McMurdo vers les camps et les stations, dont celle du pôle Sud Amundsen-Scott. En 1999, la Navy cesse son soutien au programme antarctique, VXE-6 est dissous après quarante-quatre ans d''opérations Deep Freeze, et les appareils passent au 109th Airlift Wing de la Garde nationale aérienne de New York. Deux accidents ont eu lieu en Antarctique ; le premier, en 1971, est survenu quand deux bouteilles de fusée mal éjectées ont frappé une hélice.\n\n## Place dans l''histoire\nTous les LC-130 sont aujourd''hui exploités par la Garde nationale aérienne de New York depuis Schenectady County Airport : dix appareils au 30 septembre 2025, sept LC-130H-2 (dont trois anciens LC-130R de la Navy) et trois LC-130H-3. Le type sert ainsi les expéditions polaires américaines depuis plus de soixante ans.',
    E'## Genesis\nIn 1956 the US Navy staff took an interest in the new **C-130A** for polar missions, and a C-130A was fitted with skis. In January 1957 Lockheed flew a C-130A (55-0021) on a ski-wheel arrangement that could operate from conventional runways as well as from snow and ice. The following month Task Force Slide, at Bemidji, Minnesota, developed the procedures on frozen lakes, with rocket-assisted take-offs (RATO). By the end of 1958 twelve C-130As had been fitted with skis and hydraulics; redesignated **C-130D**, they joined the 61st Troop Carrier Squadron and helped build two DEW Line radar sites on the Greenland ice cap.\n\n## Design\nThe LC-130 is a version of the C-130 with retractable skis, keeping its wheels for conventional runways. It has provision for eight RATO rockets, four on each side of the fuselage, used on soft, sticky or unprepared snow or when a short take-off is needed. The bottles, originally jettisonable, were given mountings that prevent release in flight, after several accidents in which one detached on take-off. In 1959 the first four factory-built ski Hercules were produced for the Navy as the UV-1L, redesignated C-130BL and then **LC-130F** when designations were standardised in 1962; in 1968 the Navy bought one **LC-130R**, based on the C-130H. The National Science Foundation, which took over management of the Antarctic programme in the early 1970s, bought five more LC-130Rs, delivered three in 1974 and two in 1976.\n\n## Operational career\nSquadron VX-6, renamed VXE-6 in 1969, first operated these aircraft. Their primary mission is to support the scientific community in Antarctica: freight and passengers from McMurdo Station to field stations and camps, including the Amundsen-Scott South Pole Station. In 1999 the Navy ended its support of the Antarctic programme, VXE-6 was disbanded after forty-four years of Operation Deep Freeze, and the aircraft passed to the 109th Airlift Wing of the New York Air National Guard. There have been two crashes in Antarctica; the first, in 1971, occurred when two improperly ejected rocket bottles struck a propeller.\n\n## Place in history\nAll LC-130s are now operated by the New York Air National Guard from Schenectady County Airport: ten aircraft as of 30 September 2025, seven LC-130H-2 (three of them former Navy LC-130Rs) and three LC-130H-3. The type has thus served American polar expeditions for more than sixty years.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1956-01-01',
    '1957-01-01',
    '1959-01-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed LC-130'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Lockheed LC-130'), (SELECT id FROM tech WHERE name = 'Train d''atterrissage à skis rétractables'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed LC-130'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Allison T56 (turbopropulseur)',
  engine_count      = 4,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1959,
  production_end    = 1976,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **C-130D** : douze C-130A équipés de skis en 1958 pour la ligne DEW et l''Antarctique\n- **UV-1L / LC-130F** : quatre premiers appareils de série à skis, commandés par la Navy en 1959\n- **LC-130R** : base C-130H, un exemplaire de la Navy (1968) et cinq de la National Science Foundation (1974-1976)\n- **LC-130H-2 / H-3** : désignation de l''US Air Force depuis 1999 ; sept H-2, trois H-3',
  variants_en       = E'- **C-130D**: twelve C-130As fitted with skis in 1958 for the DEW Line and Antarctica\n- **UV-1L / LC-130F**: first four production ski aircraft, ordered by the Navy in 1959\n- **LC-130R**: C-130H basis, one Navy aircraft (1968) and five for the National Science Foundation (1974-1976)\n- **LC-130H-2 / H-3**: US Air Force designation since 1999; seven H-2, three H-3',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_LC-130_Hercules',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_LC-130',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tech. Sgt. Gabriel Enders, U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Lockheed LC-130';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed LC-130';
