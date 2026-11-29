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
    'Embraer EMB-314 Super Tucano',
    'Embraer EMB-314 Super Tucano',
    'Embraer A-29 Super Tucano (Força Aérea Brasileira et exports)',
    'Embraer A-29 Super Tucano (Brazilian Air Force and exports)',
    'Avion d''appui-feu léger turbopropulseur brésilien pour missions COIN',
    'Brazilian light attack turboprop aircraft for COIN missions',
    '/assets/airplanes/emb-314-super-tucano.jpg',
    'L''EMB-314 Super Tucano (désignation militaire A-29) est un avion d''appui-feu léger développé à partir du Tucano pour répondre aux besoins du programme SIVAM de surveillance amazonienne brésilienne. Son turbopropulseur Pratt & Whitney Canada PT6A-68C de 1600 shp, son cockpit blindé, sa liaison de données, son pod désignateur laser et sa compatibilité avec armements guidés (GBU-12, MAR-1) en font l''outil COIN (contre-insurrection) de référence en service dans 16 pays : Colombie, États-Unis (Tucano Project), Indonésie, Philippines, Afghanistan, Burkina Faso, Liban, etc. 260+ appareils produits.',
    'The EMB-314 Super Tucano (A-29 military designation) is a light attack aircraft developed from the Tucano to meet the needs of the Brazilian SIVAM Amazon surveillance programme. Its Pratt & Whitney Canada PT6A-68C 1,600 shp turboprop, armoured cockpit, data link, laser designator pod and compatibility with guided weapons (GBU-12, MAR-1) make it the reference COIN (counter-insurgency) tool in service in 16 countries: Colombia, United States (Tucano Project), Indonesia, Philippines, Afghanistan, Burkina Faso, Lebanon, etc. 260+ aircraft produced.',
    (SELECT id FROM countries WHERE code = 'BRA'),
    '1991-01-01',
    '1999-06-02',
    '2003-12-18',
    593.0,
    1330.0,
    (SELECT id FROM manufacturer WHERE code = 'EMB'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM tech WHERE name = 'Système de navigation et d''attaque intégré')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM tech WHERE name = 'Pod désignateur laser')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM armement WHERE name = 'Python 4')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM armement WHERE name = 'MAR-1')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM armement WHERE name = 'Bombe lisse 250 kg'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 11.38, wingspan = 11.14, height = 3.97, wing_area = 19.40,
  empty_weight = 3200, mtow = 5400, service_ceiling = 10668, climb_rate = 24,
  combat_radius = 550, crew = 2, g_limit_pos = 7.0, g_limit_neg = -3.5,
  engine_name = 'Pratt & Whitney Canada PT6A-68C', engine_count = 1,
  engine_type = 'Turbopropulseur', engine_type_en = 'Turboprop',
  thrust_dry = NULL, thrust_wet = NULL,
  production_start = 2003, production_end = NULL, units_built = 270,
  operators_count = 22,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Embraer_EMB-314_Super_Tucano',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Embraer_EMB_314_Super_Tucano'
WHERE name = 'Embraer EMB-314 Super Tucano';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 18000000, unit_cost_year = 2020,
  manufacturer_page = 'https://www.embraer.com/global/en/defense-super-tucano',
  variants    = E'- **A-29A** : monoplace (désignation export et FAB)\n- **A-29B** : biplace d''entraînement/combat\n- **AT-29** : désignation FAB brésilienne (~100 appareils)\n- Opérateurs : Brésil, Colombie, Afghanistan, Angola, Burkina Faso, Chili, Équateur, Ghana, Indonésie, Liban, Mauritanie, Nigéria, Paraguay, Philippines, USA (Tucano Project), République dominicaine',
  variants_en = E'- **A-29A** : single-seat (export and FAB designation)\n- **A-29B** : two-seat trainer/combat\n- **AT-29** : Brazilian FAB designation (~100 aircraft)\n- Operators: Brazil, Colombia, Afghanistan, Angola, Burkina Faso, Chile, Ecuador, Ghana, Indonesia, Lebanon, Mauritania, Nigeria, Paraguay, Philippines, USA (Tucano Project), Dominican Republic'
