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
    'F-16I Sufa',
    'F-16I Sufa',
    'Lockheed Martin F-16I Sufa / Block 52+ (Israeli Air Force)',
    'Lockheed Martin F-16I Sufa / Block 52+ (Israeli Air Force)',
    'Version israélienne du F-16D Block 52+, optimisée pour la frappe longue portée',
    'Israeli version of the F-16D Block 52+, optimised for long-range strike',
    '/assets/airplanes/f16i-sufa.jpg',
    'Le F-16I Sufa ("Tempête" en hébreu) est la variante israélienne du F-16D Block 52+ livrée à partir de 2004 (101 appareils). Biplace dotée d''une suite avionique intégralement israélienne — ordinateur de mission Elbit, suite EW Elisra SPS-3000, liaison de données Elbit, HUD et casque DASH — ainsi que de réservoirs dorsaux Conformal Fuel Tanks augmentant l''autonomie à plus de 3700 km. Moteur Pratt & Whitney F100-PW-229 de 129 kN. Largement engagée contre les dépôts du Hezbollah et les convois iraniens en Syrie depuis 2013. Escadrons 201 ("The One"), 107 ("Knights of the Orange Tail") et 119 ("Bat").',
    'The F-16I Sufa ("Storm" in Hebrew) is the Israeli variant of the F-16D Block 52+ delivered from 2004 (101 aircraft). Two-seater with an entirely Israeli avionics suite — Elbit mission computer, Elisra SPS-3000 EW suite, Elbit data link, HUD and DASH helmet — plus Conformal Fuel Tanks boosting range beyond 3,700 km. Pratt & Whitney F100-PW-229 engine of 129 kN. Widely engaged against Hezbollah depots and Iranian convoys in Syria since 2013. 201st ("The One"), 107th ("Knights of the Orange Tail") and 119th ("Bat") squadrons.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1999-01-01',
    '2003-12-23',
    '2004-02-19',
    2120.0,
    3700.0,
    (SELECT id FROM manufacturer WHERE code = 'LM'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM tech WHERE name = 'Radar AN/APG-68')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'M61 Vulcan')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'Python 5')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'Derby')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'Popeye')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'Spice')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'GBU-31 JDAM')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'Rampage')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM armement WHERE name = 'Delilah'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.04, wingspan = 9.96, height = 5.10, wing_area = 27.87,
  empty_weight = 9207, mtow = 21772, service_ceiling = 15240, climb_rate = 254,
  combat_radius = 1740, crew = 2, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'Pratt & Whitney F100-PW-229', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 79.1, thrust_wet = 129.4,
  production_start = 2004, production_end = 2009, units_built = 102,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/General_Dynamics_F-16_Fighting_Falcon',
  wikipedia_en = 'https://en.wikipedia.org/wiki/General_Dynamics_F-16_Fighting_Falcon#F-16I'
WHERE name = 'F-16I Sufa';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 70000000, unit_cost_year = 2004,
  manufacturer_page = 'https://www.lockheedmartin.com/en-us/products/f-16.html',
  variants    = E'- **F-16I Sufa** : biplace F-16D Block 52+ avec réservoirs dorsaux CFT (Conformal Fuel Tanks) — 101 appareils\n- Différences ISE : ordinateur de mission Elbit, suite EW Elisra SPS-3000, liaison de données Elbit, HUD et casque DASH-IV, radar AN/APG-68(V)9, compatibilité missiles Rafael (Python 5, Derby, Spice)\n- Escadrons : 201 "The One" (Ramon), 107 "Knights of the Orange Tail" (Hatzerim), 119 "Bat" (Ramon), 253 "Negev" (Ramon), 105 "Scorpion" (Hatzerim)',
  variants_en = E'- **F-16I Sufa** : two-seat F-16D Block 52+ with dorsal CFT (Conformal Fuel Tanks) — 101 aircraft\n- ISE differences: Elbit mission computer, Elisra SPS-3000 EW suite, Elbit data link, HUD and DASH-IV helmet, AN/APG-68(V)9 radar, Rafael missile compatibility (Python 5, Derby, Spice)\n- Squadrons: 201 "The One" (Ramon), 107 "Knights of the Orange Tail" (Hatzerim), 119 "Bat" (Ramon), 253 "Negev" (Ramon), 105 "Scorpion" (Hatzerim)'
