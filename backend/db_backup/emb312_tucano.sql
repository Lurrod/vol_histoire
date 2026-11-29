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
    'Embraer EMB-312 Tucano',
    'Embraer EMB-312 Tucano',
    'Embraer EMB-312 Tucano (Força Aérea Brasileira — T-27)',
    'Embraer EMB-312 Tucano (Brazilian Air Force — T-27)',
    'Avion d’entraînement à turbopropulseur de l’armée de l’air brésilienne, qui le désigne T-27',
    'Turboprop trainer of the Brazilian Air Force, which designates it the T-27',
    '/assets/airplanes/emb-312-tucano.jpg',
    'L''EMB-312 Tucano est un avion d''entraînement monoturbine à hélice biplace tandem conçu par Embraer, premier véritable succès commercial international brésilien. Adopté par la Força Aérea Brasileira sous la désignation T-27, il a été exporté à 14 pays et produit à 664 exemplaires entre 1983 et 1996. Sa conception moderne (cockpit jet-like, siège éjectable, 45° visibilité pilote arrière) a redéfini le standard de l''entraînement militaire à hélice. Le Royaume-Uni et Égypte l''ont produit sous licence (Short Tucano T.Mk 1 pour la RAF). Base technique du Super Tucano.',
    'The EMB-312 Tucano is a single-turboprop tandem two-seat trainer designed by Embraer, Brazil''s first true international commercial success. Adopted by the Brazilian Air Force under the T-27 designation, it was exported to 14 countries and built in 664 examples between 1983 and 1996. Its modern design (jet-like cockpit, ejection seat, 45° rear pilot visibility) redefined the propeller military training standard. The United Kingdom and Egypt produced it under licence (Short Tucano T.Mk 1 for the RAF). Technical basis for the Super Tucano.',
    (SELECT id FROM countries WHERE code = 'BRA'),
    '1978-01-01',
    '1980-08-16',
    '1983-09-29',
    458.0,
    1916.0,
    (SELECT id FROM manufacturer WHERE code = 'EMB'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM tech WHERE name = 'Aile droite à faible allongement')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM armement WHERE name = 'Bombe lisse 250 kg')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM armement WHERE name = 'SNEB 68 mm'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 9.86, wingspan = 11.14, height = 3.40, wing_area = 19.40,
  empty_weight = 1810, mtow = 3175, service_ceiling = 9145, climb_rate = 11,
  combat_radius = 556, crew = 2, g_limit_pos = 6.0, g_limit_neg = -3.0,
  engine_name = 'Pratt & Whitney Canada PT6A-25C', engine_count = 1,
  engine_type = 'Turbopropulseur', engine_type_en = 'Turboprop',
  thrust_dry = NULL, thrust_wet = NULL,
  production_start = 1980, production_end = 1996, units_built = 664,
  operators_count = 14,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Embraer_EMB_312_Tucano',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Embraer_EMB_312_Tucano'
WHERE name = 'Embraer EMB-312 Tucano';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 3500000, unit_cost_year = 1990,
  manufacturer_page = 'https://www.embraer.com/',
  variants    = E'- **EMB-312 Tucano** : version initiale d''entraînement, désignation FAB **T-27**\n- **Shorts Tucano T.Mk 1** : version RAF produite sous licence à Belfast (130 appareils)\n- **EMB-312F** : version pour l''Armée de l''air française (50 appareils, 1993-2005)\n- Exporté à 14 pays : France, Royaume-Uni, Argentine, Égypte, Iran, Irak, Pérou, Colombie, Honduras, Mauritanie, Paraguay, Venezuela, Angola, Burkina Faso',
  variants_en = E'- **EMB-312 Tucano** : initial training variant, FAB **T-27** designation\n- **Shorts Tucano T.Mk 1** : RAF variant licence-built at Belfast (130 aircraft)\n- **EMB-312F** : French Air Force variant (50 aircraft, 1993-2005)\n- Exported to 14 countries: France, United Kingdom, Argentina, Egypt, Iran, Iraq, Peru, Colombia, Honduras, Mauritania, Paraguay, Venezuela, Angola, Burkina Faso'
