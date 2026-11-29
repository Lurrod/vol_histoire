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
    'Rafale EH',
    'Rafale EH',
    'Dassault Rafale EH/DH (Indian Air Force)',
    'Dassault Rafale EH/DH (Indian Air Force)',
    'Version indienne du Rafale, en service dans l’armée de l’air indienne depuis 2020',
    'Indian variant of the Rafale, in Indian Air Force service since 2020',
    '/assets/airplanes/rafale-eh.jpg',
    'Le Rafale EH (monoplace) et DH (biplace) est la version indienne du Dassault Rafale commandée en 2016 (contrat inter-gouvernemental signé avec la France pour 36 appareils et 7,87 milliards d''euros). Livraison achevée fin 2022, basés aux bases d''Ambala et Hashimara face à la Chine. Spécificités India-Specific Enhancements (ISE) : pylônes nucléaires, intégration missile SCALP, Meteor, AASM Hammer, MICA IR/EM, liaisons de données cold-start à haute altitude, cryptographie indienne. Engagé lors des tensions Inde-Chine du Ladakh en 2020. 26 Rafale Marine supplémentaires commandés en 2024.',
    'The Rafale EH (single-seat) and DH (two-seat) are the Indian variants of the Dassault Rafale ordered in 2016 (inter-governmental contract signed with France for 36 aircraft and €7.87 billion). Delivery completed end 2022, based at Ambala and Hashimara facing China. India-Specific Enhancements (ISE): nuclear pylons, SCALP missile integration, Meteor, AASM Hammer, MICA IR/EM, high-altitude cold-start data links, Indian cryptography. Engaged during the 2020 India-China Ladakh tensions. 26 additional Rafale Marine ordered in 2024.',
    (SELECT id FROM countries WHERE code = 'IND'),
    '2012-01-01',
    '2018-10-30',
    '2020-09-10',
    1912.0,
    3700.0,
    (SELECT id FROM manufacturer WHERE code = 'DAS'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Aile canard delta')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Radar RBE2 AESA')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Système SPECTRA')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Fusion de capteurs')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'GIAT 30M791')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'MICA IR')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'MICA EM')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'Meteor')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'SCALP EG')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'AASM Hammer')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'AM39 Exocet')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM armement WHERE name = 'ASMP-A'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM missions WHERE name = 'Frappe stratégique')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM missions WHERE name = 'Dissuasion nucléaire')),
