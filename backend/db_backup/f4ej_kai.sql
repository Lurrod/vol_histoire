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
    'F-4EJ Kai',
    'F-4EJ Kai',
    'Mitsubishi F-4EJ Kai Phantom II (Japan Air Self-Defense Force)',
    'Mitsubishi F-4EJ Kai Phantom II (Japan Air Self-Defense Force)',
    'Version japonaise modernisée du F-4E Phantom II, produite sous licence',
    'Licence-built Japanese upgrade of the F-4E Phantom II',
    '/assets/airplanes/f4ej-kai.jpg',
    'Le F-4EJ est la version japonaise du F-4E Phantom II produite sous licence par Mitsubishi entre 1971 et 1981 (140 appareils). Le F-4EJ Kai (改 — "amélioré") est la modernisation complète entamée en 1984 avec un nouveau radar AN/APG-66J, HUD numérique, INS, capacité d''emport ASM-2, AIM-7F et liaison de données. Dernier exemplaire retiré en mars 2021, symbole de la fin de 50 ans de Phantoms au service de la JASDF. Remplacé progressivement par F-15J, F-2 et F-35A.',
    'The F-4EJ is the Japanese version of the F-4E Phantom II licence-built by Mitsubishi between 1971 and 1981 (140 aircraft). The F-4EJ Kai (改 — "improved") is the full upgrade begun in 1984 with a new AN/APG-66J radar, digital HUD, INS, ASM-2, AIM-7F and data link capability. Last example retired in March 2021, symbolising the end of 50 years of JASDF Phantom service. Gradually replaced by F-15J, F-2 and F-35A.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    '1967-01-01',
    '1971-01-14',
    '1972-08-01',
    2370.0,
    2600.0,
    (SELECT id FROM manufacturer WHERE code = 'MHI'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM tech WHERE name = 'Réacteur General Electric J79')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM tech WHERE name = 'Radar AN/APG-68')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'JM61A1')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'AIM-7 Sparrow')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'AAM-3')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'ASM-1')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'ASM-2')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM armement WHERE name = 'Mk 84'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM wars WHERE name = 'Guerre froide'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), (SELECT id FROM missions WHERE name = 'Attaque antinavire'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 19.20, wingspan = 11.77, height = 5.00, wing_area = 49.20,
  empty_weight = 13757, mtow = 28030, service_ceiling = 18000, climb_rate = 210,
  combat_radius = 680, crew = 2, g_limit_pos = 7.5, g_limit_neg = -3.0,
  engine_name = 'General Electric J79-IHI-17 (licence)', engine_count = 2,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 52.8, thrust_wet = 79.6,
  production_start = 1971, production_end = 1981, units_built = 140,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/McDonnell_Douglas_F-4_Phantom_II',
  wikipedia_en = 'https://en.wikipedia.org/wiki/McDonnell_Douglas_F-4_Phantom_II#Japan'
WHERE name = 'F-4EJ Kai';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 18000000, unit_cost_year = 1975,
  manufacturer_page = 'https://www.boeing.com/',
  variants    = E'- **F-4EJ** : version initiale, construite sous licence Mitsubishi (138 appareils, 1971-1981)\n- **F-4EJ Kai** : upgrade complet à partir de 1984 — radar APG-66J, HUD, INS, ASM-1/2 (95 appareils)\n- **RF-4E/EJ Kai** : version reconnaissance avec pod Tactical Air Reconnaissance Pod System\n- Dernier retrait en mars 2021 — fin de 50 ans de Phantoms japonais',
  variants_en = E'- **F-4EJ** : initial version, licence-built by Mitsubishi (138 aircraft, 1971-1981)\n- **F-4EJ Kai** : complete upgrade from 1984 — APG-66J radar, HUD, INS, ASM-1/2 (95 aircraft)\n- **RF-4E/EJ Kai** : reconnaissance version with Tactical Air Reconnaissance Pod System\n- Last retirement in March 2021 — end of 50 years of Japanese Phantoms'
WHERE name = 'F-4EJ Kai';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nLe 1er novembre 1968, le Japon annonce le choix du **F-4 Phantom II** pour moderniser sa chasse, avec une production sous licence confiée à **Mitsubishi**. McDonnell Douglas construit deux F-4EJ à Saint-Louis, qui volent le 14 janvier 1971 ; onze autres sont assemblés au Japon, le premier volant le 12 mai 1972, puis Mitsubishi fabrique le reste. Le dernier des 140 F-4EJ sort d''usine le 20 mai 1981 : c''est le dernier Phantom construit au monde. Quatorze RF-4E de reconnaissance, achetés directement aux États-Unis, complètent la flotte.\n\n## Conception\nLa modernisation **Kai** (« amélioré ») donne au Phantom japonais un radar Westinghouse **APG-66J**, dérivé de celui du F-16, une capacité d''attaque au sol et l''emport sous voilure de missiles antinavires **ASM-1** ou ASM-2. Le premier F-4EJ Kai vole le 17 juillet 1984 et entre en service le 24 novembre 1989 au 306e escadron. Prévu pour 110 avions, le programme est ramené à 96. Quinze autres F-4EJ deviennent des RF-4EJ, à équipements de reconnaissance en nacelle.\n\n## Carrière opérationnelle\nLe F-4EJ entre en service en août 1972 et équipe six escadrons, du 301e au 306e. Pendant la **guerre froide**, il tient l''alerte face à l''aviation soviétique. Le 6 septembre 1976, les Phantom de Chitose ne repèrent pas le MiG-25 de **Viktor Belenko** avant qu''il se pose à Hakodate. Le 9 décembre 1987, ceux du 302e escadron tirent les tout premiers coups de semonce de la JASDF sur un Tu-16 qui survole Okinawa.\n\nÀ partir de 1984, le F-15J reprend peu à peu la défense aérienne, et le F-2 hérite plus tard de l''attaque antinavire ; les escadrons de Phantom ferment l''un après l''autre, le 303e dès 1987, le 306e en 1997.\n\n## Place dans l''histoire\nLe 302e escadron cesse de voler sur F-4 en mars 2019 et devient, à Misawa, la première unité japonaise de F-35A. Les RF-4 sont retirés le 9 mars 2020, et le 301e escadron, dernière unité de première ligne, pose ses F-4EJ Kai le 14 décembre 2020. Les derniers Phantom japonais, ceux de l''escadre d''essais de Gifu, sont retirés le 17 mars 2021, cinquante ans après le premier vol.',
  description_en = E'## Genesis\nOn 1 November 1968 Japan announced it had chosen the **F-4 Phantom II** to modernise its fighter force, with licence production entrusted to **Mitsubishi**. McDonnell Douglas built two F-4EJs in St. Louis, which flew on 14 January 1971; eleven more were assembled in Japan, the first flying on 12 May 1972, and Mitsubishi built the rest. The last of 140 F-4EJs left the factory on 20 May 1981, the last Phantom built anywhere. Fourteen RF-4E reconnaissance aircraft, bought directly from the United States, completed the fleet.\n\n## Design\nThe **Kai** ("improved") upgrade gave the Japanese Phantom a Westinghouse **APG-66J** radar derived from the F-16''s, a ground-attack capability and underwing **ASM-1** or ASM-2 anti-ship missiles. The first F-4EJ Kai flew on 17 July 1984 and entered service with the 306th Squadron on 24 November 1989. Planned for 110 aircraft, the programme was cut to 96. Fifteen other F-4EJs became RF-4EJs carrying podded reconnaissance equipment.\n\n## Operational career\nThe F-4EJ entered service in August 1972 and equipped six squadrons, the 301st to the 306th. During the **Cold War** it stood alert against Soviet aircraft. On 6 September 1976 the Chitose Phantoms failed to find **Viktor Belenko**''s MiG-25 before it landed at Hakodate. On 9 December 1987 aircraft of the 302nd Squadron fired the JASDF''s first-ever warning shots, at a Tu-16 over Okinawa.\n\nFrom 1984 the F-15J gradually took over air defence, and the F-2 later inherited anti-ship strike; the Phantom squadrons closed one after another, the 303rd as early as 1987 and the 306th in 1997.\n\n## Place in history\nThe 302nd Squadron stopped flying the F-4 in March 2019 and became, at Misawa, Japan''s first F-35A unit. The RF-4s were retired on 9 March 2020, and the 301st Squadron, the last front-line unit, stood down its F-4EJ Kais on 14 December 2020. The last Japanese Phantoms, those of the Air Development and Test Wing at Gifu, were retired on 17 March 2021, fifty years after the first flight.'
WHERE name = 'F-4EJ Kai';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-4EJ Kai';
