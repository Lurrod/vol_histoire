-- Panavia Tornado
--
-- Photo : RAF Tornado GR4 MOD 45155233.jpg
--   licence OGL v1.0 — Cpl Mike Jones, Ministry of Defence (Crown Copyright)
--   https://commons.wikimedia.org/wiki/File:RAF_Tornado_GR4_MOD_45155233.jpg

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
    'Panavia Tornado',
    'Panavia Tornado',
    'Panavia Tornado',
    'Panavia Tornado',
    'Avion multirôle européen de 4e génération à géométrie variable',
    'European 4th-generation variable-geometry multirole aircraft',
    '/assets/airplanes/tornado.jpg',
    'Le Panavia Tornado est un avion de combat multirôle développé conjointement par le Royaume-Uni, l''Allemagne de l''Ouest et l''Italie dans le cadre du consortium Panavia Aircraft GmbH. Classé dans la 4e génération, il se distingue par ses ailes à géométrie variable et son radar de suivi de terrain, lui permettant des pénétrations à très basse altitude et grande vitesse. Décliné en trois variantes principales — IDS (interdiction/frappe), ECR (suppression des défenses aériennes) et ADV (défense aérienne) —, il a été un pilier des forces aériennes européennes et de l''OTAN pendant plus de quatre décennies, participant à de nombreux conflits depuis la Guerre du Golfe.',
    'The Panavia Tornado is a multirole combat aircraft jointly developed by the United Kingdom, West Germany and Italy as part of the Panavia Aircraft GmbH consortium. Classified as 4th generation, it is distinguished by its variable-geometry wings and its terrain-following radar, allowing it to penetrate at very low altitude and high speed. Declined in three main variants — IDS (interdiction/strike), ECR (suppression of enemy air defenses) and ADV (air defense) —, it was a pillar of European and NATO air forces for more than four decades, participating in numerous conflicts since the Gulf War.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1968-07-01',
    '1974-08-14',
    '1979-07-06',
    2337.0,
    3890.0,
    (SELECT id FROM manufacturer WHERE code = 'BAE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM tech WHERE name = 'Aile à géométrie variable')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM tech WHERE name = 'Radar de suivi de terrain')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'Mauser BK-27')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'Storm Shadow')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'AGM-88 HARM')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'Brimstone')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'Paveway IV')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM armement WHERE name = 'BL755'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM wars WHERE name = 'Guerre du Golfe')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM wars WHERE name = 'Guerre de Yougoslavie')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM wars WHERE name = 'Guerre d''Irak'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM missions WHERE name = 'Suppression des défenses aériennes ennemies')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), (SELECT id FROM missions WHERE name = 'Dissuasion nucléaire'));

-- [auto:005] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  length = 16.72, wingspan = 8.60, height = 5.95, wing_area = 26.6,
  empty_weight = 13890, mtow = 28000, service_ceiling = 15240, climb_rate = 77,
  combat_radius = 1390, crew = 2, g_limit_pos = 7.5,
  engine_name = 'Turbo-Union RB199-34R Mk.103', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 43.8, thrust_wet = 73.5,
  production_start = 1979, production_end = 1998, units_built = 990,
  operators_count = 4,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Panavia_Tornado',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Panavia_Tornado'
WHERE name = 'Panavia Tornado';

-- [auto:006] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  unit_cost_usd = 35000000, unit_cost_year = 1988,
  variants    = E'- **Tornado IDS** : attaque au sol/frappe (RAF/GR, Luftwaffe, Aeronautica Militare)\n- **Tornado ADV / F.3** : intercepteur longue portée (RAF)\n- **Tornado ECR** : guerre électronique + SEAD (Luftwaffe, Italie)\n- **Tornado GR.4** : modernisation mi-vie RAF',
  variants_en = E'- **Tornado IDS** : interdictor/strike (RAF/GR, Luftwaffe, AM)\n- **Tornado ADV / F.3** : long-range interceptor (RAF)\n- **Tornado ECR** : electronic warfare + SEAD (Luftwaffe, Italy)\n- **Tornado GR.4** : RAF mid-life upgrade'
WHERE name = 'Panavia Tornado';

-- [auto:007] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  description = E'## Genèse\nEn 1968, plusieurs pays de l''OTAN se réunissent pour remplacer le F-104G Starfighter et le Royaume-Uni les rejoint la même année. La société **Panavia** est fondée le 26 mars 1969 ; le Canada et la Belgique se retirent, puis les Pays-Bas en 1970, et le programme MRCA reste britannique, allemand et italien. **BAC** construit l''avant et la queue, **MBB** le fuselage central, **Aeritalia** les ailes : 42,5 % du travail pour le Royaume-Uni comme pour l''Allemagne, 15 % pour l''Italie.\n\n## Conception\nLe Tornado est un biplace à aile à géométrie variable, de 25 à 67 degrés environ, dont le radar de navigation et d''attaque permet le suivi automatique du terrain à très basse altitude. Deux réacteurs **RB199** du consortium Turbo-Union le propulsent. Le prototype vole à Manching le 14 août 1974 et la RAF comme la Luftwaffe reçoivent leurs premiers avions en juin 1979. Les 990 exemplaires construits jusqu''en 1998 se partagent entre l''IDS d''attaque, l''ECR de suppression des défenses et l''intercepteur ADV ; l''Arabie saoudite est le seul client à l''export.\n\n## Carrière opérationnelle\nLa **guerre du Golfe** l''engage d''abord au ras du sol contre les aérodromes irakiens avec la JP233 ; la RAF perd six appareils et l''Italie un, dont l''équipage est capturé, avant que les GR1 passent à la moyenne altitude avec des bombes guidées. Dans la **guerre de Yougoslavie**, les F3 patrouillent pendant *Deny Flight*, puis en 1999 les GR1 frappent la Serbie et les ECR allemands tirent 236 missiles HARM. Pendant la **guerre d''Irak**, les GR4 inaugurent en 2003 le missile **Storm Shadow** ; le 23 mars, l''un d''eux est abattu par erreur par un Patriot américain. En 2011, lors de l''**intervention en Libye**, les GR4 ouvrent *Ellamy* par un raid de 4 800 km aller-retour depuis Marham, aux côtés des Tornado italiens. Dans la **guerre d''Afghanistan**, ils relèvent les Harrier à Kandahar de juin 2009 au 11 novembre 2014. La **guerre contre l''État islamique** les voit frapper l''Irak dès le 30 septembre 2014, puis la Syrie, au champ pétrolier d''Omar, juste après le vote des Communes du 2 décembre 2015 ; toujours dans la **guerre civile syrienne**, quatre GR4 tirent le 14 avril 2018 huit Storm Shadow sur un site chimique près de Homs. Dans la **guerre civile yéménite**, les Tornado saoudiens bombardent les Houthis ; le 14 février 2020, l''un d''eux tombe en appui rapproché au-dessus d''al-Jawf, et les Houthis disent l''avoir abattu.\n\n## Place dans l''histoire\nLa RAF retire ses Tornado en 2019, après une dernière mission le 31 janvier. L''Allemagne prépare leur relève avec 35 F-35 choisis en 2022 et l''Italie avec le F-35 ; la Luftwaffe et l''Aeronautica Militare en utilisent encore en 2026. Les trois partenaires se retrouvent ensuite, avec l''Espagne, dans le programme Eurofighter.',
  description_en = E'## Genesis\nIn 1968 several NATO countries came together to replace the F-104G Starfighter, and Britain joined them the same year. **Panavia** was founded on 26 March 1969; Canada and Belgium dropped out, followed by the Netherlands in 1970, leaving the MRCA programme to Britain, West Germany and Italy. **BAC** built the front fuselage and tail, **MBB** the centre fuselage and **Aeritalia** the wings, with 42.5% of the work each for Britain and Germany and 15% for Italy.\n\n## Design\nThe Tornado is a two-seater with a variable-sweep wing, from about 25 to 67 degrees, and a navigation and attack radar that allows automatic terrain-following at very low level. Two Turbo-Union **RB199** engines power it. The prototype flew at Manching on 14 August 1974, and the RAF and the Luftwaffe took their first aircraft in June 1979. The 990 built until 1998 were split between the IDS strike version, the ECR defence-suppression version and the ADV interceptor; Saudi Arabia was the only export customer.\n\n## Operational career\nThe **Gulf War** first sent it low against Iraqi airfields with the JP233; the RAF lost six aircraft and Italy one, whose crew was captured, before the GR1s moved to medium altitude with guided bombs. In the **Yugoslav wars**, F3s patrolled for *Deny Flight*, then in 1999 GR1s struck Serbia and German ECRs fired 236 HARM missiles. In the **Iraq War** in 2003 the GR4s gave the **Storm Shadow** missile its combat debut; on 23 March one was shot down by mistake by a US Patriot. In 2011, in the **Libyan intervention**, GR4s opened *Ellamy* with a 4,800 km round trip from Marham, alongside Italian Tornados. In the **War in Afghanistan** they took over from the Harriers at Kandahar from June 2009 to 11 November 2014. The **war against the Islamic State** saw them strike Iraq from 30 September 2014, then Syria, at the Omar oil field, just after the Commons vote of 2 December 2015; also in the **Syrian civil war**, four GR4s fired eight Storm Shadows at a chemical site near Homs on 14 April 2018. In the **Yemeni civil war**, Saudi Tornados bombed the Houthis; on 14 February 2020 one went down over al-Jawf during a close air support mission, and the Houthis said they had shot it down.\n\n## Place in history\nThe RAF retired its Tornados in 2019, after a last mission on 31 January. Germany is replacing them with 35 F-35s chosen in 2022 and Italy with the F-35; the Luftwaffe and the Aeronautica Militare were still flying the type in 2026. The three partners later came together again, with Spain, on the Eurofighter programme.'
WHERE name = 'Panavia Tornado';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Panavia Tornado';

-- Crédit photo (strate 6). Photo du ministère britannique de la Défense
-- (« Crown Copyright » dans ses métadonnées), réutilisable sous Open Government
-- Licence à condition d'en citer la source.
UPDATE airplanes SET
  image_credit      = 'Cpl Mike Jones, Ministry of Defence',
  image_licence     = 'OGL v1.0'
WHERE name = 'Panavia Tornado';
