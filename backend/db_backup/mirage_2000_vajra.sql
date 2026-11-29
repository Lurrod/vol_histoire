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
    'Mirage 2000H Vajra',
    'Mirage 2000H Vajra',
    'Dassault Mirage 2000H/TH Vajra (Indian Air Force)',
    'Dassault Mirage 2000H/TH Vajra (Indian Air Force)',
    'Version indienne du Mirage 2000 pour l''Indian Air Force',
    'Indian variant of the Mirage 2000 for the Indian Air Force',
    '/assets/airplanes/mirage-2000h-vajra.jpg',
    'Le Mirage 2000H Vajra ("Foudre du ciel" en sanskrit) est la variante indienne du Mirage 2000 livrée entre 1985 et 1988 à l''Indian Air Force (59 appareils). Star de la campagne de Kargil en 1999 où il a frappé avec précision les positions pakistanaises retranchées dans l''Himalaya grâce aux bombes guidées laser Matra. Modernisé entre 2015 et 2021 au standard Mirage 2000I (MICA, Damocles, RDY-2), il constitue l''une des principales capacités de précision de l''IAF.',
    'The Mirage 2000H Vajra ("Thunderbolt of the sky" in Sanskrit) is the Indian variant of the Mirage 2000 delivered between 1985 and 1988 to the Indian Air Force (59 aircraft). Star of the 1999 Kargil campaign where it struck Pakistani positions entrenched in the Himalayas with precision using Matra laser-guided bombs. Upgraded between 2015 and 2021 to the Mirage 2000I standard (MICA, Damocles, RDY-2), it remains one of the IAF''s main precision-strike capabilities.',
    (SELECT id FROM countries WHERE code = 'IND'),
    '1982-01-01',
    '1984-10-25',
    '1985-06-29',
    2336.0,
    3335.0,
    (SELECT id FROM manufacturer WHERE code = 'DAS'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM tech WHERE name = 'Radar RDM/RDI')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'DEFA 554')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'Matra R550 Magic')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'Matra Super 530D')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'MICA IR')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'MICA EM')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'AS-30L')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM armement WHERE name = 'Bombe lisse 500 kg'));

-- Insertion des guerres

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'Mirage 2000H Vajra'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 14.36, wingspan = 9.13, height = 5.20, wing_area = 41.00,
  empty_weight = 7500, mtow = 17000, service_ceiling = 17060, climb_rate = 285,
  combat_radius = 1550, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.6,
  engine_name = 'SNECMA M53-P2', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 64.33, thrust_wet = 95.12,
  production_start = 1985, production_end = 1988, units_built = 59,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Dassault_Mirage_2000',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Dassault_Mirage_2000#Indian_variants'
WHERE name = 'Mirage 2000H Vajra';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 23000000, unit_cost_year = 1985,
  manufacturer_page = 'https://www.dassault-aviation.com/fr/defense/mirage-2000/',
  variants    = E'- **Mirage 2000H** : monoplace livraison initiale (40 appareils, 1985-1988)\n- **Mirage 2000TH** : biplace d''entraînement (9 appareils)\n- **Mirage 2000I/TI** : modernisation 2015-2021 au standard -5 Mk2 (MICA IR/EM, Damocles, RDY-2, avionique HUD-NG)\n- Cellules 2 escadrons (No. 1 "Tigers" et No. 7 "Battleaxes") à Gwalior',
  variants_en = E'- **Mirage 2000H** : single-seat initial delivery (40 aircraft, 1985-1988)\n- **Mirage 2000TH** : two-seat trainer (9 aircraft)\n- **Mirage 2000I/TI** : 2015-2021 upgrade to -5 Mk2 standard (MICA IR/EM, Damocles, RDY-2, HUD-NG avionics)\n- 2 squadrons (No. 1 "Tigers" and No. 7 "Battleaxes") at Gwalior'
