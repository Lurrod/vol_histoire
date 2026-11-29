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
    'Su-30MKI',
    'Su-30MKI',
    'Sukhoi Su-30MKI Flanker-H (Indian Air Force)',
    'Sukhoi Su-30MKI Flanker-H (Indian Air Force)',
    'Chasseur multirôle biplace super-maniable russo-indien à poussée vectorielle',
    'Indo-Russian super-maneuverable two-seat multirole fighter with thrust vectoring',
    '/assets/airplanes/su-30-mki.jpg',
    'Le Su-30MKI ("Modernizirovanniy Kommercheskiy Indiski") est une version profondément modernisée du Sukhoi Su-30 conçue spécifiquement pour l''Indian Air Force avec des apports français (avionique Thales), israéliens (EW Elta, radar LITENING), russes (AL-31FP à poussée vectorielle 2D, N011M Bars) et indiens (intégration HAL). Produit sous licence par HAL à Nashik. Colonne vertébrale de l''IAF avec plus de 270 appareils en service depuis 2002, capable d''emporter le missile supersonique BrahMos-A.',
    'The Su-30MKI ("Modernizirovanniy Kommercheskiy Indiski") is a deeply modernised version of the Sukhoi Su-30 designed specifically for the Indian Air Force with contributions from France (Thales avionics), Israel (Elta EW, LITENING radar), Russia (AL-31FP with 2D thrust vectoring, N011M Bars) and India (HAL integration). Produced under licence by HAL at Nashik. Backbone of the IAF with over 270 aircraft in service since 2002, capable of carrying the supersonic BrahMos-A missile.',
    (SELECT id FROM countries WHERE code = 'IND'),
    '1996-01-01',
    '2000-11-01',
    '2002-09-27',
    2120.0,
    3000.0,
    (SELECT id FROM manufacturer WHERE code = 'SUK'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Aile en flèche avec canards')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Moteurs à poussée vectorielle')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Réacteur AL-31F')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Radar N011M Bars')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'GSh-30-1')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'R-73')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'R-77')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'R-27R')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'Kh-29L')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'Kh-31A')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'KAB-500L')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'KAB-1500L')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'FAB-500')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'Astra Mk1')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM armement WHERE name = 'BrahMos-A'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM missions WHERE name = 'Frappe stratégique')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Su-30MKI'), (SELECT id FROM missions WHERE name = 'Attaque antinavire'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 21.94, wingspan = 14.70, height = 6.35, wing_area = 62.00,
  empty_weight = 18400, mtow = 38800, service_ceiling = 17300, climb_rate = 305,
  combat_radius = 1500, crew = 2, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'AL-31FP à poussée vectorielle', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 75.0, thrust_wet = 122.58,
  production_start = 1997, production_end = NULL, units_built = 272,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Sukhoi_Su-30MKI',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Sukhoi_Su-30MKI'
WHERE name = 'Su-30MKI';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 63000000, unit_cost_year = 2010,
  manufacturer_page = 'https://www.sukhoi.org/',
  variants    = E'- **Su-30MKI** : version initiale, livrée par Sukhoi (18 appareils)\n- **Su-30MKI produit par HAL** : 254 appareils construits sous licence à Nashik\n- **Super Sukhoi** : upgrade en cours avec radar Virupaksha AESA, BrahMos-NG, Meteor, GaN\n- Avionique Thales (HUD), EW Elta (EL/L-8222), MFD israéliens',
  variants_en = E'- **Su-30MKI** : initial variant, delivered by Sukhoi (18 aircraft)\n- **Su-30MKI built by HAL** : 254 aircraft built under licence at Nashik\n- **Super Sukhoi** : ongoing upgrade with Virupaksha AESA radar, BrahMos-NG, Meteor, GaN\n- Thales avionics (HUD), Elta EW (EL/L-8222), Israeli MFDs'
