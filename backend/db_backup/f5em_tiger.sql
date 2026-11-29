-- Northrop F-5EM Tiger II (Força Aérea Brasileira)
--
-- Photo : Northrop F-5 (Forca Aerea Brasileira) Operação Ágata 11 (27543292150).jpg
--   licence CC BY 2.0 — Ministério da Defesa (Brésil)
--   https://commons.wikimedia.org/wiki/File:Northrop_F-5_(Forca_Aerea_Brasileira)_Opera%C3%A7%C3%A3o_%C3%81gata_11_(27543292150).jpg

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
    'F-5EM Tiger II',
    'F-5EM Tiger II',
    'Embraer F-5EM/FM Tiger II (Força Aérea Brasileira)',
    'Embraer F-5EM/FM Tiger II (Brazilian Air Force)',
    'Modernisation brésilienne du Northrop F-5 Tiger II par Embraer et Elbit',
    'Brazilian upgrade of the Northrop F-5 Tiger II by Embraer and Elbit',
    '/assets/airplanes/f5em-tiger-2.jpg',
    'Le F-5EM Tiger II est la modernisation majeure des F-5E/F brésiliens réalisée par Embraer, Elbit Systems et Mectron entre 2005 et 2013 sur 46 appareils. Upgrades : radar Grifo F, MFDs, HOTAS, liaison 16, INS/GPS, pods ELBit et EW, compatibilité missiles Python 4 et Derby. Cette refonte a prolongé la carrière de la flotte F-5 brésilienne jusqu''aux années 2030, en attendant la pleine montée en puissance du Gripen E/F. Basés à Santa Cruz (1° GAvCa) et Canoas (14° GAvCa).',
    'The F-5EM Tiger II is the major upgrade of Brazilian F-5E/F carried out by Embraer, Elbit Systems and Mectron between 2005 and 2013 on 46 aircraft. Upgrades: Grifo F radar, MFDs, HOTAS, Link 16, INS/GPS, Elbit pods and EW, compatibility with Python 4 and Derby missiles. This overhaul extended the Brazilian F-5 fleet career until the 2030s, pending full build-up of the Gripen E/F. Based at Santa Cruz (1° GAvCa) and Canoas (14° GAvCa).',
    (SELECT id FROM countries WHERE code = 'BRA'),
    '2001-01-01',
    '2005-07-22',
    '2005-09-21',
    1700.0,
    2863.0,
    (SELECT id FROM manufacturer WHERE code = 'EMB'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM tech WHERE name = 'Aile en flèche légère')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM armement WHERE name = 'M39')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM armement WHERE name = 'Python 4')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM armement WHERE name = 'Derby')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM armement WHERE name = 'Mk 83'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-5EM Tiger II'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 14.44, wingspan = 8.13, height = 4.07, wing_area = 17.28,
  empty_weight = 4410, mtow = 11187, service_ceiling = 15800, climb_rate = 175,
  combat_radius = 740, crew = 1, g_limit_pos = 7.33, g_limit_neg = -3.0,
  engine_name = 'General Electric J85-GE-21B', engine_count = 2,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 15.6, thrust_wet = 22.2,
  production_start = 2005, production_end = 2020, units_built = 49,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Northrop_F-5',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Northrop_F-5#Brazilian_upgrades'
WHERE name = 'F-5EM Tiger II';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 15000000, unit_cost_year = 2010,
  manufacturer_page = 'https://www.embraer.com/',
  variants    = E'- **F-5EM** : monoplace modernisé\n- **F-5FM** : biplace modernisé\n- Modernisation Embraer + Elbit + Mectron 2005-2020 (49 appareils) : radar Grifo F, MFD, HOTAS, Link 16, INS/GPS, EW, Python 4/Derby BVR, MAGIC/Mectron\n- 1° GAvCa (Santa Cruz RJ) et 14° GAvCa (Canoas RS)\n- Service prolongé jusqu''aux années 2030 en attendant la pleine capacité Gripen E/F',
  variants_en = E'- **F-5EM** : single-seat upgrade\n- **F-5FM** : two-seat upgrade\n- Embraer + Elbit + Mectron upgrade 2005-2020 (49 aircraft): Grifo F radar, MFD, HOTAS, Link 16, INS/GPS, EW, Python 4/Derby BVR, MAGIC/Mectron\n- 1° GAvCa (Santa Cruz RJ) and 14° GAvCa (Canoas RS)\n- Service extended into the 2030s pending full Gripen E/F capability'