WHERE name = 'Mirage 2000H Vajra';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nEn 1981, le Pakistan obtient des États-Unis des **F-16**. L''Inde, dont les pilotes ont essayé le **Mirage 2000** en décembre 1980, cherche une parade rapide : en avril 1982, elle signe pour 36 monoplaces 2000H et 4 biplaces 2000TH, avec une option de production sous licence de 110 appareils qui ne sera jamais levée, New Delhi lui préférant le MiG-27.\n\n## Conception\nLe Mirage 2000 associe une aile delta à des commandes de vol électriques, qui pilotent une cellule volontairement instable, et un réacteur **SNECMA M53-P2**. Les avions indiens reçoivent le radar RDM ; les derniers livrés en ont une version améliorée.\n\n## Carrière opérationnelle\nLes sept premiers arrivent le 29 juin 1985 et entrent en service à l''escadron n° 7, à **Gwalior**, sous le nom de **Vajra**, la foudre du dieu Indra. L''escadron n° 1 suit en janvier 1986, et une seconde commande de neuf appareils est livrée en 1987-1988. Les Mirage escortent les transports de l''opération *Poomalai* au Sri Lanka en 1987, puis les Il-76 envoyés aux Maldives lors de la tentative de coup d''État de 1988.\n\nPendant la **guerre de Kargil**, en 1999, il faut adapter les avions en hâte aux bombes guidées laser et à la nacelle israélienne **Litening**. À partir du 30 mai, les escadrons n° 1 et 7 totalisent 514 sorties d''escorte et de frappe ; avec des Paveway II, ils détruisent le dépôt de Muntho Dhalo le 17 juin et les postes de commandement de Tiger Hill le 24, sans franchir la ligne de contrôle. Le 26 février 2019, au début du **conflit indo-pakistanais de 2019**, douze Mirage 2000 franchissent au contraire cette ligne et larguent des bombes guidées **Spice 2000** sur un camp présumé du Jaish-e-Mohammed près de Balakot : aucun avion de combat indien n''était entré au Pakistan depuis 1971. Le lendemain, les Mirage comptent parmi les intercepteurs lancés contre le raid pakistanais. Pendant le **conflit indo-pakistanais de 2025**, au moins un Mirage 2000 tombe vraisemblablement le 7 mai près de Pampore : le Washington Post lui attribue un réservoir retrouvé à Wuyan, et le chef de l''armée de l''air française dit avoir vu la preuve de sa perte, que l''Inde ne confirme pas.\n\n## Place dans l''histoire\nDix appareils supplémentaires sont approuvés en 2004. En juillet 2011, l''Inde engage 1,6 milliard d''euros pour porter 51 avions au standard **Mirage 2000I/TI** ; les deux premiers, modernisés en France, reviennent en mars 2015, les autres passant par les ateliers de HAL. En septembre 2021, New Delhi rachète à la France 24 Mirage 2000 retirés, environ un million d''euros pièce, surtout pour en tirer des pièces.',
  description_en = E'## Genesis\nIn 1981 Pakistan secured **F-16s** from the United States. India, whose pilots had evaluated the **Mirage 2000** in December 1980, wanted a quick answer: in April 1982 it signed for 36 single-seat 2000Hs and 4 two-seat 2000THs, with an option to licence-build 110 more that was never taken up, New Delhi preferring the MiG-27.\n\n## Design\nThe Mirage 2000 combines a delta wing, fly-by-wire controls that fly a deliberately unstable airframe, and a **SNECMA M53-P2** engine. The Indian aircraft received the RDM radar, the last ones delivered an improved version of it.\n\n## Operational career\nThe first seven arrived on 29 June 1985 and entered service with No. 7 Squadron at **Gwalior** as the **Vajra**, the thunderbolt of the god Indra. No. 1 Squadron followed in January 1986, and a second order for nine aircraft was delivered in 1987-88. The Mirages escorted the transports of Operation *Poomalai* over Sri Lanka in 1987, then the Il-76s sent to the Maldives during the 1988 coup attempt.\n\nIn the **Kargil War** of 1999 the aircraft had to be hastily adapted to laser-guided bombs and the Israeli **Litening** pod. From 30 May Nos. 1 and 7 Squadrons flew 514 escort and strike sorties; with Paveway IIs they destroyed the Muntho Dhalo depot on 17 June and the Tiger Hill command bunkers on the 24th, without crossing the Line of Control. On 26 February 2019, at the start of the **2019 India-Pakistan standoff**, twelve Mirage 2000s did cross that line and dropped **Spice 2000** guided bombs on a suspected Jaish-e-Mohammed camp near Balakot: no Indian combat aircraft had entered Pakistan since 1971. The next day the Mirages were among the interceptors scrambled against the Pakistani raid. In the **2025 India-Pakistan conflict**, at least one Mirage 2000 was probably lost near Pampore on 7 May: the Washington Post attributes to it a fuel tank found at Wuyan, and the French air force chief said he had seen evidence of the loss, which India has not confirmed.\n\n## Place in history\nTen more aircraft were approved in 2004. In July 2011 India committed €1.6 billion to bring 51 aircraft up to **Mirage 2000I/TI** standard; the first two, upgraded in France, returned in March 2015, the rest going through HAL''s workshops. In September 2021 New Delhi bought 24 retired Mirage 2000s from France at about €1 million each, mainly to strip them for spares.'
WHERE name = 'Mirage 2000H Vajra';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Mirage 2000H Vajra';
