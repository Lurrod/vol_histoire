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
    'MiG-21 Bison',
    'MiG-21 Bison',
    'MiG-21 Bison upgrade (Indian Air Force)',
    'MiG-21 Bison upgrade (Indian Air Force)',
    'Modernisation indienne du MiG-21 avec radar Kopyo et armement moderne',
    'Indian MiG-21 upgrade with Kopyo radar and modern armament',
    '/assets/airplanes/mig21-bison.jpg',
    'Le MiG-21 Bison est la modernisation indienne majeure du MiG-21bis par HAL en coopération avec les Russes Phazotron et Sokol, débutée en 1996 et achevée en 2008 sur 125 appareils. Upgrades : radar Kopyo multi-mode, RWR Tarang, MAWS Banshee, HOTAS, missiles R-77 et R-73, pods PKK, capacité BVR. A remporté des victoires notables contre F-16PAF en février 2019 au Cachemire (engagement du Cdr Abhinandan Varthaman, Py-Award). Retrait en cours, remplacement par Tejas Mk1A.',
    'The MiG-21 Bison is the major Indian upgrade of the MiG-21bis by HAL in cooperation with Russian firms Phazotron and Sokol, begun in 1996 and completed in 2008 on 125 aircraft. Upgrades: Kopyo multi-mode radar, Tarang RWR, Banshee MAWS, HOTAS, R-77 and R-73 missiles, PKK pods, BVR capability. Notable victories against PAF F-16s in February 2019 over Kashmir (Cdr Abhinandan Varthaman engagement, Py-Award). Retirement in progress, replacement by Tejas Mk1A.',
    (SELECT id FROM countries WHERE code = 'IND'),
    '1996-01-01',
    '1998-10-06',
    '2001-10-22',
    2175.0,
    1210.0,
    (SELECT id FROM manufacturer WHERE code = 'MIG'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM tech WHERE name = 'Réacteur Tumansky R-25')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM armement WHERE name = 'GSh-23')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM armement WHERE name = 'R-73')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM armement WHERE name = 'R-77')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM armement WHERE name = 'R-27R')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM armement WHERE name = 'FAB-250')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM armement WHERE name = 'FAB-500'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 15.76, wingspan = 7.15, height = 4.12, wing_area = 23.00,
  empty_weight = 5890, mtow = 10100, service_ceiling = 17500, climb_rate = 225,
  combat_radius = 370, crew = 1, g_limit_pos = 8.5, g_limit_neg = -4.0,
  engine_name = 'Tumansky R-25-300', engine_count = 1,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 40.21, thrust_wet = 69.62,
  production_start = 1996, production_end = 2008, units_built = 125,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Mikoyan-Gourevitch_MiG-21',
  wikipedia_en = 'https://en.wikipedia.org/wiki/MiG-21_Bison'
WHERE name = 'MiG-21 Bison';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 7500000, unit_cost_year = 2001,
  manufacturer_page = 'https://www.migavia.ru/',
  variants    = E'- **MiG-21 Bison** : modernisation majeure du MiG-21bis indien (1996-2008) — radar Kopyo, HOTAS, RWR Tarang, liaison 16, BVR R-77\n- Effectifs IAF : 125 appareils dans 11 escadrons en 2006, retrait progressif à partir de 2022\n- Dernier escadron (No. 4 "Oorials") prévu à la retraite en 2025',
  variants_en = E'- **MiG-21 Bison** : major Indian upgrade of the MiG-21bis (1996-2008) — Kopyo radar, HOTAS, Tarang RWR, Link 16, R-77 BVR\n- IAF strength: 125 aircraft in 11 squadrons in 2006, gradual retirement from 2022\n- Last squadron (No. 4 "Oorials") scheduled for retirement in 2025'
