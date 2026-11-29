-- Lockheed Martin F-35I Adir
--
-- Photo : IAF-F-35I-2016-12-13-nf.jpg
--   licence CC BY 4.0 — Major Ofer, Israeli Air Force
--   https://commons.wikimedia.org/wiki/File:IAF-F-35I-2016-12-13-nf.jpg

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
    'F-35I Adir',
    'F-35I Adir',
    'Lockheed Martin F-35I Adir (Israeli Air Force)',
    'Lockheed Martin F-35I Adir (Israeli Air Force)',
    'Version israélienne du F-35A Lightning II avec avionique et armement nationaux',
    'Israeli version of the F-35A Lightning II with domestic avionics and weapons',
    '/assets/airplanes/f35i-adir.jpg',
    'Le F-35I Adir ("Le Puissant" en hébreu) est la version israélienne du F-35A Lightning II. Seul partenaire autorisé par Lockheed Martin à intégrer des systèmes nationaux sur le F-35 : Command-Control-Communication-Computers-Intelligence (C4I) israélien autonome, suite EW complémentaire, armements Rafael (Spice, Rampage) et Elbit (guidance kits). Premier avion opérationnel en 2017 à la base de Nevatim. Premier engagement au combat mondial d''un F-35 (confirmé par le chef d''état-major Amikam Norkin en mai 2018) sur une cible non précisée au Moyen-Orient. 50 F-35I commandés, 25 supplémentaires commandés en 2023 pour un total de 75 prévus d''ici 2028.',
    'The F-35I Adir ("The Mighty One" in Hebrew) is the Israeli version of the F-35A Lightning II. The only partner authorised by Lockheed Martin to integrate national systems on the F-35: autonomous Israeli Command-Control-Communication-Computers-Intelligence (C4I), complementary EW suite, Rafael (Spice, Rampage) and Elbit (guidance kits) weapons. First operational aircraft in 2017 at Nevatim base. World''s first combat engagement of an F-35 (confirmed by Chief of Staff Amikam Norkin in May 2018) against an unspecified Middle East target. 50 F-35I ordered, 25 more ordered in 2023 for a total of 75 planned by 2028.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '2010-01-01',
    '2016-07-25',
    '2017-12-06',
    1930.0,
    2220.0,
    (SELECT id FROM manufacturer WHERE code = 'LM'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Conception furtive')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Radar AN/APG-81')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Fusion de capteurs')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'GAU-12 Equalizer')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'Python 5')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'Spice')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'GBU-31 JDAM')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'GBU-39 SDB')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM armement WHERE name = 'Rampage'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM missions WHERE name = 'Frappe stratégique')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies')),
