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
    'IAI Kfir',
    'IAI Kfir',
    'IAI Kfir C2/C7/CE (Israeli Air Force)',
    'IAI Kfir C2/C7/CE (Israeli Air Force)',
    'Chasseur multirôle israélien dérivé du Mirage 5 avec réacteur J79',
    'Israeli multirole fighter derived from the Mirage 5 with J79 engine',
    '/assets/airplanes/iai-kfir.jpg',
    'L''IAI Kfir ("Lionceau" en hébreu) est un chasseur multirôle israélien dérivé en profondeur du Nesher/Mirage 5 par remplacement du réacteur SNECMA Atar par un General Electric J79 (construit sous licence, 35 % plus puissant) et par adjonction de petits canards fixes. Premier avion de combat supersonique entièrement développé et produit en Israël (212 exemplaires). Engagé au Liban (1982) où il a remporté plusieurs victoires contre des MiG syriens. Versions C2 (1974), C7 (1983, avionique améliorée) et CE (retrofit encore utilisé par le Sri Lanka et la Colombie). Loué aux États-Unis comme agresseur (F-21 Lion) à l''US Navy et Marines dans les années 1980.',
    'The IAI Kfir ("Lion Cub" in Hebrew) is an Israeli multirole fighter deeply derived from the Nesher/Mirage 5 by replacing the SNECMA Atar engine with a General Electric J79 (built under licence, 35 % more powerful) and adding small fixed canards. First supersonic combat aircraft entirely developed and produced in Israel (212 examples). Deployed in Lebanon (1982) where it scored several victories against Syrian MiGs. C2 (1974), C7 (1983, upgraded avionics) and CE (retrofit still used by Sri Lanka and Colombia) variants. Leased to the United States as an aggressor (F-21 Lion) by the US Navy and Marines in the 1980s.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1969-01-01',
    '1973-06-01',
    '1975-04-01',
    2440.0,
    2400.0,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM tech WHERE name = 'Aile en flèche avec canards')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM tech WHERE name = 'Réacteur General Electric J79')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM tech WHERE name = 'Radar EL/M-2032')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'DEFA 552')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'Python 3')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'Mk 83')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'Mk 84')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'Shafrir 2')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM armement WHERE name = 'Delilah'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM wars WHERE name = 'Guerre du Liban')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.65, wingspan = 8.22, height = 4.55, wing_area = 34.80,
  empty_weight = 7285, mtow = 16500, service_ceiling = 17680, climb_rate = 230,
  combat_radius = 882, crew = 1, g_limit_pos = 7.5, g_limit_neg = -3.5,
  engine_name = 'IAI Bedek J79-JIE (licence General Electric J79)', engine_count = 1,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 52.9, thrust_wet = 79.4,
  production_start = 1975, production_end = 1989, units_built = 212,
  operators_count = 5,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/IAI_Kfir',
  wikipedia_en = 'https://en.wikipedia.org/wiki/IAI_Kfir'
WHERE name = 'IAI Kfir';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 4500000, unit_cost_year = 1975,
  manufacturer_page = 'https://www.iai.co.il/p/kfir',
  variants    = E'- **Kfir C1** : version initiale sans canards (27 appareils, 1975)\n- **Kfir C2** : canards fixes, grande performance manœuvre (185 appareils, 1976)\n- **Kfir C7** : avionique HOTAS, radar EL/M-2021, HUD Elbit, Python 3 (212 cellules converties, 1983)\n- **Kfir CE/COA** : upgrade export Colombie (2008), Equateur, Sri Lanka\n- **F-21 Lion** : 25 Kfir C1 loués à l''US Navy/Marines comme agresseurs (1985-1989)\n- Pays opérateurs : Israël, Colombie, Équateur, Sri Lanka, USA (prêt)',
  variants_en = E'- **Kfir C1** : initial variant without canards (27 aircraft, 1975)\n- **Kfir C2** : fixed canards, high manoeuvre performance (185 aircraft, 1976)\n- **Kfir C7** : HOTAS avionics, EL/M-2021 radar, Elbit HUD, Python 3 (212 converted airframes, 1983)\n- **Kfir CE/COA** : export upgrade Colombia (2008), Ecuador, Sri Lanka\n- **F-21 Lion** : 25 Kfir C1 leased to US Navy/Marines as aggressors (1985-1989)\n- Operator countries: Israel, Colombia, Ecuador, Sri Lanka, USA (loan)'
