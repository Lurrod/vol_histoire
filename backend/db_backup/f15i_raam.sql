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
    'F-15I Ra''am',
    'F-15I Ra''am',
    'Boeing F-15I Ra''am (Israeli Air Force)',
    'Boeing F-15I Ra''am (Israeli Air Force)',
    'Version israélienne de frappe stratégique longue portée du F-15E Strike Eagle',
    'Israeli long-range strategic strike version of the F-15E Strike Eagle',
    '/assets/airplanes/f15i-raam.jpg',
    'Le F-15I Ra''am ("Tonnerre" en hébreu) est la version israélienne du F-15E Strike Eagle livrée entre 1998 et 1999 (25 appareils). Commandé après la Guerre du Golfe et les tirs Scud irakiens de 1991, le Ra''am est conçu pour la frappe stratégique à très longue portée (Iran) avec une suite avionique israélienne spécifique (radar AN/APG-70I amélioré par Elta, suite EW autonome, liaisons israéliennes, compatibilité missiles Popeye et Rampage). Escadron 69 ("Hammers") à la base de Hatzerim. Rôle clé dans l''opération Orchard (bombardement du réacteur syrien d''Al-Kibar en 2007) et contre les dépôts iraniens en Syrie.',
    'The F-15I Ra''am ("Thunder" in Hebrew) is the Israeli version of the F-15E Strike Eagle delivered between 1998 and 1999 (25 aircraft). Ordered after the Gulf War and the 1991 Iraqi Scud strikes, the Ra''am is designed for very long-range strategic strike (Iran) with an Israeli-specific avionics suite (AN/APG-70I radar upgraded by Elta, autonomous EW suite, Israeli data links, Popeye and Rampage missile compatibility). 69th Squadron ("Hammers") at Hatzerim. Key role in Operation Orchard (bombing of the Syrian Al-Kibar reactor in 2007) and against Iranian depots in Syria.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1993-01-01',
    '1997-09-12',
    '1998-01-19',
    2655.0,
    4445.0,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM tech WHERE name = 'Radar AN/APG-63')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'M61 Vulcan')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'Python 5')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'Popeye')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'Spice')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'GBU-31 JDAM')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'Mk 84')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'AGM-84 Harpoon')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'Rampage')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM armement WHERE name = 'Popeye Turbo'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM missions WHERE name = 'Frappe stratégique')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 19.43, wingspan = 13.05, height = 5.63, wing_area = 56.50,
  empty_weight = 14300, mtow = 36741, service_ceiling = 18288, climb_rate = 255,
  combat_radius = NULL, crew = 2, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'Pratt & Whitney F100-PW-229', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 79.6, thrust_wet = 129.4,
  production_start = 1998, production_end = 1999, units_built = 25,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Boeing_F-15E_Strike_Eagle',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Boeing_F-15E_Strike_Eagle#F-15I_Ra''am'
WHERE name = 'F-15I Ra''am';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 94000000, unit_cost_year = 1998,
  manufacturer_page = 'https://www.boeing.com/defense/f-15/',
  variants    = E'- **F-15I Ra''am** : version israélienne du F-15E Strike Eagle (25 appareils)\n- Différences ISE (Israel-Specific Enhancement) : suite EW israélienne autonome (Elisra SPS-2110), radar AN/APG-70I upgradé par Elta, IRST Tamam, liaisons Mike 4, cryptographie indépendante\n- Compatibilité unique : missiles Popeye AGM-142 Have Nap, Popeye Turbo (portée 1500 km), Rampage, Rocks\n- Escadron 69 "Hammers" à la base de Hatzerim (unique escadron Ra''am)',
  variants_en = E'- **F-15I Ra''am** : Israeli version of the F-15E Strike Eagle (25 aircraft)\n- ISE (Israel-Specific Enhancement) differences: autonomous Israeli EW suite (Elisra SPS-2110), AN/APG-70I radar upgraded by Elta, Tamam IRST, Mike 4 data links, independent cryptography\n- Unique compatibility: Popeye AGM-142 Have Nap missiles, Popeye Turbo (1,500 km range), Rampage, Rocks\n- 69th "Hammers" squadron at Hatzerim base (unique Ra''am squadron)'