((SELECT id FROM airplanes WHERE name = 'F-35I Adir'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.70, wingspan = 10.70, height = 4.38, wing_area = 42.74,
  empty_weight = 13290, mtow = 31800, service_ceiling = 15240, climb_rate = 248,
  combat_radius = 1093, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'Pratt & Whitney F135-PW-100', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 125.0, thrust_wet = 191.3,
  production_start = 2016, production_end = NULL, units_built = 39,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Lockheed_Martin_F-35_Lightning_II',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Lockheed_Martin_F-35_Lightning_II#Israel'
WHERE name = 'F-35I Adir';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 110000000, unit_cost_year = 2020,
  manufacturer_page = 'https://www.lockheedmartin.com/en-us/products/f-35.html',
  variants    = E'- **F-35I Adir** : unique version israélienne — seul partenaire autorisé à intégrer des systèmes nationaux sur le F-35\n- Différences ISE : C4I autonome israélien, suite EW complémentaire, armements Rafael (Spice, Rampage) et Elbit, architecture cybersécurité indépendante\n- Commandes : 50 appareils + 25 (2023) + 25 (2024) = **100 F-35I prévus d''ici 2030**\n- Escadrons : 140 "Golden Eagle" (Nevatim, 1er escadron opérationnel 2017), 116 "Lions of the South" (Nevatim), 117 "First Jet" (Ramat David, en formation)',
  variants_en = E'- **F-35I Adir** : unique Israeli version — only partner authorised to integrate national systems on the F-35\n- ISE differences: autonomous Israeli C4I, complementary EW suite, Rafael (Spice, Rampage) and Elbit weapons, independent cyber-security architecture\n- Orders: 50 aircraft + 25 (2023) + 25 (2024) = **100 F-35I planned by 2030**\n- Squadrons: 140 "Golden Eagle" (Nevatim, 1st operational squadron 2017), 116 "Lions of the South" (Nevatim), 117 "First Jet" (Ramat David, in formation)'
WHERE name = 'F-35I Adir';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nLe 7 octobre 2010, à New York, le ministère israélien de la Défense signe l''achat de ses premiers F-35A, dix-neuf ou vingt selon les sources, pour près de trois milliards de dollars, avec une option sur soixante-quinze autres. Quatorze appareils s''ajoutent en février 2015 et dix-sept en novembre 2016, pour un total de cinquante. L''avion reçoit en Israël le nom d''**Adir** (« le Puissant »).\n\n## Conception\nL''Adir est un F-35A sur lequel Israël a obtenu d''intégrer ses propres systèmes : guerre électronique d''**Elbit**, logiciel de commandement et de contrôle d''**IAI** greffé sur l''avionique centrale, voilures externes et viseurs de casque produits en Israël, et à terme des armes nationales en soute. En novembre 2020, l''armée de l''air reçoit un exemplaire d''essais, le seul F-35 de ce type livré hors des États-Unis.\n\n## Carrière opérationnelle\nLes deux premiers Adir se posent à **Nevatim** le 12 décembre 2016 ; l''escadron 140 « Aigle d''or » est déclaré opérationnel le 6 décembre 2017 avec neuf avions. Le 22 mai 2018, le chef de l''armée de l''air, **Amikam Norkin**, annonce que des F-35I ont déjà frappé à deux reprises au Moyen-Orient : c''est le premier emploi au combat du F-35, que la presse situe contre des cibles iraniennes en Syrie, dans le cadre de la **guerre civile syrienne**. Dans le **conflit israélo-arabe**, des Adir abattent ensuite deux drones iraniens le 15 mars 2021, première victoire aérienne d''un F-35.\n\nPendant la **guerre Israël-Hamas**, ils frappent Gaza dès les premiers jours, sans charge externe, probablement avec deux bombes GBU-31 en soute. Début novembre 2023, un F-35I abat un missile de croisière houthi, une autre première pour l''avion ; le 20 juillet 2024, des Adir participent au raid sur le port yéménite de **Hodeïda**. Dans la **guerre Iran-Israël** de juin 2025, l''armée israélienne les place au centre des premières vagues : ils dégagent le passage aux autres avions et les guident grâce à leurs capteurs. L''Iran revendique plusieurs F-35 abattus, sans preuve, et Israël dément.\n\n## Place dans l''histoire\nEn novembre 2022, trois escadrons (140, 116 et 117) sont réunis à Nevatim. En 2023-2024, Israël approuve vingt-cinq appareils supplémentaires, livrables à partir de 2027 au rythme de trois par an, pour une flotte de 75 avions vers 2035. Le 3 mai 2026, le ministère annonce vouloir commander un quatrième escadron, soit 100 Adir au total ; l''accord reste alors à finaliser avec Washington.',
  description_en = E'## Genesis\nOn 7 October 2010, in New York, the Israeli Ministry of Defense signed for its first F-35As, nineteen or twenty depending on the source, for nearly $3 billion, with an option on seventy-five more. Fourteen were added in February 2015 and seventeen in November 2016, for a total of fifty. In Israel the aircraft was named **Adir** ("Mighty One").\n\n## Design\nThe Adir is an F-35A on which Israel won the right to integrate its own systems: **Elbit** electronic warfare, an **IAI** command-and-control software layer running on top of the core avionics, Israeli-built outer wings and helmet displays, and eventually national weapons in the internal bays. In November 2020 the air force received a test aircraft, the only F-35 testbed delivered outside the United States.\n\n## Operational career\nThe first two Adirs landed at **Nevatim** on 12 December 2016, and No. 140 "Golden Eagle" Squadron was declared operational on 6 December 2017 with nine aircraft. On 22 May 2018 the air force chief, **Amikam Norkin**, announced that F-35Is had already struck twice in the Middle East: the F-35''s first combat use anywhere, which the press placed against Iranian targets in Syria during the **Syrian civil war**. In the wider **Arab-Israeli conflict**, Adirs then shot down two Iranian drones on 15 March 2021, the first air-to-air kill by an F-35.\n\nDuring the **Israel-Hamas war** they struck Gaza from the first days, with no external stores and probably two GBU-31 bombs internally. In early November 2023 an F-35I shot down a Houthi cruise missile, another first for the type; on 20 July 2024 Adirs took part in the raid on the Yemeni port of **Hodeidah**. In the June 2025 **Iran-Israel war**, the Israeli military put them at the centre of the first waves, clearing the way for other aircraft and guiding them with their sensors. Iran claimed several F-35s shot down, without evidence, and Israel denied it.\n\n## Place in history\nBy November 2022 three squadrons (140, 116 and 117) were based at Nevatim. In 2023-2024 Israel approved twenty-five more aircraft, to be delivered from 2027 at three a year, for a fleet of 75 by around 2035. On 3 May 2026 the ministry announced its intention to order a fourth squadron, for 100 Adirs in all; the agreement still had to be finalised with Washington.'
WHERE name = 'F-35I Adir';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'elevee' WHERE name = 'F-35I Adir';

-- Crédit photo (strate 6). L'image précédente, de provenance non documentée,
-- portait dans ses métadonnées « Ofer Berkovich » : remplacée par la version
-- sans cadre de la même prise de vue, publiée sur Commons par l'armée de l'air
-- israélienne sous licence libre (voir l'en-tête du fichier).
UPDATE airplanes SET
  image_credit      = 'Major Ofer, Israeli Air Force',
  image_licence     = 'CC BY 4.0'
WHERE name = 'F-35I Adir';