WHERE name = 'IAI Kfir';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nL''embargo décrété par la France en 1967 bloque la livraison de cinquante Mirage 5 déjà payés par Israël. **IAI** en produit une copie sans licence, le Nesher, mais l''armée de l''air veut plus de puissance. Le choix se porte sur le **General Electric J79**, qui équipe déjà les F-4 Phantom achetés aux États-Unis et dont Israël obtient la licence. Un Mirage IIIBJ remotorisé vole en septembre 1970, un Nesher en septembre 1971, puis le prototype Ra''am B en juin 1973. Les plans obtenus de l''ingénieur suisse Alfred Frauenknecht auraient fait gagner environ trois ans au programme.\n\n## Conception\nLe **Kfir** (« lionceau ») garde l''aile delta du Mirage autour d''un fuselage remanié pour le J79, construit sous licence par IAI Bedek. Le C.2 ajoute des plans canard sur les entrées d''air, le C.7 un réacteur amélioré et deux points d''emport supplémentaires. Parce que le moteur est américain, chaque exportation exige l''accord de Washington. Il est construit à 212 exemplaires.\n\n## Carrière opérationnelle\nEntré en service en 1975 au 101e escadron, il mène sa première mission de combat le 9 novembre 1977 contre un camp au Liban. Dans le **conflit israélo-arabe**, il remporte le 27 juin 1979 sa seule victoire aérienne israélienne, un MiG-21 syrien parfois partagé avec un F-15. Pendant la **guerre du Liban** de 1982, les F-15 et F-16 tenant le ciel, les Kfir frappent sans escorte et appuient les troupes au Sud-Liban, de Sidon vers Beyrouth ; selon l''ACIG, l''un d''eux est abattu le 9 juin par un MiG-21bis, ce qu''Israël dément. Retiré par Tsahal en 1996, il combat ailleurs. Pendant la **guerre du Cenepa**, en 1995, les Kfir C.2 équatoriens escortent les avions d''attaque ; le 10 février, l''un d''eux abat un A-37B péruvien au missile Shafrir, et le Pérou revendique un Kfir le 12, ce que l''Équateur dément. Dans la **guerre civile du Sri Lanka**, ceux du 10e escadron, arrivés en 1995-1996, frappent les zones tenues par le LTTE jusqu''en 2009 ; deux sont détruits au sol à Katunayake le 24 juillet 2001. De 1985 à 1989, 25 Kfir C.1 loués à l''US Navy et aux Marines sous le nom de **F-21A Lion** servent d''agresseurs à l''entraînement.\n\n## Place dans l''histoire\nLa Colombie, cliente depuis 1989, retire son premier Kfir en mai 2025 et commande en novembre 17 Saab Gripen pour remplacer la flotte. Au Sri Lanka, les Kfir, inactifs depuis 2017, sont modernisés par IAI au titre d''un contrat de 50 millions de dollars signé en 2021 ; le premier C.12 rénové vole le 11 juin 2026. La société américaine ATAC en emploie aussi pour l''entraînement.',
  description_en = E'## Genesis\nFrance''s 1967 embargo blocked delivery of fifty Mirage 5s that Israel had already paid for. **IAI** built an unlicensed copy, the Nesher, but the air force wanted more power. It chose the **General Electric J79**, already fitted to the F-4 Phantoms bought from the United States, and Israel obtained a licence for it. A re-engined Mirage IIIBJ flew in September 1970, a Nesher in September 1971, and the Ra''am B prototype in June 1973. Drawings obtained from the Swiss engineer Alfred Frauenknecht are said to have saved the programme about three years.\n\n## Design\nThe **Kfir** ("lion cub") kept the Mirage delta wing around a fuselage reworked for the J79, licence-built by IAI Bedek. The C.2 added canards on the intakes, the C.7 an improved engine and two extra hardpoints. Because the engine was American, every export needed Washington''s approval. In all, 212 were built.\n\n## Operational career\nIt entered service in 1975 with 101 Squadron and flew its first combat mission on 9 November 1977, against a camp in Lebanon. In the **Arab-Israeli conflict** it scored its only Israeli air victory on 27 June 1979, a Syrian MiG-21 sometimes shared with an F-15. In the 1982 **Lebanon War**, with F-15s and F-16s holding the sky, Kfirs flew unescorted strike and close-support missions in southern Lebanon, from Sidon towards Beirut; ACIG says one was shot down by a MiG-21bis on 9 June, which Israel denies. Withdrawn by the IDF in 1996, it fought elsewhere. In the 1995 **Cenepa War**, Ecuador''s Kfir C.2s escorted strike aircraft; on 10 February one downed a Peruvian A-37B with a Shafrir missile, and Peru claimed a Kfir on the 12th, which Ecuador denies. In the **Sri Lankan civil war**, the jets of No. 10 Squadron, delivered from 1995-1996, struck LTTE-held areas until 2009; two were destroyed on the ground at Katunayake on 24 July 2001. From 1985 to 1989, 25 Kfir C.1s leased to the US Navy and Marine Corps as the **F-21A Lion** flew as adversary trainers.\n\n## Place in history\nColombia, a customer since 1989, retired its first Kfir in May 2025 and in November ordered 17 Saab Gripens to replace the fleet. In Sri Lanka the Kfirs, inactive since 2017, are being upgraded by IAI under a USD 50 million contract signed in 2021; the first refurbished C.12 flew on 11 June 2026. The US firm ATAC also uses them for training.'
WHERE name = 'IAI Kfir';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI Kfir';
