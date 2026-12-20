-- Lockheed L-1249A (R7V-2 / YC-121F)
--
-- Photo : Lockheed R7V-2 turboprop Connie in flight c1953.jpeg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Lockheed_R7V-2_turboprop_Connie_in_flight_c1953.jpeg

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
    'Lockheed L-1249 Super Constellation',
    'Lockheed L-1249 Super Constellation',
    'Lockheed L-1249A (R7V-2 / YC-121F)',
    'Lockheed L-1249A (R7V-2 / YC-121F)',
    'Le Constellation à turbopropulseurs, transport le plus rapide du monde en 1954, mais resté à quatre exemplaires',
    'The turboprop Constellation, the fastest transport in the world in 1954, but built in only four examples',
    '/assets/airplanes/lockheed-l1249.jpg',
    E'## Genèse\nEn août 1950, la Navy américaine commande onze transports militaires dérivés du **Lockheed L-1049**, les R7O-1, rebaptisés R7V-1. En novembre 1951, **Lockheed** propose d''en tirer une version à turbine, le **L-1249A**. En 1954, deux R7V-1 sont retirés de la chaîne de montage pour devenir les prototypes de cette version, désignés **R7V-2**. L''US Air Force, intéressée dès 1953, en fait convertir deux autres en 1955 sous le nom de **YC-121F**.\n\n## Conception\nPour recevoir quatre turbopropulseurs **Pratt & Whitney YT34** de 5 500 ch à la place des moteurs à pistons Wright R-3350, la cellule est renforcée : train, fuselage et voilure. L''envergure passe de 37 à 35,8 m, et des réservoirs de bout d''aile portent la capacité de carburant à 27 900 litres. Le R7V-2 vole le 1er septembre 1954 et atteint 663 km/h, ce qui en fait alors le transport le plus rapide du monde ; il est livré à la Navy le 10 septembre. Le YC-121F, identique, vole le 5 avril 1955 et transporte jusqu''à 106 passagers ou 73 civières.\n\n## Carrière opérationnelle\nLes R7V-2 de la Navy servent en évaluation. Les YC-121F sont livrés à partir de juillet 1955 à l''escadron d''essais du 1700th Air Transport Group du Military Air Transport Service, à Kelly (Texas), aux côtés des YC-97J et YC-124B, eux aussi équipés de turbopropulseurs T34. Après de brefs essais, ils assurent des vols de transport réguliers. Le pilote d''essai Roy Wimmer atteint 771 km/h lors d''un piqué à 20 degrés, et le 25 janvier 1957 un YC-121F relie Long Beach à la base d''Andrews en 4 h 43, record transcontinental pour un avion à hélices.\n\n## Place dans l''histoire\nQuatre exemplaires seulement sont construits : le T34 se révèle complexe et ne sera employé en série que sur les 50 **C-133 Cargomaster**. Une version civile, le L-1249B, qui aurait relié Londres à New York en neuf heures, ne trouve pas preneur, les compagnies restant fidèles aux moteurs à pistons. En fin de carrière, les cellules servent à fabriquer des L-1049 civils : les deux fuselages de YC-121F sont greffés sur des voilures de L-1049G pour donner deux L-1049H de la Flying Tiger Line. Un R7V-2 a aussi testé les Allison 501D du futur **Electra**, ce qui lui a valu le surnom de « Elation ».',
    E'## Genesis\nIn August 1950 the US Navy ordered eleven military transports derived from the **Lockheed L-1049**, the R7O-1, later redesignated R7V-1. In November 1951 **Lockheed** proposed a turbine-powered version, the **L-1249A**. In 1954 two R7V-1s were pulled off the production line to become the prototypes of this version, designated **R7V-2**. The US Air Force, interested since 1953, had two more converted in 1955 as the **YC-121F**.\n\n## Design\nTo take four 5,500 hp **Pratt & Whitney YT34** turboprops in place of the Wright R-3350 piston engines, the airframe was strengthened: undercarriage, fuselage and wings. The span was cut from 37 to 35.8 m, and wingtip tanks raised fuel capacity to 27,900 litres. The R7V-2 first flew on 1 September 1954 and reached 663 km/h, making it the fastest transport aircraft in the world at the time; it was delivered to the Navy on 10 September. The identical YC-121F flew on 5 April 1955 and could carry up to 106 passengers or 73 stretchers.\n\n## Operational career\nThe Navy''s R7V-2s served in evaluation. The YC-121Fs were delivered from July 1955 to the test squadron of the 1700th Air Transport Group of the Military Air Transport Service, at Kelly Air Force Base, Texas, alongside the YC-97J and YC-124B, also fitted with T34 turboprops. After brief testing they flew regular transport missions. Test pilot Roy Wimmer reached 771 km/h in a 20-degree dive, and on 25 January 1957 a YC-121F flew from Long Beach to Andrews Air Force Base in 4 hours 43 minutes, a transcontinental record for a propeller aircraft.\n\n## Place in history\nOnly four aircraft were built: the T34 proved complex and was used in series only on the 50 **C-133 Cargomasters**. A civil version, the L-1249B, which would have flown London to New York in nine hours, found no buyer, as airlines stayed loyal to piston engines. At the end of their careers the airframes were used to build civil L-1049s: the two YC-121F fuselages were joined to the wings of L-1049Gs to make two L-1049Hs for the Flying Tiger Line. One R7V-2 also tested the Allison 501Ds for the future **Electra**, earning it the nickname ''Elation''.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1951-11-01',
    '1954-09-01',
    '1954-09-10',
    771,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed L-1249 Super Constellation'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed L-1249 Super Constellation'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 35.41,
  wingspan          = 35.84,
  height            = 7.77,
  wing_area         = 150.0,
  empty_weight      = 23133,
  mtow              = 61689,
  service_ceiling   = 10028,
  climb_rate        = 11.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 4,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney T34-P-6 (5 531 ch)',
  engine_count      = 4,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1954,
  production_end    = 1955,
  units_built       = 4,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **R7V-2** (L-1249A) : deux prototypes de la Navy, turbopropulseurs Pratt & Whitney YT34-P-12A\n- **YC-121F** : deux appareils de l''US Air Force, turbopropulseurs T34-P-6, 87 à 106 passagers ou 73 civières\n- **L-1249B** : projet d''avion de ligne, jamais construit\n- **L-1049H** : deux cargos civils obtenus à partir des fuselages des YC-121F',
  variants_en       = E'- **R7V-2** (L-1249A): two US Navy prototypes, Pratt & Whitney YT34-P-12A turboprops\n- **YC-121F**: two US Air Force aircraft, T34-P-6 turboprops, 87 to 106 passengers or 73 stretchers\n- **L-1249B**: airliner project, never built\n- **L-1049H**: two civil freighters made from the YC-121F fuselages',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_L-1249_Super_Constellation',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Lockheed L-1249 Super Constellation';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed L-1249 Super Constellation';