WHERE name = 'F-16I Sufa';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nÀ la fin des années 1990, Israël cherche un successeur au **F-4E Kurnass** pour la frappe à long rayon d''action. Après un appel d''offres lancé en septembre 1997, il retient en juillet 1999 le F-16 plutôt que le F-15I. Le contrat *Peace Marble V* est signé le 14 janvier 2000 et complété le 19 décembre 2001 : 102 biplaces F-16D Block 52+, pour environ 4,5 milliards de dollars.\n\n## Conception\nBaptisé **Sufa** (« Tempête »), l''avion garde le réacteur **Pratt & Whitney F100-PW-229**, commun avec le F-15I, et le radar APG-68(V)9, mais près de la moitié de son avionique est israélienne : viseur de casque, collimateur et calculateurs **Elbit**, leurre remorqué, missile **Python 5** de Rafael. Des réservoirs conformes d''IAI allongent son rayon d''action, au prix d''une aérodynamique moins favorable selon ses équipages. En place arrière, le navigateur conduit capteurs et armement. Le premier exemplaire vole le 23 décembre 2003 et les deux premiers se posent à Ramon en février 2004.\n\n## Carrière opérationnelle\nPendant la **guerre du Liban de 2006**, il frappe dès les premiers jours avec des bombes guidées GBU-31 et GBU-38 ; un F-16I est perdu au décollage sur une panne, son équipage s''éjectant indemne. Dans le **conflit israélo-arabe**, il escorte en septembre 2007 le raid *Orchard* contre le réacteur syrien d''Al-Kibar. Pendant la **guerre civile syrienne**, il frappe positions iraniennes et syriennes ; le 10 février 2018, au retour d''un raid lancé après l''intrusion d''un drone iranien, l''un d''eux est abattu par un missile S-200 selon Tsahal, et ses deux aviateurs s''éjectent au-dessus d''Israël. Dans la **guerre Israël-Hamas**, un navigateur dit avoir effectué de 100 à 150 vols au-dessus de Gaza en deux ans ; le 20 juillet 2024, des F-16I ravitaillés par des KC-707 participent au raid sur le port yéménite de Hodeïda. En juin 2025, pendant la **guerre Iran-Israël**, ceux de l''escadron 119 (« la Chauve-souris ») frappent Natanz dès le premier jour, et d''autres, armés de bombes GBU-39 ou SPICE 1000, prennent part aux vagues suivantes. En octobre 2016, un pilote est tué lorsque son appareil prend feu à l''atterrissage à Ramon.\n\n## Place dans l''histoire\nLes livraisons s''achèvent en 2009. Basés à Ramon et à Hatzerim, les Sufa forment la plus nombreuse flotte de frappe de Tsahal, aux côtés des F-15I Ra''am et des F-35I **Adir** reçus à partir de 2016.',
  description_en = E'## Genesis\nIn the late 1990s Israel needed a successor to the **F-4E Kurnass** for long-range strike. After a requirement issued in September 1997, it chose the F-16 over the F-15I in July 1999. The *Peace Marble V* contract was signed on 14 January 2000 and extended on 19 December 2001, for 102 two-seat F-16D Block 52+ aircraft worth about USD 4.5 billion.\n\n## Design\nNamed **Sufa** ("Storm"), the aircraft kept the **Pratt & Whitney F100-PW-229** engine shared with the F-15I and the APG-68(V)9 radar, but about half of its avionics are Israeli: **Elbit** helmet sight, head-up display and computers, a towed decoy and Rafael''s **Python 5** missile. IAI conformal fuel tanks extend its range, at some cost in handling according to its crews. The back-seat navigator runs the sensors and weapons. The first aircraft flew on 23 December 2003 and the first two landed at Ramon in February 2004.\n\n## Operational career\nIn the **2006 Lebanon War** it struck from the first days with GBU-31 and GBU-38 guided bombs; one F-16I was lost on take-off after a failure, its crew ejecting unhurt. In the wider **Arab-Israeli conflict**, it escorted the *Orchard* raid on Syria''s Al-Kibar reactor in September 2007. During the **Syrian civil war** it hit Iranian and Syrian positions; on 10 February 2018, returning from a raid launched after an Iranian drone incursion, one was shot down by a Syrian S-200 missile according to the IDF, and both crew ejected over Israel. In the **Israel-Hamas war**, one navigator said he flew 100 to 150 sorties over Gaza in two years; on 20 July 2024, F-16Is refuelled by KC-707s took part in the raid on the Yemeni port of Hodeidah. In June 2025, in the **Iran-Israel war**, jets of 119 Squadron ("The Bat") struck Natanz on the first day, and others carrying GBU-39 small bombs or SPICE 1000 joined the later waves. In October 2016 a pilot was killed when his aircraft caught fire landing at Ramon.\n\n## Place in history\nDeliveries ended in 2009. Based at Ramon and Hatzerim, the Sufas form the IDF''s largest strike fleet, alongside the F-15I Ra''am and the F-35I **Adir** delivered from 2016.'
WHERE name = 'F-16I Sufa';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-16I Sufa';
