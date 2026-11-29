-- BAE Systems Nimrod MRA4
--
-- Photo : Nimrod MRA4 1.jpg
--   licence CC BY 2.0 — Ronnie Macdonald
--   https://commons.wikimedia.org/wiki/File:Nimrod_MRA4_1.jpg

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
    'BAE Systems Nimrod MRA4',
    'BAE Systems Nimrod MRA4',
    'BAE Systems Nimrod MRA4',
    'BAE Systems Nimrod MRA4',
    'Nimrod reconstruit presque à neuf, annulé en 2010 alors que ses cinq cellules étaient presque prêtes',
    'A Nimrod rebuilt almost from scratch, cancelled in 2010 with its five airframes nearly complete',
    '/assets/airplanes/nimrod-mra4.jpg',
    E'## Genèse\nEn 1993, la Royal Air Force lance un appel d''offres pour remplacer ses **Nimrod MR2** de patrouille maritime. Face à l''Orion 2000 de **Lockheed** et aux Orion d''occasion remis à neuf par Loral, **British Aerospace** propose de reconstruire les Nimrod existants : c''est le **Nimrod 2000**, les critères de coût et de délai écartant un avion neuf ou dérivé d''un appareil civil. Retenu en juillet 1996 pour un contrat de 2 milliards de livres portant sur 21 avions, il prend en décembre le nom de **Nimrod MRA4**, avec une entrée en service prévue en avril 2003.\n\n## Conception\nLe MRA4 est en réalité un avion presque neuf. Son aile, plus grande de 23 %, emporte 30 % de carburant en plus, et quatre turboréacteurs double flux **Rolls-Royce BR710** remplacent les Spey, avec des entrées d''air bien plus larges : l''autonomie dépasse quatorze heures sans ravitaillement. Le poste de pilotage numérique dérive de celui des Airbus A320 et A340, et les systèmes de mission, conçus avec **Boeing**, doivent traiter vingt fois plus de données que ceux du MR2 ; le radar **Searchwater 2000** peut balayer une surface équivalente au Royaume-Uni en dix secondes. Mais les fuselages fournis par la RAF n''ont pas été construits selon un standard commun, et chaque reconstruction devient un cas particulier.\n\n## Essais\nLes difficultés s''accumulent : la première aile doit être redessinée, BAE Systems inscrit des centaines de millions de livres de pertes, et la commande tombe à 18, puis 12, puis 9 avions. Le premier exemplaire de développement vole le 26 août 2004 ; le 30 juillet 2007, un MRA4 largue pour la première fois une torpille **Sting Ray**. Le premier avion de série vole le 10 septembre 2009 et rejoint la RAF en mars 2010 pour ses essais de réception ; la capacité opérationnelle initiale est attendue pour octobre 2012.\n\n## Place dans l''histoire\nLe 19 octobre 2010, la revue stratégique de défense annule le programme, avec neuf ans de retard et 789 millions de livres de dépassement ; des essais menés la même année relevaient encore plusieurs centaines de non-conformités. Les cellules, toutes proches de l''achèvement, sont démolies à Woodford à partir de janvier 2011. La décision prive pourtant le Royaume-Uni de tout avion de patrouille maritime : fin 2014, des appareils français, canadiens et américains doivent venir à Lossiemouth pour traquer un sous-marin russe. En 2015, Londres commande neuf **P-8 Poseidon**, livrés entre octobre 2019 et janvier 2022.',
    E'## Genesis\nIn 1993 the Royal Air Force issued a request for information to replace its **Nimrod MR2** maritime patrol aircraft. Against **Lockheed**''s Orion 2000 and Loral''s refurbished second-hand Orions, **British Aerospace** proposed rebuilding the existing Nimrods: the **Nimrod 2000**, since cost and timescale ruled out a new design or a civil conversion. Selected in July 1996 for a £2 billion contract covering 21 aircraft, it was named **Nimrod MRA4** in December, with entry into service planned for April 2003.\n\n## Design\nThe MRA4 was in fact an almost new aircraft. Its wing, 23% larger, held 30% more fuel, and four **Rolls-Royce BR710** turbofans replaced the Speys, with much larger air intakes: unrefuelled endurance exceeded fourteen hours. The glass cockpit was derived from the Airbus A320 and A340, and the mission systems, developed with **Boeing**, were to handle twenty times more data than the MR2''s; the **Searchwater 2000** radar could sweep an area the size of the United Kingdom in ten seconds. But the fuselages supplied by the RAF had not been built to a common standard, and every rebuild became a special case.\n\n## Testing\nThe problems piled up: the first wing had to be redesigned, BAE Systems wrote off hundreds of millions of pounds, and the order fell to 18, then 12, then 9 aircraft. The first development aircraft flew on 26 August 2004; on 30 July 2007 an MRA4 released a **Sting Ray** torpedo for the first time. The first production aircraft flew on 10 September 2009 and joined the RAF in March 2010 for acceptance testing; initial operational capability was expected in October 2012.\n\n## Place in history\nOn 19 October 2010 the Strategic Defence and Security Review cancelled the programme, nine years late and £789 million over budget; tests that year had still found several hundred design non-compliances. The airframes, all close to completion, were scrapped at Woodford from January 2011. The decision nevertheless left the United Kingdom without any maritime patrol aircraft: in late 2014 French, Canadian and American aircraft had to come to Lossiemouth to hunt a Russian submarine. In 2015 London ordered nine **P-8 Poseidon**s, delivered between October 2019 and January 2022.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1996-07-01',
    '2004-08-26',
    NULL,
    919,
    11119,
    (SELECT id FROM manufacturer WHERE code = 'BAE'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM tech WHERE name = 'Radar multi-mode')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM tech WHERE name = 'Aile en flèche'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM armement WHERE name = 'Sting Ray')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM armement WHERE name = 'Mk 46')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM armement WHERE name = 'AGM-84 Harpoon')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM armement WHERE name = 'Storm Shadow')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM missions WHERE name = 'Attaque antinavire')),