((SELECT id FROM airplanes WHERE name = 'Rafale EH'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.30, wingspan = 10.90, height = 5.30, wing_area = 45.70,
  empty_weight = 10300, mtow = 24500, service_ceiling = 15235, climb_rate = 305,
  combat_radius = 1850, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.6,
  engine_name = 'SNECMA M88-2', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 50.04, thrust_wet = 75.02,
  production_start = 2016, production_end = 2022, units_built = 36,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Dassault_Rafale',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Dassault_Rafale'
WHERE name = 'Rafale EH';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 242000000, unit_cost_year = 2016,
  manufacturer_page = 'https://www.dassault-aviation.com/fr/defense/rafale/',
  variants    = E'- **Rafale EH** : monoplace India-Specific Enhancement (28 appareils)\n- **Rafale DH** : biplace d''entraînement/frappe (8 appareils)\n- India-Specific Enhancements (ISE) : pylônes nucléaires, SCALP, Meteor, MICA IR/EM, cryptographie indienne, liaisons haute altitude (Ladakh)\n- 26 **Rafale Marine** commandés en 2024 pour porte-avions INS Vikrant\n- 2 escadrons : No. 17 "Golden Arrows" (Ambala) et No. 101 "Falcons" (Hashimara)',
  variants_en = E'- **Rafale EH** : single-seat India-Specific Enhancement (28 aircraft)\n- **Rafale DH** : two-seat trainer/strike (8 aircraft)\n- India-Specific Enhancements (ISE): nuclear pylons, SCALP, Meteor, MICA IR/EM, Indian cryptography, high-altitude data links (Ladakh)\n- 26 **Rafale Marine** ordered in 2024 for INS Vikrant carrier\n- 2 squadrons: No. 17 "Golden Arrows" (Ambala) and No. 101 "Falcons" (Hashimara)'
WHERE name = 'Rafale EH';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nEn 2007, l''Inde lance l''appel d''offres **MMRCA** pour 126 avions de combat. En janvier 2012, le Rafale est déclaré moins-disant face à l''Eurofighter, mais la négociation avec **Dassault** sur la production locale chez HAL s''enlise. En avril 2015, à Paris, Narendra Modi annonce l''achat de 36 Rafale de gouvernement à gouvernement ; le contrat, signé le 23 septembre 2016 par les ministres **Manohar Parrikar** et **Jean-Yves Le Drian**, atteint 7,87 milliards d''euros avec l''armement et le soutien.\n\n## Conception\nLes 36 avions, 28 monoplaces EH et 8 biplaces DH, reçoivent treize « améliorations propres à l''Inde » : viseur de casque israélien, détecteur d''alerte radar et brouilleur basse fréquence supplémentaires, enregistreur de données de dix heures, démarrage à froid pour les bases d''altitude comme Leh. Leur armement comprend le missile de croisière **SCALP**, le missile air-air **Meteor** et le **MICA** ; la bombe propulsée **AASM Hammer** est achetée ensuite en procédure d''urgence.\n\n## Carrière opérationnelle\nDassault remet le premier avion à Mérignac en octobre 2019. Les cinq premiers se posent à **Ambala** le 29 juillet 2020, en pleine crise frontalière avec la Chine au Ladakh, et entrent officiellement en service le 10 septembre à l''escadron n° 17 « Golden Arrows ». Le second escadron, le n° 101, s''installe à **Hasimara**, au pied de l''Himalaya oriental ; le dernier appareil y arrive le 15 décembre 2022, après un ravitaillement en vol par un avion émirien.\n\nLe **conflit indo-pakistanais de 2025** (opération *Sindoor*) est son premier engagement. Dans la nuit du 6 au 7 mai, des Rafale frappent au SCALP et à l''AASM Hammer des cibles dans le Pendjab pakistanais ; au moins un est abattu près de Bathinda. Le 10 mai, ceux de l''escadron n° 17 tirent au moins dix SCALP-EG sur des bases aériennes pakistanaises.\n\n## Place dans l''histoire\nL''Inde choisit aussi la version embarquée : le 28 avril 2025, elle signe pour 26 **Rafale Marine**, 22 monoplaces destinés au porte-avions INS *Vikrant* et 4 biplaces basés à terre, livrables à partir de 2028. Le 12 février 2026, le Conseil des acquisitions de défense approuve le principe de 114 Rafale supplémentaires pour l''armée de l''air, dont la plupart seraient construits en Inde ; le feu vert du comité ministériel de sécurité reste alors à obtenir.',
  description_en = E'## Genesis\nIn 2007 India launched the **MMRCA** tender for 126 combat aircraft. In January 2012 the Rafale was declared the lowest bidder against the Eurofighter, but negotiations with **Dassault** over local production at HAL stalled. In April 2015, in Paris, Narendra Modi announced a government-to-government purchase of 36 Rafales; the contract, signed on 23 September 2016 by ministers **Manohar Parrikar** and **Jean-Yves Le Drian**, was worth €7.87 billion including weapons and support.\n\n## Design\nThe 36 aircraft, 28 single-seat EHs and 8 two-seat DHs, received thirteen India-specific enhancements: an Israeli helmet-mounted display, an additional radar warning receiver and low-band jammer, a ten-hour flight data recorder, and cold-start capability for high-altitude bases such as Leh. Their weapons include the **SCALP** cruise missile, the **Meteor** air-to-air missile and the **MICA**; the rocket-boosted **AASM Hammer** bomb was later bought under emergency procurement.\n\n## Operational career\nDassault handed over the first aircraft at Mérignac in October 2019. The first five landed at **Ambala** on 29 July 2020, in the middle of the border crisis with China in Ladakh, and were formally inducted on 10 September into No. 17 "Golden Arrows" Squadron. The second squadron, No. 101, settled at **Hasimara** in the foothills of the eastern Himalaya; the last aircraft arrived there on 15 December 2022, after refuelling in flight from a UAE tanker.\n\nThe **2025 India-Pakistan conflict** (Operation *Sindoor*) was its first combat. On the night of 6–7 May Rafales struck targets in Pakistani Punjab with SCALP missiles and AASM Hammer bombs; at least one was shot down near Bathinda. On 10 May No. 17 Squadron''s Rafales fired at least ten SCALP-EGs at Pakistani air bases.\n\n## Place in history\nIndia also chose the naval version: on 28 April 2025 it signed for 26 **Rafale Marines**, 22 single-seaters for the carrier INS *Vikrant* and 4 shore-based two-seaters, with deliveries from 2028. On 12 February 2026 the Defence Acquisition Council approved in principle 114 more Rafales for the air force, most of them to be built in India; approval by the Cabinet Committee on Security was still pending.'
WHERE name = 'Rafale EH';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Rafale EH';
