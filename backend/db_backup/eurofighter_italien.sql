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
    'Eurofighter Typhoon Italien',
    'Italian Eurofighter Typhoon',
    'Eurofighter Typhoon (Aeronautica Militare)',
    'Eurofighter Typhoon (Italian Air Force)',
    'Chasseur multirôle européen de 4e génération au service de l''Aeronautica Militare',
    'European 4th-generation multirole fighter in Italian Air Force service',
    '/assets/airplanes/eurofighter-italien.jpg',
    'L''Eurofighter Typhoon italien est la version exploitée par l''Aeronautica Militare, assemblée par Leonardo sur le site de Turin-Caselle. L''Italie, partenaire fondateur du programme aux côtés du Royaume-Uni, de l''Allemagne et de l''Espagne avec 21 % des parts industrielles, a commandé 96 appareils répartis sur trois tranches. Leonardo produit notamment l''aile gauche, la section arrière du fuselage et intègre 15 % de la cellule totale. Conçu autour d''une configuration canard-delta instable et d''une commande de vol entièrement électrique, le Typhoon offre des performances exceptionnelles en combat aérien rapproché. L''Aeronautica Militare a déployé ses Typhoon au sein des 4°, 36° et 37° Stormo (Grosseto, Gioia del Colle, Trapani) et a fait évoluer ses appareils vers une capacité multirôle complète depuis la Tranche 3, intégrant le radar CAPTOR-E AESA, le missile Meteor à longue portée et des armements air-sol comme le GBU-16 et le Storm Shadow. L''Italie assure la police du ciel au-dessus de la péninsule, des Balkans (Albanie, Slovénie, Monténégro) et participe régulièrement aux missions de police aérienne renforcée de l''OTAN (Baltic Air Policing, Islande). Le Typhoon italien est également engagé contre Daesh en Irak (opération Prima Parthica) et effectue ses premières frappes air-sol Paveway en 2017.',
    'The Italian Eurofighter Typhoon is the version operated by the Aeronautica Militare, assembled by Leonardo at the Turin-Caselle facility. Italy, a founding partner of the programme alongside the United Kingdom, Germany and Spain with 21% of industrial shares, ordered 96 aircraft spread across three tranches. Leonardo produces the left wing, rear fuselage section and integrates 15% of the total airframe. Designed around an unstable canard-delta configuration and a fully electric flight control system, the Typhoon offers exceptional close air combat performance. The Aeronautica Militare has deployed its Typhoons within the 4°, 36° and 37° Stormo (Grosseto, Gioia del Colle, Trapani) and has evolved its aircraft towards full multirole capability since Tranche 3, integrating the CAPTOR-E AESA radar, the long-range Meteor missile and air-to-ground armaments such as the GBU-16 and Storm Shadow. Italy provides air policing over the peninsula, the Balkans (Albania, Slovenia, Montenegro) and regularly contributes to NATO enhanced air policing missions (Baltic Air Policing, Iceland). The Italian Typhoon is also engaged against Daesh in Iraq (Operation Prima Parthica) and performed its first Paveway air-to-ground strikes in 2017.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1983-01-01',
    '1994-03-27',
    '2004-03-16',
    2495.0,
    2900.0,
    (SELECT id FROM manufacturer WHERE code = 'LEO'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM tech WHERE name = 'Aile canard delta')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM tech WHERE name = 'Radar CAPTOR')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM tech WHERE name = 'Système de fusion de capteurs')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'Mauser BK-27')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'Meteor')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'IRIS-T')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'GBU-16 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'GBU-49')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM armement WHERE name = 'Storm Shadow'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat'));

-- [auto:005] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  length = 15.96, wingspan = 10.95, height = 5.28, wing_area = 50.0,
  empty_weight = 11000, mtow = 23500, service_ceiling = 19810, climb_rate = 315,
  combat_radius = 1389, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'Eurojet EJ200', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 60.0, thrust_wet = 90.0,
  production_start = 2000, production_end = NULL, units_built = 96,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Eurofighter_Typhoon',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Eurofighter_Typhoon'
WHERE name = 'Eurofighter Typhoon Italien';

-- [auto:006] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  unit_cost_usd = 100000000, unit_cost_year = 2013,
  manufacturer_page = 'https://www.eurofighter.com/',
  variants    = E'- **Tranche 1** : configuration initiale, supériorité aérienne, 28 exemplaires\n- **Tranche 2** : capacité air-sol Paveway, intégration Litening III\n- **Tranche 3/3A** : radar CAPTOR-E AESA, Meteor, Storm Shadow, 21 exemplaires',
  variants_en = E'- **Tranche 1** : initial configuration, air superiority, 28 airframes\n- **Tranche 2** : Paveway air-to-ground capability, Litening III integration\n- **Tranche 3/3A** : CAPTOR-E AESA radar, Meteor, Storm Shadow, 21 airframes'
WHERE name = 'Eurofighter Typhoon Italien';

