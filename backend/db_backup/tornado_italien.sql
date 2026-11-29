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
    'Panavia Tornado Italien',
    'Italian Panavia Tornado',
    'Panavia Tornado IDS/ECR (Aeronautica Militare)',
    'Panavia Tornado IDS/ECR (Italian Air Force)',
    'Chasseur-bombardier à géométrie variable de 4e génération en service dans l''Aeronautica Militare',
    '4th-generation variable-geometry strike fighter in Aeronautica Militare service',
    '/assets/airplanes/tornado-italien.jpg',
    'Le Tornado italien est la version exploitée par l''Aeronautica Militare, produite par Aeritalia (future Leonardo) en partenariat avec BAE et MBB au sein du consortium Panavia. L''Italie, partenaire à 15 % du programme aux côtés du Royaume-Uni et de l''Allemagne, a reçu 100 Tornado IDS (Interdictor/Strike) à partir de 1982, affectés aux 6°, 36° et 50° Stormo à Ghedi, Gioia del Colle et Piacenza. En complément, 16 cellules IDS ont été converties en Tornado ECR (Electronic Combat/Reconnaissance) pour les missions SEAD au sein du 155° Gruppo, rôle qui confère à l''Italie une capacité unique en Europe. Le programme d''évolution MLU (Mid-Life Update) conduit entre 2005 et 2019 a intégré les missiles Storm Shadow, les bombes GBU-24/GBU-49, la liaison de données Link-16 et le pod désignateur Litening III. Engagé pendant la Guerre du Golfe (opération Locusta 1991), la Guerre du Kosovo (opération Allied Force 1999), la Guerre civile libyenne (opération Unified Protector 2011) et l''opération Prima Parthica (2015-2017) contre Daesh en Irak, le Tornado italien est retiré progressivement entre 2022 et 2025 au profit de l''Eurofighter Typhoon et du F-35.',
    'The Italian Tornado is the version operated by the Aeronautica Militare, produced by Aeritalia (future Leonardo) in partnership with BAE and MBB within the Panavia consortium. Italy, a 15% partner in the programme alongside the United Kingdom and Germany, received 100 Tornado IDS (Interdictor/Strike) from 1982, assigned to 6°, 36° and 50° Stormo at Ghedi, Gioia del Colle and Piacenza. Additionally, 16 IDS airframes were converted to Tornado ECR (Electronic Combat/Reconnaissance) for SEAD missions within the 155° Gruppo — a role giving Italy a unique European capability. The Mid-Life Update programme conducted between 2005 and 2019 integrated Storm Shadow missiles, GBU-24/GBU-49 bombs, the Link-16 datalink and the Litening III designator pod. Engaged during the Gulf War (Operation Locusta 1991), the Kosovo War (Operation Allied Force 1999), the Libyan Civil War (Operation Unified Protector 2011) and Operation Prima Parthica (2015-2017) against Daesh in Iraq, the Italian Tornado is being progressively retired between 2022 and 2025 in favour of the Eurofighter Typhoon and the F-35.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1968-07-01',
    '1975-12-05',
    '1982-08-01',
    2337.0,
    3890.0,
    (SELECT id FROM manufacturer WHERE code = 'LEO'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM tech WHERE name = 'Aile à géométrie variable')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM tech WHERE name = 'Radar de suivi de terrain')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM tech WHERE name = 'Système de navigation et d''attaque intégré'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'Mauser BK-27')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'IRIS-T')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'AGM-88 HARM')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'GBU-16 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'GBU-49')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'Storm Shadow')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM armement WHERE name = 'Mk 83'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM wars WHERE name = 'Guerre froide')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM wars WHERE name = 'Guerre du Golfe')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM wars WHERE name = 'Guerre de Yougoslavie'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado Italien'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- [auto:005] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  length = 16.72, wingspan = 8.60, height = 5.95, wing_area = 26.6,
  empty_weight = 13890, mtow = 28000, service_ceiling = 15240, climb_rate = 77,
  combat_radius = 1390, crew = 2, g_limit_pos = 7.5, g_limit_neg = -3.0,
  engine_name = 'Turbo-Union RB199-34R Mk.103', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 43.8, thrust_wet = 73.5,
  production_start = 1979, production_end = 1998, units_built = 99,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Panavia_Tornado',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Panavia_Tornado'
WHERE name = 'Panavia Tornado Italien';

-- [auto:006] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  unit_cost_usd = 35000000, unit_cost_year = 1988,
  manufacturer_page = 'https://www.leonardo.com/',
  variants    = E'- **Tornado IDS** : version interdiction/frappe, standard Aeronautica Militare\n- **Tornado ECR italien** : 16 cellules IDS converties pour SEAD + reconnaissance électronique, 155° Gruppo\n- **Tornado IT-ECR MLU** : upgrade 2013, GBU-49, Link-16, Litening III',
  variants_en = E'- **Tornado IDS** : interdiction/strike variant, Aeronautica Militare standard\n- **Italian Tornado ECR** : 16 IDS airframes converted for SEAD + electronic reconnaissance, 155° Gruppo\n- **Tornado IT-ECR MLU** : 2013 upgrade, GBU-49, Link-16, Litening III'
WHERE name = 'Panavia Tornado Italien';

