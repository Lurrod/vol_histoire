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
    'Mitsubishi F-15J',
    'Mitsubishi F-15J',
    'Mitsubishi F-15J Eagle (Japan Air Self-Defense Force)',
    'Mitsubishi F-15J Eagle (Japan Air Self-Defense Force)',
    'Version japonaise du F-15C Eagle, construite sous licence par Mitsubishi',
    'Japanese version of the F-15C Eagle, licence-built by Mitsubishi',
    '/assets/airplanes/mitsubishi-f15j.jpg',
    'Le Mitsubishi F-15J est la version japonaise du McDonnell Douglas F-15C Eagle construite sous licence par Mitsubishi entre 1981 et 1999 (213 appareils). Épine dorsale de la supériorité aérienne nippone, stationné sur l''ensemble de l''archipel face à la Russie, la Chine et la Corée du Nord. Modernisé au standard MSIP II (AN/APG-63(V)1 AESA, AIM-120 AMRAAM, IRST) puis JSI (Japanese Super Interceptor — AN/APG-82(V)1, EPAWSS, intégration AIM-260) à partir de 2020 sur 98 appareils, prévu en service jusqu''en 2045+.',
    'The Mitsubishi F-15J is the Japanese version of the McDonnell Douglas F-15C Eagle licence-built by Mitsubishi between 1981 and 1999 (213 aircraft). Backbone of Japanese air superiority, based across the entire archipelago facing Russia, China and North Korea. Upgraded to the MSIP II standard (AN/APG-63(V)1 AESA, AIM-120 AMRAAM, IRST) then JSI (Japanese Super Interceptor — AN/APG-82(V)1, EPAWSS, AIM-260 integration) from 2020 on 98 aircraft, expected in service until 2045+.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    '1978-01-01',
    '1980-06-04',
    '1981-12-01',
    2655.0,
    3500.0,
    (SELECT id FROM manufacturer WHERE code = 'MHI'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM tech WHERE name = 'Radar AN/APG-63')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'JM61A1')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'AIM-7 Sparrow')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'AAM-3')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'AAM-4')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM armement WHERE name = 'AAM-5'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM wars WHERE name = 'Guerre froide'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 19.43, wingspan = 13.05, height = 5.63, wing_area = 56.50,
  empty_weight = 12700, mtow = 30845, service_ceiling = 20000, climb_rate = 315,
  combat_radius = 1967, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'IHI F100-IHI-100 / -220 (licence Pratt & Whitney F100)', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 65.3, thrust_wet = 105.7,
  production_start = 1981, production_end = 1999, units_built = 213,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/McDonnell_Douglas_F-15_Eagle',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Mitsubishi_F-15J'
WHERE name = 'Mitsubishi F-15J';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 100000000, unit_cost_year = 1985,
  manufacturer_page = 'https://www.mhi.com/',
  variants    = E'- **F-15J** : monoplace construit sous licence Mitsubishi (139 appareils, 1981-1999)\n- **F-15DJ** : biplace d''entraînement (48 appareils)\n- **F-15J MSIP II** : upgrade radar APG-63(V)1 AESA, AIM-120 AMRAAM, IRST (1997-2010, ~90 appareils)\n- **F-15JSI (Japanese Super Interceptor)** : upgrade ultime — radar APG-82(V)1, EPAWSS, intégration AIM-260 JATM (98 appareils, 2020-2030)\n- 7 escadrons opérationnels + 1 escadron d''entraînement',
  variants_en = E'- **F-15J** : licence-built single-seat by Mitsubishi (139 aircraft, 1981-1999)\n- **F-15DJ** : two-seat trainer (48 aircraft)\n- **F-15J MSIP II** : APG-63(V)1 AESA radar, AIM-120 AMRAAM, IRST upgrade (1997-2010, ~90 aircraft)\n- **F-15JSI (Japanese Super Interceptor)** : ultimate upgrade — APG-82(V)1 radar, EPAWSS, AIM-260 JATM integration (98 aircraft, 2020-2030)\n- 7 operational squadrons + 1 training squadron'