-- [auto:007] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  description = E'## Genèse\nL''Italie s''engage dès 1983 dans le projet européen de chasseur qui devient l''**Eurofighter**, avec le Royaume-Uni, l''Allemagne et l''Espagne ; la France s''en retire pour lancer le Rafale. L''Aeronautica Militare y voit le successeur de ses **F-104S ASA-M**. Rome détient 21 % de la société Eurofighter GmbH comme du motoriste Eurojet.\n\n## Conception\n**Alenia**, aujourd''hui **Leonardo**, fabrique pour tous les Typhoon l''aile gauche, les volets extérieurs et des tronçons du fuselage arrière, et assemble à Turin-Caselle les avions italiens. Le prototype DA3, construit en Italie, est le premier à voler avec les réacteurs **EJ200**, le 4 juin 1995. L''Italie commande 96 appareils, 82 monoplaces et 14 biplaces, en trois tranches de 28, 47 et 21 avions.\n\n## Carrière opérationnelle\nLe premier Typhoon italien est livré le 19 février 2004 ; le 9° Gruppo du **4° Stormo** de Grosseto remplace ses F-104 à partir du 16 mars et l''Italie déclare la capacité opérationnelle initiale le 16 décembre 2005, la première des quatre nations. Les livraisons s''achèvent en octobre 2020. Le Typhoon arme les Gruppi de Grosseto, de Gioia del Colle (**36° Stormo**), de Trapani (**37° Stormo**) et d''Istrana, tient l''alerte de défense aérienne et couvre aussi le ciel de la Slovénie, de l''Albanie et du Monténégro. Pendant l''**intervention en Libye**, en 2011, il patrouille comme intercepteur au-dessus de la zone d''exclusion aérienne à partir du 29 mars ; quatre appareils figurent dans le dispositif italien. Dans la **guerre contre l''État islamique**, la *Task Group Typhoon* relève les AMX au Koweït le 26 mars 2019 pour des missions de reconnaissance avec la nacelle **RecceLite II** au profit d''*Inherent Resolve*, cède la place aux Tornado en août 2020 et revient à Ali Al Salem en avril 2021. L''Italie participe à la police du ciel balte depuis 2015, en Lituanie et en Estonie, et déploie ses Typhoon en Roumanie en 2019 et en Pologne en 2022. Deux pilotes sont tués, près de Terracina en septembre 2017 et en approche de Trapani en décembre 2022.\n\n## Place dans l''histoire\nLeonardo livre depuis Caselle les 28 Typhoon commandés par le Koweït, dont les deux premiers partent le 14 décembre 2021. Le 24 décembre 2024, l''Italie commande 24 nouveaux Typhoon pour remplacer ses avions de la Tranche 1. À partir de 2035, le type doit laisser la place à l''avion du programme **GCAP**, mené avec le Royaume-Uni et le Japon.',
  description_en = E'## Genesis\nItaly joined the European fighter project that became the **Eurofighter** in 1983, alongside the United Kingdom, Germany and Spain; France left to build the Rafale. The Aeronautica Militare saw it as the successor to its **F-104S ASA-M**. Rome holds 21% of Eurofighter GmbH and of the engine consortium Eurojet.\n\n## Design\n**Alenia**, now **Leonardo**, builds the left wing, outer flaperons and rear fuselage sections for every Typhoon, and assembles the Italian aircraft at Turin-Caselle. The Italian-built DA3 prototype was the first to fly with **EJ200** engines, on 4 June 1995. Italy ordered 96 aircraft, 82 single-seaters and 14 two-seaters, in three tranches of 28, 47 and 21.\n\n## Operational career\nThe first Italian Typhoon was delivered on 19 February 2004. The 9° Gruppo of the **4° Stormo** at Grosseto began replacing its F-104s on 16 March, and Italy declared initial operational capability on 16 December 2005, the first of the four partner nations to do so. Deliveries ended in October 2020. The Typhoon equips the Gruppi at Grosseto, Gioia del Colle (**36° Stormo**), Trapani (**37° Stormo**) and Istrana, stands quick reaction alert and also polices the skies of Slovenia, Albania and Montenegro. During the **Libyan intervention** in 2011 it flew interceptor patrols over the no-fly zone from 29 March, with four aircraft in the Italian contingent. In the **war against the Islamic State**, Task Group Typhoon took over from the AMXs in Kuwait on 26 March 2019, flying reconnaissance with the **RecceLite II** pod for *Inherent Resolve*; it handed over to Tornados in August 2020 and returned to Ali Al Salem in April 2021. Italy has taken part in Baltic Air Policing since 2015, from Lithuania and Estonia, and sent its Typhoons to Romania in 2019 and Poland in 2022. Two pilots have been killed, near Terracina in September 2017 and on approach to Trapani in December 2022.\n\n## Place in history\nLeonardo delivers Kuwait''s 28 Typhoons from Caselle; the first two left on 14 December 2021. On 24 December 2024 Italy ordered 24 new Typhoons to replace its Tranche 1 aircraft. From 2035 the type is due to give way to the aircraft of the **GCAP** programme, shared with the United Kingdom and Japan.'
WHERE name = 'Eurofighter Typhoon Italien';

-- [auto:011] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET youtube_showcase = 'https://www.youtube.com/watch?v=4F-7EbzuUNY'
WHERE name = 'Eurofighter Typhoon Italien';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Eurofighter Typhoon Italien';