WHERE name = 'Su-30MKI';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nLe 30 novembre 1996, l''Inde signe avec **Sukhoi** un contrat de 1,462 milliard de dollars pour cinquante chasseurs construits en Russie, livrables en cinq lots. Les deux premiers, de huit et dix avions, sont des Su-30K sans plans canards ; les suivants doivent atteindre le standard **MKI** (« modernisé, commercial, indien »), défini avec l''armée de l''air indienne. En octobre 2000, un protocole prévoit la construction sous licence de 140 appareils par **HAL**, et l''accord de transfert complet de technologie est conclu à Irkoutsk en décembre.\n\n## Conception\nLe MKI garde la grande cellule biplace du Flanker et y ajoute des plans canards et des réacteurs **AL-31FP** à tuyères orientables, qui lui donnent une grande maniabilité à basse vitesse. Son avionique réunit plusieurs pays : radar russe **N011M Bars**, équipements de navigation, de visualisation, de ciblage et de guerre électronique venus d''Inde, d''Israël (brouilleur **Elta EL/M-8222**), de France et d''Afrique du Sud.\n\n## Carrière opérationnelle\nLe premier MKI construit en Russie entre en service en 2002, puis HAL prend le relais à Nashik. Des commandes de 40 appareils en 2007 et de 42 en 2012 portent le total à 272. Le 22 novembre 2017, l''un d''eux tire pour la première fois en vol un missile de croisière supersonique **BrahMos** ; l''escadron n° 222, à Thanjavur, en est ensuite doté.\n\nPendant le **conflit indo-pakistanais de 2019**, des Su-30MKI couvrent le 26 février le raid des Mirage 2000 sur Balakot. Le lendemain, selon l''IAF, deux d''entre eux en patrouille esquivent ou brouillent plusieurs missiles AMRAAM tirés par des F-16 pakistanais ; le Pakistan affirme en avoir abattu un, ce que l''Inde dément, sa seule perte confirmée ce jour-là étant un MiG-21. Pendant le **conflit indo-pakistanais de 2025**, des Su-30MKI tirent le 10 mai le BrahMos contre les bases aériennes pakistanaises, premier emploi du missile au combat selon l''IAF ; le Pakistan affirme en avoir abattu un le 7 mai, ce que l''Inde ne confirme pas.\n\n## Place dans l''histoire\nEn mars 2026, quatorze Su-30MKI avaient été perdus dans des accidents. Douze appareils supplémentaires sont commandés à HAL en décembre 2024, pour 13 500 crores de roupies. Le 30 novembre 2023, le Conseil des acquisitions de défense approuve le principe de la modernisation **Super Sukhoi** (radar AESA, nouvelle guerre électronique, armes à longue portée), qui doit prolonger la vie des avions de trente ans ; en février 2026, le comité ministériel de sécurité ne l''a pas encore validée.',
  description_en = E'## Genesis\nOn 30 November 1996 India signed a $1.462 billion contract with **Sukhoi** for fifty Russian-built fighters, to be delivered in five batches. The first two, of eight and ten aircraft, were Su-30Ks without canards; the rest were to reach the **MKI** standard ("modernised, commercial, Indian"), defined together with the Indian Air Force. In October 2000 a memorandum provided for 140 aircraft to be licence-built by **HAL**, and the full technology transfer agreement was concluded at Irkutsk in December.\n\n## Design\nThe MKI keeps the Flanker''s large two-seat airframe and adds canard foreplanes and **AL-31FP** engines with thrust-vectoring nozzles, giving it great agility at low speed. Its avionics come from several countries: the Russian **N011M Bars** radar, and navigation, display, targeting and electronic warfare equipment from India, Israel (the **Elta EL/M-8222** jammer), France and South Africa.\n\n## Operational career\nThe first Russian-built MKI entered service in 2002, and HAL then took over production at Nashik. Orders for 40 aircraft in 2007 and 42 in 2012 brought the total to 272. On 22 November 2017 one became the first to air-launch a supersonic **BrahMos** cruise missile; No. 222 Squadron at Thanjavur was later equipped with the weapon.\n\nDuring the **2019 India-Pakistan standoff**, Su-30MKIs covered the Mirage 2000 raid on Balakot on 26 February. The next day, according to the IAF, two of them on patrol dodged or jammed several AMRAAMs fired by Pakistani F-16s; Pakistan claims to have shot one down, which India denies, its only confirmed loss that day being a MiG-21. In the **2025 India-Pakistan conflict**, Su-30MKIs fired BrahMos missiles at Pakistani air bases on 10 May, the weapon''s combat debut according to the IAF; Pakistan claims to have shot one down on 7 May, which India has not confirmed.\n\n## Place in history\nBy March 2026 fourteen Su-30MKIs had been lost in accidents. Twelve more were ordered from HAL in December 2024 for ₹13,500 crore. On 30 November 2023 the Defence Acquisition Council approved in principle the **Super Sukhoi** upgrade (AESA radar, new electronic warfare suite, long-range weapons), meant to extend the aircraft''s life by thirty years; as of February 2026 the Cabinet Committee on Security had not yet cleared it.'
WHERE name = 'Su-30MKI';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Su-30MKI';
