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
    'Jaguar IS',
    'Jaguar IS',
    'SEPECAT Jaguar IS/IM DARIN III (Indian Air Force)',
    'SEPECAT Jaguar IS/IM DARIN III (Indian Air Force)',
    'Version indienne du SEPECAT Jaguar, avion d''attaque au sol biplace',
    'Indian variant of the SEPECAT Jaguar, two-seat ground attack aircraft',
    '/assets/airplanes/sepecat-jaguar-is.jpg',
    'Le Jaguar IS (Indian Strike) est la version indienne du SEPECAT Jaguar fabriquée sous licence par HAL à partir de 1981 (161 appareils). Pierre angulaire de la frappe conventionnelle à basse altitude de l''IAF, il a été successivement modernisé aux standards DARIN (Display Attack Ranging Inertial Navigation) I, II et III, ce dernier introduisant un radar EL/M-2052 AESA, une nouvelle avionique et des missiles air-air modernes (ASRAAM). Maritime Jaguar IM équipé de radars Agave pour la lutte antinavire. Retrait progressif à partir de 2030, remplacement par Tejas Mk2.',
    'The Jaguar IS (Indian Strike) is the Indian variant of the SEPECAT Jaguar built under licence by HAL from 1981 (161 aircraft). Cornerstone of the IAF''s low-altitude conventional strike, it was successively upgraded to the DARIN (Display Attack Ranging Inertial Navigation) I, II and III standards, the latter introducing an EL/M-2052 AESA radar, new avionics and modern air-to-air missiles (ASRAAM). Maritime Jaguar IM equipped with Agave radars for anti-ship warfare. Progressive retirement from 2030, replacement by Tejas Mk2.',
    (SELECT id FROM countries WHERE code = 'IND'),
    '1975-01-01',
    '1979-03-31',
    '1981-07-27',
    1699.0,
    3524.0,
    (SELECT id FROM manufacturer WHERE code = 'HAL'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM tech WHERE name = 'Réacteur Rolls-Royce/Turbomeca Adour')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM tech WHERE name = 'Système de navigation et d''attaque intégré')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'ADEN 30 mm')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'ASRAAM')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'Sea Eagle')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'Bombe lisse 500 kg')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM armement WHERE name = 'Bombe lisse 1000 kg'));

