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
    'F-4E Kurnass',
    'F-4E Kurnass',
    'McDonnell Douglas F-4E Kurnass / Kurnass 2000 (Israeli Air Force)',
    'McDonnell Douglas F-4E Kurnass / Kurnass 2000 (Israeli Air Force)',
    'Version israélienne du F-4E Phantom II, modernisée au standard Kurnass 2000',
    'Israeli version of the F-4E Phantom II, upgraded to Kurnass 2000 standard',
    '/assets/airplanes/f4e-kurnass.jpg',
    'Le F-4E Kurnass ("Masse d''armes" en hébreu) est la version israélienne du McDonnell Douglas F-4E Phantom II reçue à partir de 1969 dans le cadre d''un deal Kennedy-Eshkol suivant l''embargo français (204 appareils livrés). Pilier de la Guerre du Kippour (1973) où il a joué un rôle majeur dans les frappes contre les défenses aériennes syriennes et égyptiennes, à un coût humain et matériel important (40+ pertes sur SA-6). Modernisé au standard Kurnass 2000 dans les années 1990 par IAI (radar Elta, HUD numérique, compatibilité Popeye et GBU-15). Retiré définitivement en 2004, remplacé par F-15I et F-16I.',
    'The F-4E Kurnass ("Mace" in Hebrew) is the Israeli version of the McDonnell Douglas F-4E Phantom II received from 1969 as part of the Kennedy-Eshkol deal following the French embargo (204 aircraft delivered). A pillar of the Yom Kippur War (1973) where it played a major role in strikes against Syrian and Egyptian air defences, at a heavy human and material cost (40+ losses to SA-6). Upgraded to Kurnass 2000 standard in the 1990s by IAI (Elta radar, digital HUD, Popeye and GBU-15 compatibility). Finally retired in 2004, replaced by F-15I and F-16I.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1967-01-01',
    '1969-09-05',
    '1969-09-05',
    2370.0,
    2600.0,
    (SELECT id FROM manufacturer WHERE code = 'MDD'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM tech WHERE name = 'Réacteur General Electric J79')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM tech WHERE name = 'Radar AN/APQ-120')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'M61 Vulcan')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'AIM-7 Sparrow')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'Python 3')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'Popeye')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'AGM-45 Shrike')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'Mk 84')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM wars WHERE name = 'Guerre du Kippour')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM wars WHERE name = 'Guerre du Liban')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM wars WHERE name = 'Conflit israélo-arabe'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies')),
