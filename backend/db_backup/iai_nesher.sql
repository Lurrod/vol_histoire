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
    'IAI Nesher',
    'IAI Nesher',
    'IAI Nesher (Israeli Air Force)',
    'IAI Nesher (Israeli Air Force)',
    'Réplique israélienne clandestine du Mirage 5 français, base du programme Kfir',
    'Clandestine Israeli copy of the French Mirage 5, basis for the Kfir programme',
    '/assets/airplanes/iai-nesher.jpg',
    'L''IAI Nesher ("Aigle" en hébreu) est la copie non-licenciée israélienne du Mirage 5 Dassault produite entre 1971 et 1974 (61 exemplaires) en réponse à l''embargo français décrété par De Gaulle en 1967. Les plans auraient été obtenus par l''espion israélien Alfred Frauenknecht chez Sulzer à Winterthur (affaire célèbre de 1969). Le Nesher a été engagé lors de la Guerre du Kippour en octobre 1973 où il a remporté de nombreuses victoires aériennes. Revendu au Chili sous le nom de Dagger et d''Argentine où il a combattu lors de la Guerre des Malouines en 1982 (nom Finger).',
    'The IAI Nesher ("Eagle" in Hebrew) is the unlicensed Israeli copy of the Dassault Mirage 5 produced between 1971 and 1974 (61 examples) in response to the French embargo decreed by de Gaulle in 1967. The plans were reportedly obtained by Israeli spy Alfred Frauenknecht at Sulzer in Winterthur (famous 1969 affair). The Nesher was deployed during the Yom Kippur War in October 1973, where it scored numerous air victories. Resold to Chile under the name Dagger and to Argentina where it fought during the 1982 Falklands War (Finger name).',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1969-01-01',
    '1969-09-01',
    '1972-05-01',
    2350.0,
    2500.0,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM armement WHERE name = 'DEFA 552')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM armement WHERE name = 'Bombe lisse 500 kg')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM armement WHERE name = 'Shafrir 2'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM wars WHERE name = 'Guerre du Kippour')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'IAI Nesher'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.65, wingspan = 8.22, height = 4.50, wing_area = 35.00,
  empty_weight = 6600, mtow = 13500, service_ceiling = 17000, climb_rate = 83,
  combat_radius = 1300, crew = 1, g_limit_pos = 7.0, g_limit_neg = -3.5,
  engine_name = 'SNECMA Atar 9C (licence IAI non autorisée)', engine_count = 1,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 43.1, thrust_wet = 58.9,
  production_start = 1971, production_end = 1974, units_built = 61,
  operators_count = 3,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/IAI_Nesher',
  wikipedia_en = 'https://en.wikipedia.org/wiki/IAI_Nesher'
WHERE name = 'IAI Nesher';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 2200000, unit_cost_year = 1972,
  manufacturer_page = 'https://www.iai.co.il/',
  variants    = E'- **Nesher S** : monoplace (51 appareils)\n- **Nesher T** : biplace d''entraînement (10 appareils)\n- Exports après 1978 (sous désignation différente) :\n  - **IAI Dagger** : 35 appareils vendus à l''Argentine en 1978-1982\n  - **IAI Finger** : mise à niveau argentine par IAI 1981-1989\n  - 12 à la Force aérienne chilienne (FAC Chile)',
  variants_en = E'- **Nesher S** : single-seat (51 aircraft)\n- **Nesher T** : two-seat trainer (10 aircraft)\n- Post-1978 exports (under different designation):\n  - **IAI Dagger** : 35 aircraft sold to Argentina in 1978-1982\n  - **IAI Finger** : Argentine upgrade by IAI 1981-1989\n  - 12 to the Chilean Air Force (FAC Chile)'