-- Insertion des guerres

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM missions WHERE name = 'Attaque antinavire')),
((SELECT id FROM airplanes WHERE name = 'Jaguar IS'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 16.83, wingspan = 8.69, height = 4.89, wing_area = 24.00,
  empty_weight = 7000, mtow = 15700, service_ceiling = 14000, climb_rate = 213,
  combat_radius = 908, crew = 1, g_limit_pos = 8.6, g_limit_neg = -3.6,
  engine_name = 'Rolls-Royce/Turbomeca Adour Mk 811 / Mk 821', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 24.4, thrust_wet = 37.4,
  production_start = 1979, production_end = 2014, units_built = 161,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/SEPECAT_Jaguar',
  wikipedia_en = 'https://en.wikipedia.org/wiki/SEPECAT_Jaguar'
WHERE name = 'Jaguar IS';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 35000000, unit_cost_year = 1995,
  manufacturer_page = 'https://hal-india.co.in/',
  variants    = E'- **Jaguar IS** : Strike monoplace (IAF, 1981)\n- **Jaguar IB** : biplace d''entraînement\n- **Jaguar IM** : Maritime, radar Agave, missile Sea Eagle (6 appareils)\n- **Jaguar DARIN I/II/III** : modernisations successives (1993, 2003, 2013-2020) — DARIN III : radar EL/M-2052 AESA, HOTAS, ASRAAM\n- 161 appareils HAL-construits (1981-2014), 6 escadrons IAF',
  variants_en = E'- **Jaguar IS** : Strike single-seat (IAF, 1981)\n- **Jaguar IB** : two-seat trainer\n- **Jaguar IM** : Maritime, Agave radar, Sea Eagle missile (6 aircraft)\n- **Jaguar DARIN I/II/III** : successive upgrades (1993, 2003, 2013-2020) — DARIN III: EL/M-2052 AESA radar, HOTAS, ASRAAM\n- 161 HAL-built aircraft (1981-2014), 6 IAF squadrons'
WHERE name = 'Jaguar IS';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nL''Inde s''intéresse au Jaguar dès 1968, puis renonce, faute de savoir si la France et le Royaume-Uni l''adopteront. Dix ans plus tard, elle le choisit face au Mirage F1 et au Saab Viggen, pourtant donné favori : la commande de 1978, baptisée *Shamsher* et estimée à un milliard de dollars, fait de l''armée de l''air indienne le plus gros client export du Jaguar. Elle prévoit 40 avions construits à Warton et 120 sous licence par **Hindustan Aeronautics** (HAL). En attendant, la RAF prête dix-huit Jaguar, dont les deux premiers deviennent opérationnels le 27 juillet 1979.\n\n## Conception\nLe Jaguar IS est le monoplace d''attaque de la flotte, accompagné du biplace IB et de la version d''attaque maritime IM. Le premier avion assemblé en Inde est livré en mars 1981 ; HAL en construit ensuite 80 de plus, dont 58 IS, 10 IB et 12 IM. Ces avions reçoivent le réacteur Adour Mk 811 et le système de navigation et d''attaque indien **DARIN**. Les modernisations des années 1990 ajoutent des nacelles de désignation Litening, et celle des années 2010, **DARIN III**, une nouvelle avionique et un radar multimode : HAL fabrique 54 radars à antenne active EL/M-2052 sous licence d''IAI, le premier en 2021, et 60 avions avaient reçu le standard DARIN III en 2024. Le remplacement des moteurs par le Honeywell F125IN a été abandonné faute de budget.\n\n## Carrière opérationnelle\nLes escadrons de Jaguar sont basés à Ambala, Gorakhpur et Jamnagar. De 1987 à 1990, pendant la **guerre civile du Sri Lanka**, des Jaguar partis du sud de l''Inde mènent des reconnaissances pour la force indienne de maintien de la paix, engagée contre les Tigres, sans jamais avoir à tirer. Pendant la **guerre de Kargil**, en 1999, ils effectuent dès le 13 mai les premières reconnaissances ; déployés à Leh, ceux des 5e et 14e escadrons, dotés de nacelles photo et de kits de guidage laser, accompagnent les Mirage 2000 et larguent bombes lisses et guidées. L''IAF le présente alors comme son avion de pénétration en profondeur. Pendant le **conflit indo-pakistanais de 2025**, selon le vice-chef d''état-major de l''IAF, des Jaguar tirent à plus de 250 km les missiles Rampage qui détruisent le hangar de drones de la base pakistanaise de Sukkur, frappée le 10 mai ; aucune source indépendante ne confirme l''avion tireur.\n\n## Place dans l''histoire\nOman ayant retiré ses derniers Jaguar en août 2014, l''Inde est le dernier pays à en faire voler. Pour les pièces, elle a démonté en 2018 trente et une cellules venues de France et deux du Royaume-Uni et d''Oman, puis reçu vingt Jaguar omanais en décembre 2025. Trois appareils se sont écrasés en 2025, les 7 mars, 2 avril et 9 juillet. L''IAF prévoit de retirer ses 60 Jaguar les plus anciens entre 2028 et 2031, remplacés par le **Tejas Mk1A**.',
  description_en = E'## Genesis\nIndia first looked at the Jaguar in 1968, then held back because it was unclear whether France and Britain would adopt it. Ten years later it chose it over the Mirage F1 and the Saab Viggen, which had been seen as the front-runner: the 1978 order, named *Shamsher* and worth about a billion dollars, made the Indian Air Force the Jaguar''s largest export customer. It covered 40 aircraft built at Warton and 120 licence-built by **Hindustan Aeronautics** (HAL). In the meantime the RAF lent eighteen Jaguars, the first two becoming operational on 27 July 1979.\n\n## Design\nThe Jaguar IS is the single-seat strike version of the fleet, alongside the two-seat IB and the IM maritime strike variant. The first aircraft assembled in India was delivered in March 1981; HAL then built 80 more, including 58 IS, 10 IB and 12 IM. These received the Adour Mk 811 engine and the Indian **DARIN** navigation and attack system. Upgrades in the 1990s added Litening targeting pods, and the 2010s **DARIN III** programme brought new avionics and a multimode radar: HAL built 54 EL/M-2052 active-array radars under IAI licence, the first in 2021, and 60 aircraft had reached DARIN III standard by 2024. Re-engining with the Honeywell F125IN was dropped for lack of funds.\n\n## Operational career\nThe Jaguar squadrons are based at Ambala, Gorakhpur and Jamnagar. From 1987 to 1990, during the **Sri Lankan Civil War**, Jaguars flying from southern India flew reconnaissance for the Indian Peace Keeping Force, then fighting the Tigers, without ever having to fire. In the **Kargil War** of 1999 they flew the first reconnaissance sorties from 13 May; deployed to Leh, the aircraft of Nos. 5 and 14 Squadrons, fitted with photo pods and laser-guidance kits, flew with the Mirage 2000s and dropped unguided and guided bombs. The IAF then described it as its deep-penetration strike aircraft. In the **2025 India-Pakistan conflict**, according to the IAF vice chief, Jaguars fired the Rampage missiles that destroyed the drone hangar at Pakistan''s Sukkur air base, struck on 10 May, from more than 250 km away; no independent source confirms which aircraft launched them.\n\n## Place in history\nSince Oman retired its last Jaguars in August 2014, India has been the only country still flying the type. For spares it stripped thirty-one airframes from France and two each from Britain and Oman in 2018, then received twenty Omani Jaguars in December 2025. Three aircraft crashed in 2025, on 7 March, 2 April and 9 July. The IAF plans to retire its 60 oldest Jaguars between 2028 and 2031, replacing them with the **Tejas Mk1A**.'
WHERE name = 'Jaguar IS';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Jaguar IS';