-- [auto:007] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  description = E'## Genèse\nL''Italie entre en 1969 dans le programme **MRCA** avec le Royaume-Uni et l''Allemagne de l''Ouest ; les Pays-Bas, d''abord associés, s''en retirent. Au sein du consortium **Panavia**, Aeritalia reçoit environ 15 % du travail et construit les ailes. Le premier prototype italien vole le 5 décembre 1975 à Turin-Caselle.\n\n## Conception\nBiplace à géométrie variable propulsé par deux RB199, le Tornado IDS est conçu pour pénétrer à très basse altitude. L''Aeronautica Militare en reçoit 99, dont douze à double commande. Quinze ou seize d''entre eux, selon les sources, deviennent à partir de 1992 des Tornado **ECR**, chasseurs de radars armés du missile HARM, et la modernisation MLU, engagée en 2005, ajoute le missile de croisière **Storm Shadow**.\n\n## Carrière opérationnelle\nPendant la **guerre froide**, les premiers arrivent en août 1982 au **6e Stormo** de Ghedi, escadre qualifiée « Strike » (bombardement nucléaire) depuis 1964 ; ils reprennent l''emport des bombes américaines B61 de la participation nucléaire de l''OTAN, gardées en zone d''alerte par des Italiens et des Américains.\n\nPendant la **guerre du Golfe**, huit Tornado de l''opération *Locusta*, basés à Al Dhafra depuis l''automne 1990, effectuent 226 sorties (225 selon The Aviationist). Dès la première mission, dans la nuit du 17 au 18 janvier 1991, l''équipage Gianmarco Bellini et Maurizio Cocciolone est abattu par la DCA et reste 47 jours prisonnier. Dans la **guerre de Yougoslavie**, en 1999, les IDS bombardent et les ECR tirent 115 missiles HARM pendant *Allied Force*. Dans la **guerre d''Afghanistan**, des Tornado de Ghedi opèrent depuis Mazar-i-Charif à partir du 28 novembre 2008 : reconnaissance avec la nacelle RecceLite au profit de la FIAS, jusqu''à leur relève par les AMX à la fin de 2009.\n\nLors de l''**intervention en Libye**, dès le 20 mars 2011, des ECR partis de Trapani patrouillent pour frapper tout radar allumé, épaulés par des IDS ravitailleurs, puis les IDS du 6e Stormo frappent près de Misrata à partir du 28 avril. Dans la **guerre contre l''État islamique**, les Tornado de Ghedi volent depuis le Koweït pour l''opération *Prima Parthica* : reconnaissance de la fin 2014 à mars 2016 (environ 2 000 objectifs), puis de nouveau à partir d''août 2020 avec la nacelle RecceLite II.\n\n## Place dans l''histoire\nDe 1995 à 2004, l''Italie loue aussi 24 Tornado ADV à la RAF en attendant l''Eurofighter. Le 3 juillet 2025, le 154e Gruppo quitte le Tornado IDS pour le F-35A ; le 155e Gruppo de Ghedi reste la dernière unité italienne sur Tornado, avec ses ECR, sans date de retrait annoncée en 2026.',
  description_en = E'## Genesis\nItaly joined the **MRCA** programme in 1969 alongside the United Kingdom and West Germany; the Netherlands, an early partner, pulled out. Within the **Panavia** consortium Aeritalia took about 15% of the work and built the wings. The first Italian prototype flew at Turin-Caselle on 5 December 1975.\n\n## Design\nA variable-geometry two-seater powered by two RB199s, the Tornado IDS was designed to penetrate at very low level. The Aeronautica Militare received 99, twelve of them dual-control trainers. Fifteen or sixteen, depending on the source, were converted from 1992 into Tornado **ECR** radar hunters armed with the HARM missile, and the MLU upgrade launched in 2005 added the **Storm Shadow** cruise missile.\n\n## Operational career\nDuring the **Cold War**, the first aircraft arrived in August 1982 with **6° Stormo** at Ghedi, a wing qualified for nuclear "Strike" since 1964; they took over the carriage of US B61 bombs under NATO nuclear sharing, kept in an alert area guarded by Italian and American personnel.\n\nIn the **Gulf War**, eight Tornados of Operation *Locusta*, based at Al Dhafra since autumn 1990, flew 226 sorties (225 according to The Aviationist). On the very first mission, on the night of 17-18 January 1991, the crew of Gianmarco Bellini and Maurizio Cocciolone was shot down by anti-aircraft fire and held prisoner for 47 days. In the **Yugoslav Wars**, in 1999, IDSs flew bombing missions and ECRs fired 115 HARM missiles during *Allied Force*. In the **War in Afghanistan**, Ghedi Tornados flew from Mazar-i-Sharif from 28 November 2008, carrying out reconnaissance with the RecceLite pod for ISAF until the AMXs took over at the end of 2009.\n\nIn the **Libya intervention**, from 20 March 2011, ECRs from Trapani patrolled to strike any active radar, supported by IDS tankers, and 6° Stormo IDSs flew strikes near Misrata from 28 April. In the **war against the Islamic State**, Ghedi''s Tornados flew from Kuwait for Operation *Prima Parthica*: reconnaissance from late 2014 to March 2016 (about 2,000 targets), then again from August 2020 with the RecceLite II pod.\n\n## Place in history\nFrom 1995 to 2004 Italy also leased 24 Tornado ADVs from the RAF while it waited for the Eurofighter. On 3 July 2025 the 154th Gruppo traded its Tornado IDSs for F-35As; the 155th Gruppo at Ghedi remains the last Italian Tornado unit, flying ECRs, with no retirement date announced as of 2026.'
WHERE name = 'Panavia Tornado Italien';

-- [auto:011] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET youtube_showcase = 'https://www.youtube.com/watch?v=hpBQZCqtMOk'
WHERE name = 'Panavia Tornado Italien';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Panavia Tornado Italien';