WHERE name = 'IAI Nesher';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nAu lendemain de la guerre des Six Jours, en juin 1967, le général de Gaulle suspend les livraisons d''armes offensives à Israël ; l''embargo devient total en janvier 1969, après le raid israélien sur l''aéroport de Beyrouth. Il bloque les Mirage 5 commandés par Israël, dont trente déjà payés. Le pays décide alors de construire lui-même l''avion : c''est le projet **Raam**, confié à **Israel Aircraft Industries**.\n\n## Conception\nLe Nesher (« vautour » ou « aigle » en hébreu) reprend la cellule delta du Mirage 5 et son réacteur **Atar 9C**, avec des équipements israéliens et les missiles **Shafrir**. La façon dont IAI a réuni les données techniques reste discutée : selon certains auteurs, Dassault aurait discrètement fourni outillages et éléments de cellule. Pour le moteur, **Alfred Frauenknecht**, ingénieur suisse de la firme **Sulzer**, qui construisait l''Atar sous licence, a vendu à Israël des plans à partir de l''automne 1968, pour 200 000 dollars ; il est condamné en 1971 à quatre ans et demi de réclusion.\n\n## Carrière opérationnelle\nLe nom de Nesher est officialisé en novembre 1971. IAI produit 61 exemplaires jusqu''en février 1974, 51 monoplaces et 10 biplaces. Pendant la **guerre du Kippour**, l''avion sert surtout en combat aérien : dès le 6 octobre 1973, des Nesher abattent trois MiG-21 syriens au-dessus du Golan, et ses pilotes revendiquent au total plus d''une centaine de victoires. Cet emploi intensif use vite les cellules. Dans le **conflit israélo-arabe**, le Nesher n''est qu''une étape : le **Kfir**, son dérivé à moteur J79, le remplace et les survivants sont revendus.\n\nRemis en état, ils partent en Argentine, 26 en 1978 et 13 en 1980, sous le nom de **Dagger**. Pendant la **guerre des Malouines**, ceux de la 6e brigade aérienne mènent 153 sorties contre la flotte et les troupes britanniques depuis Río Grande et San Julián, sans ravitaillement en vol ; ils touchent notamment l''*Ardent* et le *Plymouth*. Onze sont perdus, dont neuf sous les Sidewinder des Sea Harrier, un par un missile Sea Wolf et un par un Rapier.\n\n## Place dans l''histoire\nEn 1979, l''Argentine confie à IAI la modernisation de ses Dagger au standard **Finger**, proche de l''avionique du Kfir C.2 ; l''embargo britannique sur les équipements Marconi oblige ensuite à recourir à des composants Thomson-CSF. La Fuerza Aérea Argentina retire ses derniers appareils en 2015. En Israël, le Kfir, entré en service en 1975, a prolongé la lignée.',
  description_en = E'## Genesis\nAfter the Six-Day War of June 1967, General de Gaulle suspended deliveries of offensive weapons to Israel; the embargo became total in January 1969, after the Israeli raid on Beirut airport. It blocked the Mirage 5s Israel had ordered, thirty of them already paid for. The country then decided to build the aircraft itself under the **Raam** project, entrusted to **Israel Aircraft Industries**.\n\n## Design\nThe Nesher (Hebrew for "vulture" or "eagle") used the Mirage 5''s delta airframe and **Atar 9C** engine, with Israeli equipment and **Shafrir** missiles. How IAI gathered the technical data is still debated: some authors say Dassault discreetly supplied jigs and airframe parts. For the engine, **Alfred Frauenknecht**, a Swiss engineer at **Sulzer**, which built the Atar under licence, sold drawings to Israel from the autumn of 1968 for $200,000; he was sentenced in 1971 to four and a half years'' hard labour.\n\n## Operational career\nThe name Nesher became official in November 1971. IAI built 61 aircraft until February 1974, 51 single-seaters and 10 two-seaters. In the **Yom Kippur War** the type was used mainly for air combat: on 6 October 1973 Neshers shot down three Syrian MiG-21s over the Golan, and its pilots claimed more than a hundred kills in all. Such intensive use quickly wore out the airframes. In the **Arab-Israeli conflict** the Nesher was only a stepping stone: the **Kfir**, its J79-powered derivative, replaced it and the survivors were sold.\n\nRefurbished, they went to Argentina, 26 in 1978 and 13 in 1980, as the **Dagger**. In the **Falklands War**, the 6th Air Brigade''s Daggers flew 153 sorties against the British fleet and ground forces from Río Grande and San Julián, without air refuelling, hitting *Ardent* and *Plymouth* among others. Eleven were lost, nine to Sea Harrier Sidewinders, one to a Sea Wolf missile and one to a Rapier.\n\n## Place in history\nIn 1979 Argentina contracted IAI to bring its Daggers up to **Finger** standard, close to the Kfir C.2 avionics; a British embargo on the Marconi equipment then forced a switch to Thomson-CSF components. The Fuerza Aérea Argentina retired its last examples in 2015. In Israel the line continued with the Kfir, which entered service in 1975.'
WHERE name = 'IAI Nesher';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI Nesher';
