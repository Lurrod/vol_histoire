-- Grumman C-1 Trader
--
-- Photo : Grumman C-1 landing aboard USS Kitty Hawk.jpg
--   licence Public domain — PH1 D. JOHNSON
--   https://commons.wikimedia.org/wiki/File:Grumman_C-1_landing_aboard_USS_Kitty_Hawk.jpg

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
    'Grumman C-1 Trader',
    'Grumman C-1 Trader',
    'Grumman C-1 Trader',
    'Grumman C-1 Trader',
    'Le Tracker devenu navette des porte-avions, avec neuf passagers et le courrier de la flotte',
    'The Tracker turned carrier shuttle, carrying nine passengers and the fleet''s mail',
    '/assets/airplanes/c1-trader.jpg',
    E'## Genèse\nLe C-1 Trader dérive du **S-2 Tracker**, bimoteur à aile haute de lutte anti-sous-marine que Grumman développe sous la référence G-89 et qui vole le 4 décembre 1952 sous la désignation XS2F-1. Parmi les trois grandes variantes qui en naissent dans les années 1950, l''une répond à un besoin moins visible mais vital : ravitailler les porte-avions au large en passagers, en courrier et en fret. Baptisé d''abord **TF-1**, le T rappelant son rôle secondaire d''entraînement, il effectue son premier vol le 19 janvier 1955 et entre en service en 1956. Il devient C-1A lors de la refonte des désignations américaines de 1962.\n\n## Conception\nLe Trader reprend l''aile haute du Tracker et ses deux moteurs en étoile **Wright R-1820 Cyclone**, ici des R-1820-82WA de 1 525 ch entraînant des hélices tripales à pas réversible. Son fuselage élargi accueille neuf passagers ou 1 600 kg de fret, derrière un équipage de trois hommes. Avec 450 km/h en pointe et 1 790 km d''autonomie, il assure la liaison entre les bases à terre et les porte-avions en mer, une mission que l''US Navy appelle *carrier onboard delivery* (COD). Quatre exemplaires sont transformés en avions de contre-mesures électroniques TF-1Q, devenus EC-1A.\n\n## Carrière opérationnelle\nPendant la **guerre du Vietnam**, dans les années 1960 et 1970, les C-1 Trader acheminent courrier et ravitaillement vers les porte-avions déployés dans le Pacifique ; ils servent aussi à entraîner les pilotes aux opérations embarquées par tous les temps. En 1956, l''unité d''essais n° 1 du Corps des Marines teste le TF-1 pour infiltrer des équipes de reconnaissance : le 9 juillet, des Marines sautent pour la première fois d''un TF-1, et moins de trois semaines plus tard, quatre parachutistes partis de l''USS **Bennington**, à 110 km au large, sautent sur une zone désertique près d''El Centro, à 160 km dans les terres. Le dernier C-1 quitte l''US Navy en 1988.\n\n## Place dans l''histoire\nConstruit à 87 exemplaires, le Trader a été l''avant-dernier avion à moteurs en étoile des forces armées américaines, retiré deux ans avant le **Convair C-131**. Sa mission est reprise par le **C-2 Greyhound**, version de transport du Hawkeye. En 2010, une dizaine volaient encore aux mains de collectionneurs. La marine brésilienne a voulu en faire des KC-2 Turbo Trader de transport et de ravitaillement en vol pour son porte-avions São Paulo : signé en 2011, le contrat a été annulé en 2023 sans qu''aucun avion soit livré.',
    E'## Genesis\nThe C-1 Trader derives from the **S-2 Tracker**, a high-wing twin-engined anti-submarine aircraft that Grumman developed as the G-89 and which first flew on 4 December 1952 as the XS2F-1. Of the three main variants it spawned in the 1950s, one met a less visible but vital need: supplying carriers at sea with passengers, mail and cargo. Initially named **TF-1**, the T reflecting its secondary training role, it first flew on 19 January 1955 and entered service in 1956. It became the C-1A in the 1962 overhaul of US designations.\n\n## Design\nThe Trader kept the Tracker''s high wing and its two **Wright R-1820 Cyclone** radials, here 1,525 hp R-1820-82WAs driving three-bladed reversible-pitch propellers. Its enlarged fuselage carried nine passengers or 1,600 kg of cargo, behind a crew of three. With a top speed of 450 km/h and a range of 1,790 km, it linked shore bases with carriers at sea, a mission the US Navy calls carrier onboard delivery (COD). Four were converted into TF-1Q electronic countermeasures aircraft, later designated EC-1A.\n\n## Operational career\nDuring the **Vietnam War**, in the 1960s and 1970s, C-1 Traders carried mail and supplies to carriers on station in the Pacific; they also trained pilots for all-weather carrier operations. In 1956 the Marine Corps Test Unit No. 1 tried the TF-1 as a way of inserting reconnaissance teams: on 9 July Marines parachuted from a TF-1 for the first time, and less than three weeks later four parachutists launched from USS **Bennington**, 110 km out at sea, jumped onto a desert drop zone near El Centro, 160 km inland. The last C-1 left US Navy service in 1988.\n\n## Place in history\nWith 87 built, the Trader was the second-to-last radial-engined aircraft in US military service, retired two years before the **Convair C-131**. Its mission passed to the **C-2 Greyhound**, the transport version of the Hawkeye. In 2010 about ten were still flying in private hands. The Brazilian Navy sought to turn some into KC-2 Turbo Traders for transport and aerial refuelling aboard its carrier São Paulo: signed in 2011, the contract was cancelled in 2023 with no aircraft delivered.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1955-01-19',
    '1956-01-01',
    450,
    1790,
    (SELECT id FROM manufacturer WHERE code = 'GRU'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Grumman C-1 Trader'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Grumman C-1 Trader'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Grumman C-1 Trader'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Grumman C-1 Trader'), (SELECT id FROM wars WHERE name = 'Guerre du Vietnam'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.8,
  wingspan          = 21.23,
  height            = 4.97,
  wing_area         = 45.1,
  empty_weight      = 7544,
  mtow              = 11158,
  service_ceiling   = 7600,
  climb_rate        = 10,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Wright R-1820-82WA Cyclone (1 525 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 87,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **TF-1 / C-1A** : transport embarqué à neuf passagers, 87 construits, redésigné C-1A en 1962\n- **TF-1Q / EC-1A** : contre-mesures électroniques, quatre conversions\n- **TF-1W** : projet de guet aérien avancé, développé en WF-2 Tracer\n- **KC-2 Turbo Trader** : modernisation brésilienne pour le transport et le ravitaillement en vol, annulée en 2023\n- **G-101 / G-104** : projets d''avion de ligne de 10 à 12 places et de ravitailleur',
  variants_en       = E'- **TF-1 / C-1A**: nine-passenger carrier onboard delivery aircraft, 87 built, redesignated C-1A in 1962\n- **TF-1Q / EC-1A**: electronic countermeasures, four conversions\n- **TF-1W**: airborne early warning project, developed into the WF-2 Tracer\n- **KC-2 Turbo Trader**: Brazilian upgrade for transport and aerial refuelling, cancelled in 2023\n- **G-101 / G-104**: proposed 10-12 seat airliner and tanker variants',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Grumman_C-1_Trader',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Grumman_C-1_Trader',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'PH1 D. Johnson, U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Grumman C-1 Trader';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Grumman C-1 Trader';