WHERE name = 'Embraer EMB-314 Super Tucano';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nAu début des années 1990, la Força Aérea Brasileira lance le projet **ALX** : un avion d''attaque léger à turbopropulseur pour surveiller les frontières de l''Amazonie, en lien avec le système de surveillance **SIVAM**. **Embraer** part de son biplace d''entraînement **EMB-312 Tucano**, dont un démonstrateur vole en septembre 1991, et reçoit en août 1995 un contrat de développement de 50 millions de dollars. L''avion de série vole le 2 juin 1999, le biplace le 22 octobre suivant. La FAB en commande 99 en août 2001 et reçoit le premier en décembre 2003.\n\n## Conception\nLe Super Tucano garde la formule en tandem de son aîné mais reçoit un **PT6A-68C** de 1 600 ch, plus du double des 750 ch du Tucano. Le poste est protégé par un blindage en Kevlar, deux mitrailleuses de 12,7 mm sont logées dans les ailes et cinq points d''emport acceptent bombes, roquettes et nacelles. L''avionique est confiée à l''israélien **Elbit Systems**, retenu en 1996 face à GEC-Marconi et Sextant Avionique. La FAB reçoit 33 monoplaces A-29 et 66 biplaces A-29B, les derniers en juin 2012.\n\n## Carrière opérationnelle\nAu Brésil, l''A-29 traque les avions des trafiquants : le 3 juin 2009, un tir de semonce contraint un Cessna à se poser à Cacoal avec 176 kg de pâte de cocaïne, et en août 2011, pendant l''opération *Ágata*, des A-29 bombardent une piste clandestine.\n\nDans le **conflit armé colombien**, vingt-cinq A-29B livrés de 2006 à 2008 deviennent l''arme des frappes contre les chefs des FARC : première frappe le 18 janvier 2007, puis Raúl Reyes (*Fénix*, 2008), le Mono Jojoy (*Sodoma*, 2010) et Alfonso Cano (*Odiseo*, 2011). Un appareil est perdu dans le Cauca en juillet 2012.\n\nLe programme américain **Light Air Support**, remporté en 2011 et assemblé à Jacksonville avec Sierra Nevada, équipe l''armée de l''air afghane. Livré à partir du 15 janvier 2016, l''A-29 devient son avion d''attaque dans la **guerre d''Afghanistan** : il ouvre en novembre 2017 la campagne contre les laboratoires de drogue et largue sa première bombe guidée laser le 22 mars 2018. En août 2021, des pilotes fuient avec leurs A-29 vers l''Ouzbékistan, où l''un d''eux s''écrase.\n\nDans la **guerre du Sahel**, les A-29B du Burkina Faso, livrés en 2011, frappent les jihadistes : selon Jane''s, ils participent en septembre 2018 aux raids sur les bases de Pama et Gayéri, et en décembre 2019, près d''Arbinda, deux Mirage 2000D français guident l''un d''eux vers un groupe de motos.\n\n## Place dans l''histoire\nEn juin 2025, Embraer comptait plus de 290 avions commandés par 22 forces aériennes et 600 000 heures de vol. Aux États-Unis, l''A-29 a été évalué en 2017 lors de la *Light Attack Experiment*, mais c''est l''AT-802U Sky Warden qui a remporté en 2022 le programme *Armed Overwatch* des forces spéciales.',
  description_en = E'## Genesis\nIn the early 1990s the Força Aérea Brasileira launched the **ALX** project: a light turboprop attack aircraft to watch the Amazon borders, linked to the **SIVAM** surveillance system. **Embraer** started from its **EMB-312 Tucano** two-seat trainer, a proof-of-concept aircraft flew in September 1991, and the company received a 50-million-dollar development contract in August 1995. The production-standard aircraft flew on 2 June 1999 and the two-seater on 22 October that year. The FAB ordered 99 in August 2001 and took delivery of the first in December 2003.\n\n## Design\nThe Super Tucano keeps the tandem layout of its predecessor but has a **PT6A-68C** of 1,600 shp, more than twice the Tucano''s 750 shp. The cockpit is protected by Kevlar armour, two 12.7 mm machine guns sit in the wings and five hardpoints take bombs, rockets and pods. The avionics came from Israel''s **Elbit Systems**, chosen in 1996 over GEC-Marconi and Sextant Avionique. The FAB received 33 single-seat A-29s and 66 two-seat A-29Bs, the last in June 2012.\n\n## Operational career\nIn Brazil the A-29 hunts drug-smuggling aircraft: on 3 June 2009 a warning shot forced a Cessna to land at Cacoal with 176 kg of cocaine paste, and in August 2011, during Operation *Ágata*, A-29s bombed an illegal airstrip.\n\nIn the **Colombian conflict**, twenty-five A-29Bs delivered from 2006 to 2008 became the weapon of the strikes on FARC leaders: a first strike on 18 January 2007, then Raúl Reyes (*Fénix*, 2008), Mono Jojoy (*Sodoma*, 2010) and Alfonso Cano (*Odiseo*, 2011). One was lost in Cauca in July 2012.\n\nThe US **Light Air Support** programme, won in 2011 and assembled in Jacksonville with Sierra Nevada, equipped the Afghan Air Force. Delivered from 15 January 2016, the A-29 became its attack aircraft in the **War in Afghanistan**: it opened the November 2017 campaign against drug labs and dropped its first laser-guided bomb on 22 March 2018. In August 2021 some pilots fled to Uzbekistan in their A-29s, one of which crashed there.\n\nIn the **Sahel War**, Burkina Faso''s A-29Bs, delivered in 2011, struck jihadists: according to Jane''s, they took part in the September 2018 raids on bases around Pama and Gayéri, and in December 2019, near Arbinda, two French Mirage 2000Ds guided one of them onto a group of motorcycles.\n\n## Place in history\nIn June 2025 Embraer counted more than 290 aircraft ordered by 22 air forces and 600,000 flight hours. In the United States the A-29 was evaluated in the 2017 *Light Attack Experiment*, but it was the AT-802U Sky Warden that won the special forces'' *Armed Overwatch* programme in 2022.'
WHERE name = 'Embraer EMB-314 Super Tucano';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Embraer EMB-314 Super Tucano';