WHERE name = 'MiG-21 Bison';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nAu milieu des années 1990, les MiG-21bis restent le gros de la chasse indienne, et leur électronique a vieilli. En janvier 1996, l''Inde signe avec **MiG** un contrat de modernisation de 125 avions, avec une option sur 50 de plus. Le plan prévoyait d''en transformer au moins trente en Russie, à l''usine Sokol ; en mai 1998, l''accord est revu : deux prototypes seulement y sont modernisés, et **HAL** se charge des 123 autres à Nashik.\n\n## Conception\nDérivé du MiG-21-93 russe, le standard Bison conserve la cellule et le réacteur R-25 mais change tout le système d''armes. Le radar **Kopyo** de Phazotron suit huit cibles et en engage deux ; l''avion tire le R-77 à moyenne portée et le R-73, pointé par un viseur de casque. Le pilote dispose d''un collimateur tête haute neuf, d''un écran multifonction et de commandes HOTAS, et le détecteur d''alerte radar indien Tarang s''ajoute à un brouilleur interne. Les deux premiers avions modernisés sont présentés en octobre 1998 ; la série est transformée de 2001 à 2008.\n\n## Carrière opérationnelle\nEn février 2004, lors de l''exercice *Cope India* à Gwalior, les Bison font jeu égal avec les F-15C américains selon les deux armées, et l''US Air Force reconnaît que les équipages indiens se sont montrés bien plus coriaces que prévu.\n\nPendant le **conflit indo-pakistanais de 2019**, le 27 février, au lendemain du raid indien sur Balakot, des MiG-21 Bison décollent contre le raid de représailles pakistanais. Celui du wing commander **Abhinandan Varthaman** est abattu ; le pilote, capturé au Cachemire pakistanais, est rendu le 1er mars. L''Inde le crédite d''un F-16, victoire contestée par le Pakistan et que contredit un décompte américain des F-16 pakistanais rapporté par Foreign Policy.\n\n## Place dans l''histoire\nLe Bison hérite aussi du bilan de la famille : environ 400 des 872 MiG-21 reçus par l''Inde ont été perdus en accident, et ces accidents ont tué plus de 200 pilotes. Les deux derniers escadrons, le 3 « Cobras » et le 23 « Panthers », sont mis en sommeil le 26 septembre 2025 lors d''une cérémonie à Chandigarh, où les premiers MiG-21 indiens étaient arrivés en 1963. Tous deux doivent renaître sur **Tejas Mk1A**, dont l''Inde a commandé 97 exemplaires supplémentaires en septembre 2025.',
  description_en = E'## Genesis\nIn the mid-1990s the MiG-21bis still made up the bulk of India''s fighter force, and its electronics had aged. In January 1996 India signed a contract with **MiG** to upgrade 125 aircraft, with an option on 50 more. The plan called for at least thirty to be converted in Russia, at the Sokol plant; in May 1998 the deal was revised so that only two prototypes were upgraded there, while **HAL** handled the other 123 at Nashik.\n\n## Design\nDerived from the Russian MiG-21-93, the Bison standard kept the airframe and R-25 engine but replaced the entire weapon system. Phazotron''s **Kopyo** radar could track eight targets and engage two; the aircraft fired the medium-range R-77 and the R-73, cued by a helmet-mounted sight. The pilot gained a new head-up display, a multifunction screen and HOTAS controls, and the Indian Tarang radar warning receiver joined an internal jammer. The first two upgraded aircraft were shown in October 1998, and the fleet was converted between 2001 and 2008.\n\n## Operational career\nIn February 2004, during exercise *Cope India* at Gwalior, the Bisons held their own against US F-15Cs by both air forces'' accounts, and the USAF acknowledged that the Indian crews had proved much tougher than expected.\n\nIn the **2019 India-Pakistan conflict**, on 27 February, the day after India''s Balakot strike, MiG-21 Bisons scrambled against Pakistan''s retaliatory raid. Wing Commander **Abhinandan Varthaman** was shot down; captured in Pakistani Kashmir, he was returned on 1 March. India credits him with an F-16, a kill disputed by Pakistan and contradicted by a US count of Pakistan''s F-16s reported by Foreign Policy.\n\n## Place in history\nThe Bison also inherited the family''s record: about 400 of the 872 MiG-21s India received were lost in accidents, which killed more than 200 pilots. The last two squadrons, No. 3 "Cobras" and No. 23 "Panthers", were number-plated on 26 September 2025 at a ceremony in Chandigarh, where India''s first MiG-21s had arrived in 1963. Both are to be re-formed on the **Tejas Mk1A**, of which India ordered 97 more in September 2025.'
WHERE name = 'MiG-21 Bison';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'MiG-21 Bison';