WHERE name = 'F-5EM Tiger II';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nLe Brésil signe en 1973 avec les États-Unis le contrat « Peace Amazon » et commande en octobre 1974 quarante-deux Northrop F-5, trente-six F-5E monoplaces et six F-5B biplaces, pour 72 millions de dollars environ. Les six premiers F-5E se posent à Santa Cruz, près de Rio de Janeiro, le 3 octobre 1975. En 1988, un dernier lot de F-5E et quatre F-5F biplaces, anciens « agresseurs » de l''US Air Force, portent à 68 le nombre d''appareils reçus.\n\n## Conception\nAu début des années 2000, la FAB confie la modernisation de ses F-5 à **Embraer** et à **AEL Sistemas**, filiale brésilienne d''**Elbit Systems**. Le contrat de 2005, de 285 millions de dollars, porte sur 43 monoplaces, auxquels s''ajoutent trois biplaces. Le F-5EM reçoit un radar **Grifo F**, un cockpit à écrans et commandes HOTAS, un viseur de casque Targo, une liaison de données conçue par Embraer, une perche de ravitaillement fixe, des bombes guidées laser et les missiles israéliens **Derby**, **Python 4** et **Python 5**. Les travaux de cellule ajoutent une quinzaine d''années de vie. Le biplace prototype est présenté en décembre 2004 et le premier F-5EM rejoint la FAB en septembre 2005.\n\n## Carrière opérationnelle\nEn 2008, le Brésil achète à la Jordanie onze F-5E/F, dont seuls les trois biplaces sont modernisés, les autres servant de réserve de pièces. En février 2020, les F-5M volaient dans quatre unités : le 1er groupe d''aviation de chasse à Santa Cruz, les escadrons « Pampa » à Canoas et « Pacau » à Manaus, et le 1er groupe de défense aérienne d''Anápolis, qui garde Brasília et les a reçus après le retrait des Mirage 2000, le 31 décembre 2013. Les F-5M défendent l''espace aérien des villes hôtes de la Coupe du monde 2014, finale de Rio comprise, et interceptent puis escortent en 2016 l''avion qui apporte la flamme olympique à Brasília. Deux biplaces sont perdus, en juillet 2016 et en mai 2018.\n\n## Place dans l''histoire\nLe dernier F-5M, le biplace FAB 4810, est remis le 14 octobre 2020 à Gavião Peixoto : il est le quarante-neuvième modernisé. À Anápolis, le **Gripen** F-39E a déjà pris le relais et assure l''alerte en 2026 ; seuls le « Pampa » et le « Jambock » de Santa Cruz volent encore sur F-5M, et la FAB envisageait en mai 2026, selon DefesaNet, de fermer l''un des deux. Les 36 Gripen commandés doivent être livrés jusqu''en 2032.',
  description_en = E'## Genesis\nBrazil signed the "Peace Amazon" contract with the United States in 1973 and in October 1974 ordered forty-two Northrop F-5s, thirty-six single-seat F-5Es and six two-seat F-5Bs, for about 72 million dollars. The first six F-5Es landed at Santa Cruz, near Rio de Janeiro, on 3 October 1975. In 1988 a final batch of F-5Es and four two-seat F-5Fs, former US Air Force aggressors, brought the number received to 68.\n\n## Design\nIn the early 2000s the FAB handed the upgrade of its F-5s to **Embraer** and **AEL Sistemas**, the Brazilian subsidiary of **Elbit Systems**. The 2005 contract, worth 285 million dollars, covered 43 single-seaters, with three two-seaters added later. The F-5EM received a **Grifo F** radar, a glass cockpit with HOTAS controls, a Targo helmet sight, an Embraer-designed data link, a fixed refuelling probe, laser-guided bombs and Israeli **Derby**, **Python 4** and **Python 5** missiles. Structural work added some fifteen years of life. The two-seat prototype was unveiled in December 2004 and the first F-5EM joined the FAB in September 2005.\n\n## Operational career\nIn 2008 Brazil bought eleven F-5E/Fs from Jordan, of which only the three two-seaters were upgraded, the others serving as spares. In February 2020 the F-5Ms equipped four units: the 1st Fighter Group at Santa Cruz, the "Pampa" squadron at Canoas, the "Pacau" at Manaus, and the 1st Air Defence Group at Anápolis, which guards Brasília and received them after the Mirage 2000 retired on 31 December 2013. F-5Ms protected the airspace of the 2014 World Cup host cities, including the final in Rio, and in 2016 intercepted and escorted the aircraft carrying the Olympic flame to Brasília. Two two-seaters were lost, in July 2016 and May 2018.\n\n## Place in history\nThe last F-5M, two-seater FAB 4810, was handed over on 14 October 2020 at Gavião Peixoto, the forty-ninth to be upgraded. At Anápolis the **Gripen** F-39E has already taken over and stands alert in 2026; only the "Pampa" and the "Jambock" at Santa Cruz still fly the F-5M, and in May 2026, according to DefesaNet, the FAB was considering closing one of them. The 36 Gripens on order are due to be delivered by 2032.'
WHERE name = 'F-5EM Tiger II';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-5EM Tiger II';

-- Crédit photo (strate 6). L'image précédente portait « (C)2011 Johnson
-- Barros/FAB », incrusté dans l'image : remplacée par un F-5EM de la FAB en
-- vol, photo libre du ministère brésilien de la Défense (voir l'en-tête).
UPDATE airplanes SET
  image_credit      = 'Ministério da Defesa (Brasil)',
  image_licence     = 'CC BY 2.0'
WHERE name = 'F-5EM Tiger II';
