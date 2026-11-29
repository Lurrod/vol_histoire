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
    'Mitsubishi F-2',
    'Mitsubishi F-2',
    'Mitsubishi F-2A/B (Japan Air Self-Defense Force)',
    'Mitsubishi F-2A/B (Japan Air Self-Defense Force)',
    'Chasseur multirôle japonais dérivé du F-16, optimisé pour l''attaque antinavire',
    'Japanese multirole fighter derived from the F-16, optimised for anti-ship attack',
    '/assets/airplanes/mitsubishi-f2.jpg',
    'Le Mitsubishi F-2 est un chasseur multirôle de 4e génération développé conjointement par Mitsubishi et Lockheed Martin comme dérivé agrandi du F-16. Il adopte une aile composite élargie (25 %), un nez plus large pour le radar japonais J/APG-1 à antenne active (premier AESA aéroporté mondial en série), un train d''atterrissage renforcé et des structures composites co-cured (première application opérationnelle). Optimisé pour l''attaque antinavire avec jusqu''à 4 missiles ASM-2, il remplace le F-1. 94 appareils produits de 2000 à 2011. Modernisation progressive avec liaison de données tactique et intégration JDAM.',
    'The Mitsubishi F-2 is a 4th-generation multirole fighter jointly developed by Mitsubishi and Lockheed Martin as an enlarged derivative of the F-16. It features a larger composite wing (25 % bigger), a wider nose for the Japanese J/APG-1 active-array radar (world''s first operational airborne AESA), reinforced landing gear and co-cured composite structures (first operational application). Optimised for anti-ship attack with up to 4 ASM-2 missiles, it replaces the F-1. 94 aircraft produced from 2000 to 2011. Progressive upgrade with tactical data link and JDAM integration.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    '1987-01-01',
    '1995-10-07',
    '2000-09-25',
    2124.0,
    4000.0,
    (SELECT id FROM manufacturer WHERE code = 'MHI'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM tech WHERE name = 'Radar J/APG-1')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'JM61A1')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'AIM-7 Sparrow')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'AAM-3')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'AAM-4')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'ASM-1')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'ASM-2')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'JDAM')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM armement WHERE name = 'ASM-3'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM missions WHERE name = 'Attaque antinavire')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), (SELECT id FROM missions WHERE name = 'Interception'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.52, wingspan = 11.13, height = 4.96, wing_area = 34.84,
  empty_weight = 9527, mtow = 22100, service_ceiling = 18000, climb_rate = 229,
  combat_radius = 833, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'IHI F110-IHI-129 (licence General Electric F110)', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 75.6, thrust_wet = 131.6,
  production_start = 1995, production_end = 2011, units_built = 94,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Mitsubishi_F-2',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Mitsubishi_F-2'
WHERE name = 'Mitsubishi F-2';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 115000000, unit_cost_year = 1995,
  manufacturer_page = 'https://www.mhi.com/',
  variants    = E'- **F-2A** : monoplace de production (62 appareils)\n- **F-2B** : biplace d''entraînement (32 appareils)\n- Cellule agrandie de 25 % par rapport au F-16 avec nez élargi pour radar J/APG-1 AESA (premier radar AESA aéroporté opérationnel mondial)\n- Modernisation 2014 : pods Link 16, JDAM, JASSM-ER, mise à niveau radar J/APG-2\n- Remplacement prévu par le F-X (GCAP) d''ici 2035',
  variants_en = E'- **F-2A** : production single-seat (62 aircraft)\n- **F-2B** : two-seat trainer (32 aircraft)\n- Airframe enlarged 25 % over the F-16 with widened nose for J/APG-1 AESA radar (world''s first operational airborne AESA radar)\n- 2014 upgrade: Link 16 pods, JDAM, JASSM-ER, J/APG-2 radar upgrade\n- Replacement planned by F-X (GCAP) by 2035'
WHERE name = 'Mitsubishi F-2';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nDès 1981, le Japon envisage de remplacer le **Mitsubishi F-1** par un chasseur de conception nationale, et une étude de faisabilité commence en 1985. Washington presse alors Tokyo de développer l''avion en commun : en octobre 1987, les gouvernements Reagan et Nakasone annoncent que le programme **FS-X** partira du **F-16**. Le protocole d''accord, signé en novembre 1988, est révisé en avril 1989 par l''administration Bush et ratifié par le Congrès en juin ; le Japon paie 60 % du développement.\n\n## Conception\nLe F-2 dérive du F-16 Block 40, avec une voilure agrandie d''environ 25 % et construite en matériaux composites, un fuselage allongé, une verrière en trois parties et dix points d''emport sous les ailes au lieu de six. Le nez, plus long et plus large, abrite le radar à antenne active **J/APG-1**, le premier radar AESA monté sur un avion de combat. L''attaque des navires est sa mission principale, avec les missiles **ASM-1** et **ASM-2**, puis l''**ASM-3**.\n\n## Essais\nLe premier prototype vole le 7 octobre 1995, mais des problèmes de structure repoussent la mise en service à 2000. Développement compris, chaque avion revient à environ quatre fois le prix d''un F-16 Block 50/52 : la commande, d''abord fixée à 141 exemplaires puis à 130, tombe en 2004 à 98 avec les quatre prototypes.\n\n## Carrière opérationnelle\nLa Force aérienne d''autodéfense reçoit 94 avions de série, le dernier le 27 septembre 2011. Le F-2 équipe le 3e escadron de chasse tactique à Hyakuri, les 6e et 8e à Tsuiki, ainsi que le 21e escadron d''entraînement à **Matsushima**. Le 11 mars 2011, le **tsunami de Tōhoku** submerge cette base : 18 F-2B sont endommagés ou détruits, 5 jugés irréparables et 13 remis en état pour environ 80 milliards de yens, travaux achevés en 2016. Sans conflit à son actif, le F-2 tient l''alerte de défense aérienne ; le 7 février 2013, des F-2 décollent après l''entrée de deux Su-27 russes dans l''espace aérien japonais près de l''île de Rishiri, incursion que Moscou dément. Le missile air-air AAM-4, le radar J/APG-2 et les bombes JDAM élargissent ensuite ses capacités.\n\n## Place dans l''histoire\nEn mars 2025, la JASDF aligne 91 F-2A/B. Son successeur est le chasseur du **Global Combat Air Programme** (GCAP), mené avec le Royaume-Uni et l''Italie, que le ministère japonais de la Défense prévoit de déployer vers 2035, date à laquelle doivent commencer les retraits du F-2.',
  description_en = E'## Genesis\nAs early as 1981 Japan considered replacing the **Mitsubishi F-1** with a fighter of its own design, and a feasibility study began in 1985. Washington then pressed Tokyo to develop the aircraft jointly: in October 1987 the Reagan and Nakasone governments announced that the **FS-X** programme would be based on the **F-16**. The memorandum of understanding signed in November 1988 was revised by the Bush administration in April 1989 and ratified by Congress in June; Japan paid 60% of development.\n\n## Design\nThe F-2 derives from the F-16 Block 40, with a wing about 25% larger and built of composites, a longer fuselage, a three-piece canopy and ten underwing hardpoints instead of six. The longer, wider nose houses the **J/APG-1** active-array radar, the first AESA radar fitted to a combat aircraft. Anti-ship strike is its main mission, with **ASM-1** and **ASM-2** missiles and later the **ASM-3**.\n\n## Testing\nThe first prototype flew on 7 October 1995, but structural problems pushed service entry back to 2000. Including development, each aircraft cost about four times as much as an F-16 Block 50/52: the order, first set at 141 and then 130, was cut in 2004 to 98 including the four prototypes.\n\n## Operational career\nThe Japan Air Self-Defense Force received 94 production aircraft, the last on 27 September 2011. The F-2 equips the 3rd Tactical Fighter Squadron at Hyakuri, the 6th and 8th at Tsuiki and the 21st training squadron at **Matsushima**. On 11 March 2011 the **Tōhoku tsunami** swept over that base: 18 F-2Bs were damaged or destroyed, 5 written off and 13 repaired for about ¥80 billion, work completed in 2016. With no war to its name, the F-2 stands air defence alert; on 7 February 2013 F-2s were scrambled after two Russian Su-27s entered Japanese airspace near Rishiri Island, an incursion Moscow denied. The AAM-4 air-to-air missile, the J/APG-2 radar and JDAM bombs later broadened its capabilities.\n\n## Place in history\nIn March 2025 the JASDF operated 91 F-2A/Bs. Its successor is the **Global Combat Air Programme** (GCAP) fighter, developed with the United Kingdom and Italy, which Japan''s Ministry of Defense plans to field around 2035, when F-2 retirements are due to begin.'
WHERE name = 'Mitsubishi F-2';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Mitsubishi F-2';