WHERE name = 'Embraer EMB-312 Tucano';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nEn 1977, la **Força Aérea Brasileira** veut remplacer ses Cessna **T-37** par un avion d''école moins coûteux à l''heure de vol, qui se pilote pourtant comme un jet et dispose de sièges éjectables. En janvier 1978, l''équipe d''**Embraer** dirigée par **Guido Pessotti**, où travaille l''ingénieur **Joseph Kovács**, reprend un projet antérieur, l''EMB-311, pour en tirer l''EMB-312. Le contrat de développement, signé le 6 décembre 1978, porte sur deux prototypes et deux cellules d''essais de fatigue.\n\n## Conception\nLe Tucano associe un turbopropulseur **Pratt & Whitney Canada PT6A-25C** à une cabine en tandem dont la place arrière est surélevée, chaque élève disposant d''un siège éjectable Martin-Baker. L''instructeur voit ainsi par-dessus son élève, et la disposition reproduit celle des biplaces à réaction sur lesquels les cadets passeront ensuite.\n\n## Essais\nLe premier prototype, matricule FAB 1300, vole le 16 août 1980. Le second, parti le 10 décembre suivant, est perdu en août 1982 après avoir dépassé sa vitesse limite en piqué. Le nom de Tucano avait été approuvé le 23 octobre 1981.\n\n## Carrière opérationnelle\nLa FAB commande 118 **T-27** en 1980, avec cinquante options, et reçoit les premiers le 29 septembre 1983 ; les options levées ensuite portent le total à 168. Les premiers exemplaires vont à l''**Esquadrilha da Fumaça**, la patrouille acrobatique de la FAB, qui donne sa première démonstration sur T-27 en décembre 1983 et le garde jusqu''à son passage à l''A-29 Super Tucano, entre fin 2012 et mai 2013 selon les sources. À l''**Academia da Força Aérea** de Pirassununga, le T-27 devient l''avion de la dernière année de formation : les cadets y passent après le Neiva Universal.\n\nLa version armée **AT-27** surveille l''Amazonie et intercepte les vols illicites, en liaison avec le réseau de surveillance **SIVAM**. En février 1991, pendant l''opération *Traíra*, six Tucano appuient la riposte brésilienne contre une quarantaine de guérilleros des **FARC** qui s''étaient emparés d''un détachement de l''armée sur le rio Traíra. La Fuerza Aérea Colombiana commande elle-même quatorze AT-27 en 1992 et les engage contre les FARC pendant le **conflit armé colombien**, notamment lors de l''opération *Delta* en 2002.\n\n## Place dans l''histoire\nLe 23 octobre 2020, le parc de maintenance de Lagoa Santa fait voler le premier **T-27M** modernisé, doté de nouveaux systèmes de navigation et de référence d''attitude ; les cadets de Pirassununga s''entraînent ensuite sur cette version, présentée en 2026 comme le principal avion d''entraînement avancé de la FAB. Le Tucano a servi de point de départ à l''**EMB-314 Super Tucano**, plus lourd et plus puissant, qui l''a remplacé dans la patrouille acrobatique et l''attaque légère.',
  description_en = E'## Genesis\nIn 1977 the **Força Aérea Brasileira** wanted to replace its Cessna **T-37s** with a trainer that would be cheaper per flight hour yet handle like a jet and carry ejection seats. In January 1978 an **Embraer** team led by **Guido Pessotti**, which included the engineer **Joseph Kovács**, reworked an earlier design, the EMB-311, into the EMB-312. The development contract, signed on 6 December 1978, covered two prototypes and two fatigue-test airframes.\n\n## Design\nThe Tucano paired a **Pratt & Whitney Canada PT6A-25C** turboprop with a tandem cockpit whose rear seat was raised, each occupant sitting on a Martin-Baker ejection seat. The instructor could see over the student, and the layout matched that of the two-seat jets the cadets would move on to.\n\n## Testing\nThe first prototype, FAB serial 1300, flew on 16 August 1980. The second, which first flew on 10 December that year, was lost in August 1982 after exceeding its maximum diving speed. The name Tucano had been approved on 23 October 1981.\n\n## Operational career\nThe FAB ordered 118 **T-27s** in 1980 with fifty options and received the first on 29 September 1983; options taken up later brought the total to 168. The first aircraft went to the **Esquadrilha da Fumaça**, the FAB display team, which gave its first T-27 show in December 1983 and kept the type until it moved to the A-29 Super Tucano, between late 2012 and May 2013 depending on the source. At the **Academia da Força Aérea** in Pirassununga the T-27 became the aircraft of the final year of pilot training, after the Neiva Universal.\n\nThe armed **AT-27** patrolled the Amazon and intercepted illicit flights, working with the **SIVAM** surveillance network. In February 1991, during Operation *Traíra*, six Tucanos supported the Brazilian response against some forty **FARC** guerrillas who had seized an army detachment on the Traíra river. The Colombian Air Force itself ordered fourteen AT-27s in 1992 and flew them against the FARC in the **Colombian conflict**, notably during Operation *Delta* in 2002.\n\n## Place in history\nOn 23 October 2020 the Lagoa Santa maintenance depot flew the first upgraded **T-27M**, fitted with new navigation and attitude reference systems; Pirassununga cadets then began training on this version, described in 2026 as the FAB''s main advanced trainer. The Tucano was the starting point for the heavier and more powerful **EMB-314 Super Tucano**, which replaced it with the display team and in light attack.'
WHERE name = 'Embraer EMB-312 Tucano';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Embraer EMB-312 Tucano';
