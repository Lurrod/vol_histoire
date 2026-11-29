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
    'Mitsubishi X-2 Shinshin',
    'Mitsubishi X-2 Shinshin',
    'Mitsubishi X-2 Shinshin ATD-X (technology demonstrator)',
    'Mitsubishi X-2 Shinshin ATD-X (technology demonstrator)',
    'Démonstrateur furtif japonais, premier vol en 2016, banc d’essai des technologies du futur chasseur F-X',
    'Japanese stealth demonstrator, first flown in 2016, a testbed for the technologies of the future F-X fighter',
    '/assets/airplanes/mitsubishi-x-2-shinshin.jpg',
    'Le Mitsubishi X-2 Shinshin (ATD-X — Advanced Technology Demonstrator-X) est un démonstrateur technologique japonais destiné à valider les concepts de furtivité, de moteurs à poussée vectorielle 3D et d''intégration avionique pour le futur chasseur F-X. Seul exemplaire construit, il a effectué son premier vol le 22 avril 2016 et a totalisé 34 vols avant retrait en 2018. Ses technologies alimentent désormais le programme trilatéral GCAP (Global Combat Air Programme) associant Japon, Royaume-Uni et Italie pour un chasseur de 6e génération attendu en 2035.',
    'The Mitsubishi X-2 Shinshin (ATD-X — Advanced Technology Demonstrator-X) is a Japanese technology demonstrator intended to validate stealth, 3D thrust-vectoring engines and avionics integration concepts for the future F-X fighter. The sole example built, it completed its first flight on 22 April 2016 and logged 34 flights before retirement in 2018. Its technologies now feed into the trilateral GCAP (Global Combat Air Programme) associating Japan, the United Kingdom and Italy for a 6th-generation fighter expected in 2035.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    '2004-01-01',
    '2016-04-22',
    NULL,
    2459.0,
    2900.0,
    (SELECT id FROM manufacturer WHERE code = 'MHI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM tech WHERE name = 'Conception furtive')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM tech WHERE name = 'Moteurs à poussée vectorielle')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM tech WHERE name = 'Fusion de capteurs'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Mitsubishi X-2 Shinshin'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 14.17, wingspan = 9.10, height = 4.51, wing_area = 34.84,
  empty_weight = 9700, mtow = 13000, service_ceiling = 15000, climb_rate = 303,
  combat_radius = NULL, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'IHI XF5-1 (démonstrateur)', engine_count = 2,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 33.0, thrust_wet = 50.0,
  production_start = 2012, production_end = 2016, units_built = 1,
  operators_count = 0,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Mitsubishi_X-2_Shinshin',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Mitsubishi_X-2_Shinshin'
WHERE name = 'Mitsubishi X-2 Shinshin';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 400000000, unit_cost_year = 2016,
  manufacturer_page = 'https://www.mhi.com/',
  variants    = E'- **ATD-X** : Advanced Technology Demonstrator-X, prototype unique\n- Budget programme : ~47 milliards JPY (400 M USD), 2004-2018\n- Validation : furtivité, poussée vectorielle 3D, avionique intégrée, Self-Repairing Flight Control System (SRFCS)\n- Pas de production, technologies transférées au programme F-X / GCAP Tempest',
  variants_en = E'- **ATD-X** : Advanced Technology Demonstrator-X, unique prototype\n- Programme budget: ~JPY 47 billion (USD 400M), 2004-2018\n- Validation: stealth, 3D thrust vectoring, integrated avionics, Self-Repairing Flight Control System (SRFCS)\n- No production, technologies transferred to F-X / GCAP Tempest programme'
WHERE name = 'Mitsubishi X-2 Shinshin';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nAu début des années 2000, une fois le F-2 développé, l''institut de recherche technique du ministère japonais de la Défense (**TRDI**) commence à préparer un futur chasseur national. Le refus du Congrès américain d''exporter le **F-22 Raptor** pousse Tokyo à acquérir lui-même les technologies furtives. Une maquette part en France en 2005 pour des mesures de surface équivalente radar, un modèle radiocommandé au cinquième vole en 2006, et le gouvernement approuve en 2007 le démonstrateur **ATD-X** (Advanced Technology Demonstrator-X), dont **Mitsubishi Heavy Industries** est maître d''œuvre.\n\n## Conception\nLa construction commence en 2009 à l''usine Komaki Sud de Mitsubishi. Long de 14,2 m, le monoplace adopte des formes à facettes et des composites qui absorbent les ondes radar. Ses deux réacteurs **IHI XF5-1** sont les premiers moteurs japonais à postcombustion ; trois palettes par tuyère orientent la poussée dans les trois axes. Les commandes de vol passent par fibre optique et savent se reconfigurer après une avarie. Plus de 200 entreprises japonaises participent au programme, dont le coût était prévu à 39,4 milliards de yens.\n\n## Essais\nDévoilé fin janvier 2016 sous la désignation X-2, l''appareil fait son premier vol le 22 avril 2016 : 26 minutes entre l''aérodrome de Nagoya et la base aérienne de Gifu. Mitsubishi le remet le 13 juin à l''agence d''acquisition de la Défense (ATLA), qui vérifie d''abord les équipements, puis les commandes de vol avancées et la furtivité en vol. Le dernier vol a lieu le 30 octobre 2017, après 32 vols selon le site japonais Trafficnews ; d''autres sources parlent de 34 vols sur 50 prévus. En mars 2018, l''ATLA renonce à demander d''autres crédits pour l''avion. Le nom « Shinshin » (« cœur et esprit ») n''a jamais été officiel, et ses pilotes d''essai ne l''employaient pas.\n\n## Place dans l''histoire\nAvec le X-2, le Japon devient le quatrième pays à faire voler un démonstrateur furtif de sa conception. Ses résultats alimentent le programme **F-X** de successeur du F-2, que Tokyo fusionne le 9 décembre 2022 avec le Tempest britannique, avec l''Italie pour troisième partenaire, dans le **Global Combat Air Programme** (GCAP), qui vise un chasseur en service vers 2035.',
  description_en = E'## Genesis\nIn the early 2000s, once the F-2 had been developed, the Japanese defence ministry''s Technical Research and Development Institute (**TRDI**) began preparing a future national fighter. The US Congress''s refusal to export the **F-22 Raptor** pushed Tokyo to acquire stealth technology on its own. A mock-up went to France in 2005 for radar cross-section measurements, a one-fifth-scale radio-controlled model flew in 2006, and in 2007 the government approved the **ATD-X** (Advanced Technology Demonstrator-X), with **Mitsubishi Heavy Industries** as prime contractor.\n\n## Design\nConstruction began in 2009 at Mitsubishi''s Komaki South plant. The 14.2 m single-seater uses faceted shaping and radar-absorbing composites. Its two **IHI XF5-1** engines are the first Japanese engines with afterburners; three paddles per nozzle deflect the thrust in all three axes. The flight controls use fibre optics and can reconfigure themselves after damage. More than 200 Japanese companies took part in a programme budgeted at 39.4 billion yen.\n\n## Testing\nUnveiled at the end of January 2016 as the X-2, the aircraft made its first flight on 22 April 2016: 26 minutes from Nagoya airfield to Gifu air base. Mitsubishi handed it over on 13 June to the defence acquisition agency, ATLA, which checked its equipment first, then the advanced flight controls and its stealth in flight. The last flight took place on 30 October 2017, after 32 flights according to the Japanese site Trafficnews; other sources give 34 of 50 planned. In March 2018 ATLA decided not to request further funding for the aircraft. The name "Shinshin" ("heart and spirit") was never official, and its test pilots did not use it.\n\n## Place in history\nWith the X-2, Japan became the fourth country to fly a stealth demonstrator of its own design. Its results fed the **F-X** programme to replace the F-2, which Tokyo merged on 9 December 2022 with Britain''s Tempest, with Italy as third partner, in the **Global Combat Air Programme** (GCAP), aiming for a fighter in service around 2035.'
WHERE name = 'Mitsubishi X-2 Shinshin';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'moderee' WHERE name = 'Mitsubishi X-2 Shinshin';