((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), (SELECT id FROM missions WHERE name = 'Interception'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 19.20, wingspan = 11.77, height = 5.00, wing_area = 49.20,
  empty_weight = 13757, mtow = 28030, service_ceiling = 18000, climb_rate = 210,
  combat_radius = 680, crew = 2, g_limit_pos = 7.5, g_limit_neg = -3.0,
  engine_name = 'General Electric J79-GE-17', engine_count = 2,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 52.8, thrust_wet = 79.6,
  production_start = 1969, production_end = 1976, units_built = 204,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/McDonnell_Douglas_F-4_Phantom_II',
  wikipedia_en = 'https://en.wikipedia.org/wiki/McDonnell_Douglas_F-4_Phantom_II#Israel'
WHERE name = 'F-4E Kurnass';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 4000000, unit_cost_year = 1970,
  manufacturer_page = 'https://www.boeing.com/',
  variants    = E'- **F-4E Kurnass** : version initiale livrée 1969-1976 (204 appareils)\n- **RF-4E Kurnass** : reconnaissance photographique (12 appareils)\n- **F-4E Kurnass 2000** : upgrade majeur IAI 1989-1998 (39 appareils) — HUD numérique, HOTAS, INS, radar AN/APG-76 (licence), Popeye AGM-142 Have Nap, GBU-15\n- **F-4E Super Phantom** : prototype de refonte profonde avec moteur PW1120 (F100 adapté) — 1 prototype, projet abandonné au profit du F-16I',
  variants_en = E'- **F-4E Kurnass** : initial version delivered 1969-1976 (204 aircraft)\n- **RF-4E Kurnass** : photo reconnaissance (12 aircraft)\n- **F-4E Kurnass 2000** : major IAI upgrade 1989-1998 (39 aircraft) — digital HUD, HOTAS, INS, AN/APG-76 radar (licence), Popeye AGM-142 Have Nap, GBU-15\n- **F-4E Super Phantom** : deep redesign prototype with PW1120 engine (adapted F100) — 1 prototype, project dropped in favour of F-16I'
WHERE name = 'F-4E Kurnass';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nAprès la **guerre des Six Jours**, l''embargo décrété par la France prive Israël de son principal fournisseur d''avions de combat. Les États-Unis, qui lui avaient refusé le Phantom en 1965, changent de position : le 7 janvier 1968, le président **Lyndon Johnson** autorise le programme *Peace Echo*, qui porte d''abord sur 50 F-4E et six RF-4E de reconnaissance. Les premiers appareils sont réceptionnés le 5 septembre 1969.\n\n## Conception\nLe F-4E, version du Phantom dotée d''un canon interne, associe deux réacteurs **General Electric J79-GE-17** à une lourde charge offensive et à un biplace pilote-navigateur. Israël le baptise **Kurnass** (« marteau lourd ») et le RF-4E *Orev* (« corbeau »). Les livraisons se succèdent jusqu''en 1976, renforcées en 1973 par des appareils prélevés sur l''USAF lors du pont aérien *Nickel Grass* : 204 Phantom au total selon la Jewish Virtual Library, davantage selon d''autres décomptes.\n\n## Carrière opérationnelle\nDès octobre 1969, la **guerre d''usure** l''engage contre les batteries de missiles égyptiennes ; il remporte sa première victoire le 11 novembre, et de janvier à avril 1970 les escadrons 69 et 201 mènent presque seuls les raids en profondeur *Priha*, dont la frappe de Bahr el-Baqar. Plusieurs Phantom tombent face aux missiles à l''été 1970. Dans la **guerre du Kippour**, il porte l''essentiel de l''effort : le 6 octobre 1973, deux F-4E revendiquent sept MiG au-dessus d''Ofira, mais le lendemain six sont abattus par les défenses syriennes pendant *Dougman 5* ; le 9, ils frappent l''état-major syrien à Damas, et à la mi-octobre 37 Phantom ont été perdus. Pendant la **guerre du Liban**, ils tiennent le premier rôle de *Mole Cricket 19* : le 9 juin 1982, armés de missiles antiradar AGM-78 et AGM-45, ils détruisent les batteries sol-air syriennes de la Bekaa ; fin juillet, l''un d''eux est abattu en attaquant trois batteries SA-8. De 1969 à 1982, le Kurnass prend ainsi part à toutes les phases aériennes du **conflit israélo-arabe**.\n\n## Place dans l''histoire\nLa modernisation **Kurnass 2000** d''IAI (radar APG-76, commandes HOTAS, missile Popeye) vole en 1987 et rejoint les escadrons à la fin des années 1980. Les derniers Phantom israéliens sont retirés en 2004 ; le F-16I Sufa reprend la frappe à long rayon d''action. Selon la Jewish Virtual Library, le Phantom a abattu 116,5 avions sous les couleurs israéliennes, et un Kurnass 2000 est exposé au musée de l''armée de l''air à Hatzerim.',
  description_en = E'## Genesis\nAfter the **Six-Day War**, the French embargo cut Israel off from its main supplier of combat aircraft. The United States, which had turned down an Israeli request for the Phantom in 1965, changed course: on 7 January 1968 President **Lyndon Johnson** authorised the *Peace Echo* programme, initially for 50 F-4Es and six RF-4E reconnaissance aircraft. The first jets were formally accepted on 5 September 1969.\n\n## Design\nThe F-4E, the Phantom version with an internal gun, combined two **General Electric J79-GE-17** engines with a heavy strike load and a pilot-navigator crew. Israel named it **Kurnass** ("heavy hammer") and the RF-4E *Orev* ("raven"). Deliveries continued until 1976, reinforced in 1973 by aircraft taken from USAF units during the *Nickel Grass* airlift: 204 Phantoms in all according to the Jewish Virtual Library, more by other counts.\n\n## Operational career\nFrom October 1969 the **War of Attrition** sent it against Egyptian missile batteries; it scored its first kill on 11 November, and from January to April 1970 Nos 69 and 201 Squadrons flew almost all of the *Priha* deep-penetration raids, including the Bahr el-Baqar strike. Several Phantoms fell to missiles in the summer of 1970. In the **Yom Kippur War** it carried the main burden: on 6 October 1973 two F-4Es claimed seven MiGs over Ofira, but the next day six were shot down by Syrian defences during *Dougman 5*; on the 9th they hit the Syrian general staff in Damascus, and by mid-October 37 Phantoms had been lost. In the **Lebanon War** they led *Mole Cricket 19*: on 9 June 1982, armed with AGM-78 and AGM-45 anti-radiation missiles, they destroyed the Syrian SAM batteries in the Bekaa; in late July one was shot down attacking three SA-8 batteries. From 1969 to 1982 the Kurnass thus fought in every air phase of the **Arab-Israeli conflict**.\n\n## Place in history\nIAI''s **Kurnass 2000** upgrade (APG-76 radar, HOTAS controls, Popeye missile) flew in 1987 and reached the squadrons in the late 1980s. The last Israeli Phantoms were retired in 2004, and the F-16I Sufa took over long-range strike. According to the Jewish Virtual Library the Phantom shot down 116.5 aircraft in Israeli service, and a Kurnass 2000 is on display at the Israeli Air Force Museum at Hatzerim.'
WHERE name = 'F-4E Kurnass';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-4E Kurnass';