WHERE name = 'Mitsubishi F-15J';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nEn 1975, l''Agence de défense japonaise évalue treize candidats pour remplacer ses F-104J puis ses F-4EJ. Le F-15 l''emporte en décembre de la même année, et **Mitsubishi Heavy Industries** devient en avril 1978 le maître d''œuvre de sa production sous licence.\n\n## Conception\nLe F-15J reprend la cellule du F-15C américain, avec des réacteurs F100 construits sous licence par **IHI** et des équipements japonais, dont le détecteur d''alerte radar. McDonnell Douglas construit les deux premiers monoplaces et douze biplaces F-15DJ à Saint-Louis ; huit autres monoplaces arrivent en grands sous-ensembles et sont assemblés à Komaki, le premier volant le 26 août 1981. Mitsubishi fabrique ensuite le reste de la série. À partir de 1987, la flotte passe au standard modernisé MSIP.\n\n## Carrière opérationnelle\nIntroduit le 7 décembre 1981, le F-15J équipe d''abord le 202e escadron de Nyutabaru, transformé en unité d''instruction. Pendant la **guerre froide**, il remplace en mars 1984 le F-104J au 203e escadron de Chitose, base qui fait face, par-delà le détroit de La Pérouse, à la base de chasse soviétique de Sakhaline. Il arme ensuite deux escadrons à Chitose, deux à Komatsu, un à Nyutabaru et deux à Naha, à Okinawa.\n\nAprès la guerre froide, la pression vient de Chine autant que de Russie. Pendant l''exercice budgétaire 2016, les chasseurs de la JASDF, dont les escadrons de F-15J forment la majorité, décollent 1 168 fois sur alerte, du jamais vu depuis 1958 selon la Brookings Institution.\n\n## Place dans l''histoire\nLe Japon a reçu 213 F-15J et F-15DJ, 165 monoplaces et 48 biplaces selon la plupart des décomptes. En octobre 2019, Washington autorise la modernisation de 98 F-15J au standard **JSI** (*Japan Super Interceptor*), avec le radar AN/APG-82 et la guerre électronique EPAWSS ; Tokyo en finance 68 en 2022, et selon Janes les vingt premiers ne seront déployés qu''au cours de l''exercice 2029.',
  description_en = E'## Genesis\nIn 1975 the Japan Defense Agency evaluated thirteen candidates to replace its F-104Js and, later, its F-4EJs. The F-15 won in December that year, and in April 1978 **Mitsubishi Heavy Industries** became prime contractor for its licence production.\n\n## Design\nThe F-15J used the airframe of the American F-15C, with F100 engines licence-built by **IHI** and Japanese equipment, including the radar warning receiver. McDonnell Douglas built the first two single-seaters and twelve F-15DJ two-seaters in St. Louis; eight more single-seaters were shipped in major sections and assembled at Komaki, the first flying on 26 August 1981. Mitsubishi then built the rest of the run. From 1987 the fleet was brought up to the improved MSIP standard.\n\n## Operational career\nIntroduced on 7 December 1981, the F-15J first equipped the 202nd Squadron at Nyutabaru, which became the training unit. During the **Cold War** it replaced the F-104J in March 1984 with the 203rd Squadron at Chitose, which faces the Soviet fighter base on Sakhalin across the La Pérouse Strait. It went on to equip two squadrons at Chitose, two at Komatsu, one at Nyutabaru and two at Naha, on Okinawa.\n\nAfter the Cold War, the pressure came from China as much as Russia. In fiscal 2016 JASDF fighters, most of them in F-15J squadrons, scrambled 1,168 times, the highest figure since 1958 according to the Brookings Institution.\n\n## Place in history\nJapan received 213 F-15Js and F-15DJs, 165 single-seaters and 48 two-seaters by most counts. In October 2019 Washington approved upgrading 98 F-15Js to the **JSI** (*Japan Super Interceptor*) standard, with the AN/APG-82 radar and EPAWSS electronic warfare; Tokyo funded 68 in 2022, and according to Janes the first twenty will not be fielded until fiscal 2029.'
WHERE name = 'Mitsubishi F-15J';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Mitsubishi F-15J';
