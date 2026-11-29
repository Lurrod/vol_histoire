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
    'Mirage IIICJ Shahak',
    'Mirage IIICJ Shahak',
    'Dassault Mirage IIICJ Shahak (Israeli Air Force)',
    'Dassault Mirage IIICJ Shahak (Israeli Air Force)',
    'Mirage III israélien, principal chasseur de l’armée de l’air pendant la guerre des Six Jours',
    'Israeli Mirage III, the air force’s main fighter in the Six-Day War',
    '/assets/airplanes/mirage-3cj-shahak.jpg',
    'Le Mirage IIICJ Shahak ("Ciel" en hébreu) est la version israélienne du Dassault Mirage III livrée en 1962 (72 exemplaires). Intercepteur-chasseur delta supersonique, il a été l''artisan principal de la suprématie aérienne israélienne lors de la Guerre des Six Jours (juin 1967), durant laquelle il a détruit plus de 450 avions arabes en 6 jours — l''une des campagnes aériennes les plus décisives de l''histoire. Egalement engagé lors de la Guerre d''usure (1967-1970) et au Kippour (1973). Retiré en 1982, remplacé par le Kfir et le F-15. Son retrait coïncide avec l''embargo français suivant la Guerre des Six Jours, motivant le développement des Nesher et Kfir nationaux.',
    'The Mirage IIICJ Shahak ("Sky" in Hebrew) is the Israeli version of the Dassault Mirage III delivered in 1962 (72 examples). Supersonic delta-wing interceptor-fighter, it was the main architect of Israeli air supremacy during the Six-Day War (June 1967), destroying over 450 Arab aircraft in 6 days — one of the most decisive air campaigns in history. Also engaged during the War of Attrition (1967-1970) and Yom Kippur (1973). Retired in 1982, replaced by the Kfir and F-15. Its retirement coincided with the French embargo following the Six-Day War, motivating the development of the domestic Nesher and Kfir.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1961-01-01',
    '1962-04-07',
    '1962-04-07',
    2350.0,
    2400.0,
    (SELECT id FROM manufacturer WHERE code = 'DAS'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Intercepteur'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM tech WHERE name = 'Radar Cyrano')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM armement WHERE name = 'DEFA 552')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM armement WHERE name = 'Matra R530')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM armement WHERE name = 'Bombe lisse 500 kg')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM armement WHERE name = 'Shafrir 2'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM wars WHERE name = 'Guerre des Six Jours')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM wars WHERE name = 'Guerre du Kippour')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.03, wingspan = 8.22, height = 4.50, wing_area = 34.85,
  empty_weight = 7050, mtow = 13700, service_ceiling = 17000, climb_rate = 83,
  combat_radius = 1200, crew = 1, g_limit_pos = 7.0, g_limit_neg = -3.5,
  engine_name = 'SNECMA Atar 9B', engine_count = 1,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 42.1, thrust_wet = 58.9,
  production_start = 1961, production_end = 1966, units_built = 72,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Dassault_Mirage_III',
  wikipedia_en = 'https://en.wikipedia.org/wiki/IAI_Nesher#Israeli_Mirage_IIICJ_Shahak'
WHERE name = 'Mirage IIICJ Shahak';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 1600000, unit_cost_year = 1962,
  manufacturer_page = 'https://www.dassault-aviation.com/',
  variants    = E'- **Mirage IIICJ Shahak** : version israélienne livrée en 1962-1964 (72 appareils)\n- Modifications locales IAF : missile **Shafrir 1/2** (indigène), radar Cyrano I, siège Martin-Baker Mk 6\n- Certains convertis en **Nesher** après 1971 (greffe moteur Atar 9C)\n- Retiré en 1982, remplacé par Kfir et F-15',
  variants_en = E'- **Mirage IIICJ Shahak** : Israeli version delivered 1962-1964 (72 aircraft)\n- Local IAF modifications: indigenous **Shafrir 1/2** missile, Cyrano I radar, Martin-Baker Mk 6 seat\n- Some converted to **Nesher** after 1971 (Atar 9C engine graft)\n- Retired in 1982, replaced by Kfir and F-15'
WHERE name = 'Mirage IIICJ Shahak';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nIsraël commande en 1959 vingt-quatre **Mirage III** à **Dassault**, commande portée à 72 en 1961. C''est le premier avion de combat capable de Mach 2 de son armée de l''air. Le premier exemplaire se pose à Hatzor le 7 avril 1962, et les livraisons s''achèvent en juillet 1964.\n\n## Conception\nLe IIICJ dérive du Mirage IIIC d''interception : aile delta, réacteur **SNECMA Atar 9B**, deux canons de 30 mm et des missiles air-air. Israël le baptise **Shahak** (« cieux »). Il équipe les escadrons 101, 117 et 119, rejoints en 1966 par quelques biplaces IIIBJ.\n\n## Carrière opérationnelle\nLe 14 juillet 1966, le capitaine Yoram Agmon abat au canon un MiG-21 syrien, première victoire du Mirage selon la Jewish Virtual Library. Le Shahak devient dès lors le principal chasseur israélien du **conflit israélo-arabe**. Pendant la **guerre des Six Jours**, Israël aligne 65 Mirage : douze restent en alerte, les autres bombardent le 5 juin les bases égyptiennes les plus lointaines, Abou Souweir, Cairo-Ouest et Helwan, puis assurent la supériorité aérienne ; 48 des 58 victoires israéliennes de la guerre leur reviennent. Le 8 juin, deux d''entre eux ouvrent l''attaque contre l''USS *Liberty*. Dans la **guerre d''usure**, il livre l''essentiel des combats contre les MiG, abat huit appareils le 11 septembre 1969 et sert d''appât et de chasseur dans l''embuscade *Rimon 20* du 30 juillet 1970 contre des MiG-21 pilotés par des Soviétiques. Pendant la **guerre du Kippour**, la flotte, réduite à une quarantaine d''appareils, ne vole qu''en combat aérien aux côtés des Nesher ; ses pilotes sont crédités de 106 appareils syriens et égyptiens. Ses pertes restent discutées : douze Mirage selon la Jewish Virtual Library, au moins 26 Mirage et Nesher selon l''ACIG, cinq avions israéliens au total en combat aérien selon les sources israéliennes.\n\n## Place dans l''histoire\nL''embargo français de 1967 bloque la livraison de cinquante Mirage 5 commandés par Israël et pousse **IAI** à produire le Nesher, puis le Kfir. Les derniers Shahak, préparés pour la guerre du Liban de 1982, n''y combattent pas ; 19 monoplaces et trois biplaces sont vendus à l''Argentine et livrés entre décembre 1982 et février 1983. Le Mirage n° 59, auteur de la victoire de 1966 et crédité de 13 victoires, est exposé au musée de l''armée de l''air à Hatzerim.',
  description_en = E'## Genesis\nIsrael ordered twenty-four **Mirage IIIs** from **Dassault** in 1959, raising the order to 72 in 1961. It was the air force''s first Mach 2 combat aircraft. The first one landed at Hatzor on 7 April 1962, and deliveries were complete by July 1964.\n\n## Design\nThe IIICJ was derived from the Mirage IIIC interceptor: a delta wing, a **SNECMA Atar 9B** engine, two 30 mm cannon and air-to-air missiles. Israel named it **Shahak** ("heavens"). It equipped Nos 101, 117 and 119 Squadrons, joined in 1966 by a few IIIBJ two-seaters.\n\n## Operational career\nOn 14 July 1966 Captain Yoram Agmon shot down a Syrian MiG-21 with cannon fire, the Mirage''s first kill according to the Jewish Virtual Library. From then on the Shahak was Israel''s main fighter in the **Arab-Israeli conflict**. In the **Six-Day War** Israel had 65 Mirages: twelve stayed on alert while the rest bombed the most distant Egyptian bases on 5 June, Abu Suweir, Cairo West and Helwan, before securing air superiority; 48 of Israel''s 58 air-to-air kills in the war were theirs. On 8 June two of them opened the attack on USS *Liberty*. In the **War of Attrition** it did most of the fighting against the MiGs, downing eight on 11 September 1969 and acting as both bait and hunter in the *Rimon 20* ambush of Soviet-flown MiG-21s on 30 July 1970. In the **Yom Kippur War** the fleet, down to about forty aircraft, flew only air-to-air missions alongside the Neshers; its pilots were credited with 106 Syrian and Egyptian aircraft. Its losses are disputed: twelve Mirages according to the Jewish Virtual Library, at least 26 Mirages and Neshers according to ACIG, five Israeli aircraft in all lost in air combat according to Israeli sources.\n\n## Place in history\nThe French embargo of 1967 blocked delivery of fifty Mirage 5s ordered by Israel and led **IAI** to build the Nesher and then the Kfir. The last Shahaks, readied for the 1982 Lebanon War, saw no combat there; 19 single-seaters and three two-seaters were sold to Argentina and delivered between December 1982 and February 1983. Mirage No. 59, which scored the 1966 kill and is credited with 13 victories, is on display at the Israeli Air Force Museum at Hatzerim.'
WHERE name = 'Mirage IIICJ Shahak';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Mirage IIICJ Shahak';
