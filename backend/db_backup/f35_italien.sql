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
    'F-35 Lightning II Italien',
    'Italian F-35 Lightning II',
    'Lockheed Martin F-35A/B Lightning II (Aeronautica Militare / Marina Militare)',
    'Lockheed Martin F-35A/B Lightning II (Italian Air Force / Italian Navy)',
    'Chasseur furtif multirôle de 5e génération assemblé en Italie à Cameri',
    '5th-generation multirole stealth fighter assembled in Italy at Cameri',
    '/assets/airplanes/f35b-lightning-2-italien.jpg',
    'Le F-35 Lightning II italien est la version exploitée par l''Aeronautica Militare (F-35A conventionnel) et la Marina Militare (F-35B à décollage court et atterrissage vertical) pour remplacer les AMX, les Tornado et les AV-8B Harrier II. L''Italie est le seul partenaire européen du programme JSF à disposer d''une chaîne d''assemblage complète, la FACO (Final Assembly and Check-Out) de Cameri, exploitée par Leonardo depuis 2013. Cette installation assemble les F-35 italiens, hollandais et une partie des F-35A destinés à l''export européen. La commande italienne totalise 90 appareils : 60 F-35A pour l''AM répartis sur le 32° Stormo d''Amendola et le 6° Stormo de Ghedi, et 30 F-35B pour la Marina Militare déployés sur le porte-aéronefs Cavour et les bases navales de Grottaglie et du 6° Stormo. Le premier F-35A italien est livré en décembre 2015 (AL-1, premier F-35 assemblé hors des États-Unis), et le premier F-35B italien atterrit à Grottaglie en janvier 2018. Équipé du radar AN/APG-81 AESA, du système EOTS de ciblage infrarouge, du casque HMDS de fusion totale et du réacteur Pratt & Whitney F135, le F-35 italien offre une capacité furtive, de pénétration profonde et de renseignement inédite pour la défense européenne. La Marina a mené sa première qualification opérationnelle du F-35B sur le Cavour en mars 2021.',
    'The Italian F-35 Lightning II is the version operated by the Aeronautica Militare (conventional F-35A) and the Marina Militare (F-35B short take-off/vertical landing) to replace AMX, Tornado and AV-8B Harrier II aircraft. Italy is the only European JSF partner to operate a complete final assembly line, the FACO (Final Assembly and Check-Out) at Cameri, operated by Leonardo since 2013. This facility assembles Italian and Dutch F-35s and part of the European-export F-35As. The Italian order totals 90 airframes: 60 F-35As for the AM split between 32° Stormo at Amendola and 6° Stormo at Ghedi, and 30 F-35Bs for the Marina Militare deployed on the Cavour aircraft carrier and the naval bases at Grottaglie and 6° Stormo. The first Italian F-35A was delivered in December 2015 (AL-1, first F-35 assembled outside the United States), and the first Italian F-35B landed at Grottaglie in January 2018. Equipped with the AN/APG-81 AESA radar, the EOTS infrared targeting system, the HMDS full-fusion helmet and the Pratt & Whitney F135 engine, the Italian F-35 delivers unprecedented stealth, deep penetration and intelligence capability for European defence. The Marina conducted its first operational F-35B qualification on the Cavour in March 2021.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '2001-10-26',
    '2015-09-07',
    '2016-12-01',
    1960.0,
    2220.0,
    (SELECT id FROM manufacturer WHERE code = 'LM'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM tech WHERE name = 'Conception furtive')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM tech WHERE name = 'Radar AN/APG-81')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM tech WHERE name = 'Système de fusion de capteurs')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM tech WHERE name = 'Moteur à poussée vectorielle')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'M61 Vulcan')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'Meteor')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'GBU-31 JDAM')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM armement WHERE name = 'GBU-39 SDB'));