((SELECT id FROM airplanes WHERE name = 'BAE Systems Nimrod MRA4'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 38.63,
  wingspan          = 38.71,
  height            = 9.45,
  wing_area         = 235.8,
  empty_weight      = 51710,
  mtow              = 105376,
  service_ceiling   = 10970,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 10,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce BR710',
  engine_count      = 4,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 69.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 5,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Nimrod 2000** : proposition de British Aerospace de 1996, reconstruction des Nimrod MR2 existants\n- **Nimrod neuf** : variante construite de zéro, proposée à l''exportation avec McDonnell Douglas en 1996, sans suite\n- **MRA4 de développement** : trois avions d''essais, dont PA01, premier vol le 26 août 2004\n- **MRA4 de série** : deux avions achevés sur les neuf prévus, le premier livré à la RAF en mars 2010\n- **Annulation** : programme arrêté le 19 octobre 2010, cellules démolies à Woodford en 2011',
  variants_en       = E'- **Nimrod 2000**: British Aerospace''s 1996 proposal to rebuild existing Nimrod MR2s\n- **New-build Nimrod**: variant built from scratch, offered for export with McDonnell Douglas in 1996, not pursued\n- **Development MRA4**: three test aircraft, including PA01, first flight on 26 August 2004\n- **Production MRA4**: two aircraft completed out of nine planned, the first delivered to the RAF in March 2010\n- **Cancellation**: programme stopped on 19 October 2010, airframes scrapped at Woodford in 2011',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/BAE_Systems_Nimrod_MRA4',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Ronnie Macdonald',
  image_licence     = 'CC BY 2.0'
WHERE name = 'BAE Systems Nimrod MRA4';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'BAE Systems Nimrod MRA4';