WHERE name = 'F-15I Ra''am';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nLa **guerre du Golfe** de 1991 et les Scud irakiens tombés sur Israël convainquent l''armée de l''air israélienne qu''il lui faut un avion de frappe à très long rayon d''action. Lockheed propose un F-16, McDonnell Douglas le F/A-18 et le **F-15E Strike Eagle**. Le 27 janvier 1994, Israël annonce l''achat de 21 F-15E modifiés, désignés **F-15I** et baptisés **Ra''am** (« Tonnerre ») ; Washington autorise en mai la vente de 25 avions, et quatre de plus sont commandés en novembre 1995.\n\n## Conception\nLe Ra''am garde la cellule biplace et les réacteurs F100-PW-229 du Strike Eagle, mais reçoit des équipements israéliens : suite de guerre électronique **Elisra**, centrale inertielle à GPS intégré, viseur de casque **DASH** auquel tous les capteurs peuvent être asservis, missiles **Python**. Son radar APG-70I est une version d''exportation à résolution réduite. Livré à partir de janvier 1998, il équipe l''**escadron 69**, les « Marteaux », qui volait jusque-là sur F-4 Phantom.\n\n## Carrière opérationnelle\nDans le **conflit israélo-arabe**, son raid le plus connu est l''opération *Orchard* : le 6 septembre 2007, des F-15I armés de bombes guidées laser détruisent le réacteur syrien en construction d''**Al-Kibar**, près de Deir ez-Zor. Pendant la **guerre civile syrienne**, des responsables américains cités par NBC News lui attribuent les frappes du 29 avril 2018 contre des forces iraniennes et pro-iraniennes de la 47e brigade près de Hama ; Moscou accuse aussi deux F-15 israéliens d''avoir tiré huit missiles sur la base T-4 le 9 avril.\n\nLa **guerre Israël-Hamas** l''engage dès 2023 : début novembre, le commandant de l''aviation, **Tomer Bar**, mène lui-même une frappe sur Gaza à bord d''un F-15I de l''escadron 69. Le 27 septembre 2024, au moins huit F-15I bombardent le quartier général souterrain du **Hezbollah** à Beyrouth et tuent Hassan Nasrallah. Dans la **guerre Iran-Israël**, à partir du 13 juin 2025, les Marteaux frappent l''Iran à longue distance, armés selon les photos de l''armée de deux à quatre bombes guidées **SPICE 1000** ou de petites bombes GBU-39.\n\n## Place dans l''histoire\nLe Ra''am n''a jamais équipé qu''un seul escadron. Israël approuve en janvier 2016 sa modernisation : renforts de structure, radar à antenne active, avionique et armements nouveaux. En novembre 2024, le ministère de la Défense signe pour 25 **F-15IA**, dérivés du F-15EX, avec une option sur autant d''appareils et des livraisons prévues à partir de 2031 ; le Pentagone attribue le contrat correspondant à Boeing fin décembre 2025.',
  description_en = E'## Genesis\nThe 1991 **Gulf War** and the Iraqi Scuds that fell on Israel convinced the Israeli Air Force that it needed a very long-range strike aircraft. Lockheed offered an F-16, McDonnell Douglas the F/A-18 and the **F-15E Strike Eagle**. On 27 January 1994 Israel announced the purchase of 21 modified F-15Es, designated **F-15I** and named **Ra''am** ("Thunder"); in May Washington authorised the sale of 25 aircraft, and four more were ordered in November 1995.\n\n## Design\nThe Ra''am kept the Strike Eagle''s two-seat airframe and F100-PW-229 engines but received Israeli equipment: an **Elisra** electronic warfare suite, an inertial system with embedded GPS, the **DASH** helmet sight to which every sensor can be slaved, and **Python** missiles. Its APG-70I radar is an export version with reduced resolution. Delivered from January 1998, it equipped **No. 69 Squadron**, "The Hammers", which had previously flown the F-4 Phantom.\n\n## Operational career\nIn the **Arab-Israeli conflict**, its best-known raid is Operation *Orchard*: on 6 September 2007 F-15Is armed with laser-guided bombs destroyed the Syrian reactor under construction at **Al-Kibar**, near Deir ez-Zor. During the **Syrian civil war**, US officials quoted by NBC News credited it with the strikes of 29 April 2018 on Iranian and pro-Iranian forces at the 47th Brigade base near Hama; Moscow also blamed two Israeli F-15s for firing eight missiles at T-4 air base on 9 April.\n\nThe **Israel-Hamas war** brought it into action from 2023: in early November the air force commander, **Tomer Bar**, personally flew a strike on Gaza in a No. 69 Squadron F-15I. On 27 September 2024 at least eight F-15Is bombed **Hezbollah**''s underground headquarters in Beirut, killing Hassan Nasrallah. In the **Iran-Israel war**, from 13 June 2025, the Hammers flew long-range strikes on Iran, armed, according to Israeli military photos, with two to four **SPICE 1000** guided bombs or GBU-39 small-diameter bombs.\n\n## Place in history\nThe Ra''am has only ever equipped a single squadron. In January 2016 Israel approved an upgrade covering structural work, an AESA radar, new avionics and weapons. In November 2024 the Ministry of Defense signed for 25 **F-15IAs**, derived from the F-15EX, with an option for as many again and deliveries planned from 2031; the Pentagon awarded Boeing the matching contract at the end of December 2025.'
WHERE name = 'F-15I Ra''am';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-15I Ra''am';