-- Insertion des guerres

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies')),
((SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat'));

-- [auto:005] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  length = 15.7, wingspan = 10.7, height = 4.38, wing_area = 42.7,
  empty_weight = 13290, mtow = 31800, service_ceiling = 15000, climb_rate = 232,
  combat_radius = 1240, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'Pratt & Whitney F135-PW-100/600', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 125.0, thrust_wet = 191.0,
  production_start = 2015, production_end = NULL, units_built = 40,
  operators_count = 1,
  nickname = 'Lightning II',
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Lockheed_Martin_F-35_Lightning_II',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Lockheed_Martin_F-35_Lightning_II'
WHERE name = 'F-35 Lightning II Italien';

-- [auto:006] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  unit_cost_usd = 82500000, unit_cost_year = 2020,
  manufacturer_page = 'https://www.lockheedmartin.com/en-us/products/f-35.html',
  variants    = E'- **F-35A italien** : version CTOL pour l''Aeronautica Militare, 60 commandés, 32° Stormo Amendola + 6° Stormo Ghedi\n- **F-35B italien** : version STOVL pour la Marina Militare, 30 commandés, embarqué Cavour / Grottaglie\n- **FACO Cameri** : ligne d''assemblage européenne exploitée par Leonardo, unique hors États-Unis',
  variants_en = E'- **Italian F-35A** : CTOL variant for the Aeronautica Militare, 60 ordered, 32° Stormo Amendola + 6° Stormo Ghedi\n- **Italian F-35B** : STOVL variant for the Marina Militare, 30 ordered, Cavour-embarked / Grottaglie\n- **FACO Cameri** : European assembly line operated by Leonardo, unique outside the United States'
WHERE name = 'F-35 Lightning II Italien';

-- [auto:007] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  description = E'## Genèse\nL''Italie rejoint le programme **Joint Strike Fighter** à la fin des années 1990, puis y entre comme partenaire de niveau 2, avec une contribution d''environ un milliard de dollars, la deuxième après celle du Royaume-Uni. Le F-35 doit remplacer les **Tornado** et les **AMX** de l''Aeronautica Militare et les AV-8B Harrier II de la Marina Militare. En octobre 2008, le besoin est fixé à 131 appareils ; la crise de la dette le ramène à 90 en février 2012.\n\n## Conception\nL''originalité italienne tient à une usine. Sur la base de **Cameri**, près de Novare, Leonardo exploite la seule chaîne d''assemblage final et de contrôle (FACO) du F-35 en Europe ; elle fabrique aussi des voilures complètes et assemble des F-35A néerlandais. Le premier F-35A italien, AL-1, en sort le 12 mars 2015 et vole le 7 septembre ; le premier F-35B assemblé hors de Fort Worth y est achevé le 5 mai 2017. L''Aeronautica Militare reçoit des F-35A et une partie des F-35B, la Marina des F-35B pour le porte-aéronefs *Cavour*.\n\n## Carrière opérationnelle\nLe **32e Stormo** d''Amendola atteint la capacité opérationnelle initiale le 30 novembre 2018, une première en Europe selon le bureau du programme. En septembre 2019, six F-35A de son 13e Gruppo partent pour Keflavik : c''est la première mission de l''OTAN confiée à des F-35 d''un pays partenaire. En mai 2021, ils assurent depuis Ämari la police du ciel balte et y réalisent la première interception ordonnée par l''OTAN avec un F-35, celle d''un An-12 russe ; ils reviennent en Estonie en août 2025.\n\nLa Marina forme ses premiers équipages aux États-Unis, à Beaufort. Le *Cavour*, modernisé pendant seize mois, reçoit son premier F-35B italien en juillet 2021, et les deux premiers avions de la marine rentrent d''Amérique en se posant à son bord le 16 décembre 2022. Le groupe aéronaval déclare sa capacité initiale le 26 août 2024, à Yokosuka, pendant un déploiement dans l''Indo-Pacifique.\n\n## Place dans l''histoire\nEn 2024, le document de programmation de la défense ajoute 25 avions (15 F-35A et 10 F-35B) pour environ 7 milliards d''euros : la cible passe à 115. Le 3 juillet 2025, le 154e Gruppo de Ghedi quitte le Tornado pour le F-35A.',
  description_en = E'## Genesis\nItaly joined the **Joint Strike Fighter** programme in the late 1990s and became a Level 2 partner, contributing about one billion dollars, the second-largest share after the United Kingdom''s. The F-35 was to replace the Aeronautica Militare''s **Tornados** and **AMXs** and the Marina Militare''s AV-8B Harrier IIs. In October 2008 the requirement was set at 131 aircraft; the debt crisis cut it to 90 in February 2012.\n\n## Design\nWhat sets Italy apart is a factory. At **Cameri**, near Novara, Leonardo runs the F-35''s only final assembly and check-out facility (FACO) in Europe; it also builds complete wing sets and assembles Dutch F-35As. The first Italian F-35A, AL-1, rolled out on 12 March 2015 and flew on 7 September, and the first F-35B assembled outside Fort Worth was completed there on 5 May 2017. The air force receives F-35As and some F-35Bs; the navy flies F-35Bs from the carrier *Cavour*.\n\n## Operational career\nThe **32nd Stormo** at Amendola reached initial operational capability on 30 November 2018, a European first according to the programme office. In September 2019 six F-35As of its 13th Gruppo deployed to Keflavik, the first NATO mission flown by any partner nation''s F-35s. In May 2021 they flew Baltic Air Policing from Ämari and made the first NATO-ordered F-35 intercept there, of a Russian An-12; they returned to Estonia in August 2025.\n\nThe navy trained its first crews in the United States, at Beaufort. After a sixteen-month refit, *Cavour* took its first Italian F-35B on board in July 2021, and the navy''s first two jets came home by landing on its deck on 16 December 2022. The carrier strike group declared initial operational capability on 26 August 2024 at Yokosuka, during an Indo-Pacific deployment.\n\n## Place in history\nIn 2024 the defence planning document added 25 aircraft (15 F-35As and 10 F-35Bs) for about 7 billion euros, raising the target to 115. On 3 July 2025 the 154th Gruppo at Ghedi traded its Tornados for F-35As.'
WHERE name = 'F-35 Lightning II Italien';

-- [auto:011] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET youtube_showcase = 'https://www.youtube.com/watch?v=8ZoMVZhyq1U'
WHERE name = 'F-35 Lightning II Italien';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'elevee' WHERE name = 'F-35 Lightning II Italien';
