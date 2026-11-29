-- Paramount AHRLAC Mwari
--
-- Photo : AHRLAC Take-off.jpg
--   licence CC BY-SA 3.0 — Warbirdsfly
--   https://commons.wikimedia.org/wiki/File:AHRLAC_Take-off.jpg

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
    'Paramount Mwari',
    'Paramount Mwari',
    'Paramount AHRLAC Mwari',
    'Paramount AHRLAC Mwari',
    'Bipoutre sud-africain à hélice propulsive, pensé comme une alternative pilotée et bon marché aux drones',
    'A South African twin-boom pusher, designed as a cheap crewed alternative to drones',
    '/assets/airplanes/paramount-mwari.jpg',
    E'## Genèse\nEn 2009, le groupe sud-africain **Paramount** étudie un avion léger de contre-insurrection à turbopropulseur, plateforme abordable de surveillance et de frappe légère, alternative aux drones et aux hélicoptères. Les avions à réaction comme le **Su-25**, souvent employés dans ce rôle, sont jugés suréquipés et coûteux à exploiter : le bas coût devient la priorité. Mené avec **Aerosud**, le projet **AHRLAC** (*Advanced High Performance Reconnaissance Light Aircraft*) est lancé formellement en septembre 2011, avec un prix visé sous 10 millions de dollars ; ses concepteurs le présentent comme le premier avion militaire entièrement conçu en Afrique.\n\n## Conception\nL''appareil ne ressemble à aucun autre : deux poutres de queue, une aile haute en flèche inversée et un turbopropulseur **Pratt & Whitney Canada PT6A-66** de 950 ch monté en propulsion, qui lui donne 504 km/h et sept à dix heures d''endurance. Les deux membres d''équipage sont assis en tandem sur des sièges éjectables **Martin-Baker**, sous une verrière très inclinée inspirée des hélicoptères du groupe. Nez reconfigurable, soute à équipements et modules ventraux interchangeables accueillent caméras, radar à synthèse d''ouverture ou renseignement électronique ; la version armée **Mwari** ajoute un canon de 20 mm interne et jusqu''à six points d''emport.\n\n## Carrière opérationnelle\nLe prototype XDM effectue son premier vol le 26 juillet 2014 à Wonderboom, près de Pretoria, puis sa première présentation publique le 13 août. En mars 2016, **Boeing** s''associe à Paramount pour développer le système de mission de la version militaire ; en septembre, le prototype cumule 250 heures de vol et quatre déploiements à la frontière sud-africaine et au Botswana. Le programme est placé en procédure de sauvegarde le 28 février 2019, l''usine fermée et 140 salariés renvoyés chez eux ; la production reprend en septembre 2020. Le 21 septembre 2022, au salon Africa Aerospace and Defence, Paramount annonce la vente de neuf appareils à deux pays non nommés ; l''armée de l''air albanaise en reçoit deux, et le Mozambique en met en œuvre.\n\n## Place dans l''histoire\nCette commande est la première vente d''un avion à voilure fixe sud-africain depuis vingt ans. Le Mwari concurrence en partie l''**EMB-314 Super Tucano** et le **T-6 Texan II**, et se pose en rival piloté des drones de surveillance. Aux États-Unis, sa version américanisée, le **Bronco II**, est proposée en 2020 au commandement des opérations spéciales pour le programme Armed Overwatch, et la République démocratique du Congo en commande plusieurs en septembre 2023.',
    E'## Genesis\nIn 2009 South Africa''s **Paramount** group began studying a light turboprop counter-insurgency aircraft, an affordable surveillance and light-strike platform, an alternative to drones and helicopters. Jets such as the **Su-25**, often used in this role, were judged over-equipped and costly to operate: low cost became the priority. Run with **Aerosud**, the **AHRLAC** project (*Advanced High Performance Reconnaissance Light Aircraft*) was formally launched in September 2011, with a target price under $10 million; its designers presented it as the first fully indigenous military aircraft developed in Africa.\n\n## Design\nThe aircraft looks like no other: twin tail booms, a high-mounted forward-swept wing and a 950 shp **Pratt & Whitney Canada PT6A-66** turboprop in pusher configuration, giving it 504 km/h and seven to ten hours'' endurance. The two crew sit in tandem on **Martin-Baker** ejection seats under a steep canopy inspired by the group''s helicopters. A reconfigurable nose, a mission bay and interchangeable belly modules take cameras, synthetic aperture radar or electronic intelligence; the armed **Mwari** version adds an internal 20 mm cannon and up to six hardpoints.\n\n## Operational career\nThe XDM prototype made its first flight on 26 July 2014 at Wonderboom, near Pretoria, followed by its first public display on 13 August. In March 2016 **Boeing** teamed with Paramount to develop the mission system of the military version; by September the prototype had logged 250 flying hours and four deployments to the South African border and to Botswana. The programme was placed in business rescue on 28 February 2019, the factory closed and 140 employees sent home; production resumed in September 2020. On 21 September 2022, at the Africa Aerospace and Defence show, Paramount announced the sale of nine aircraft to two unnamed countries; the Albanian Air Force received two, and Mozambique operates some.\n\n## Place in history\nThat order was South Africa''s first sale of a fixed-wing aircraft in twenty years. The Mwari partly competes with the **EMB-314 Super Tucano** and the **T-6 Texan II**, and sets itself up as a crewed rival to surveillance drones. In the United States its Americanised version, the **Bronco II**, was offered in 2020 to Special Operations Command for the Armed Overwatch programme, and the Democratic Republic of the Congo ordered several in September 2023.',
    (SELECT id FROM countries WHERE code = 'ZAF'),
    '2009-01-01',
    '2014-07-26',
    '2022-09-23',
    504,
    2130,
    (SELECT id FROM manufacturer WHERE code = 'PAI'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM tech WHERE name = 'Aile en flèche inversée')),
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM armement WHERE name = 'Mk 82'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché')),
((SELECT id FROM airplanes WHERE name = 'Paramount Mwari'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.3,
  wingspan          = 11.9,
  height            = 4.0,
  wing_area         = NULL,
  empty_weight      = 2000,
  mtow              = 3800,
  service_ceiling   = 9450,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Canada PT6A-66 (950 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 5,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **XDM** (*Experimental Demonstrator*) : premier prototype, premier vol le 26 juillet 2014\n- **ADM** (*Advanced Demonstrator*) : second prototype, réservé aux essais d''armement et de systèmes de mission\n- **Mwari** : version armée, canon de 20 mm et quatre ou six points d''emport, système de mission développé avec Boeing\n- **Bronco II** : version américanisée proposée en 2020 avec Leidos et Vertex Aerospace au programme Armed Overwatch\n- **Mwewe** : drone dérivé de la maquette volante au quart, d''abord baptisé Mwari, quatre heures d''endurance',
  variants_en       = E'- **XDM** (*Experimental Demonstrator*): first prototype, first flight on 26 July 2014\n- **ADM** (*Advanced Demonstrator*): second prototype, for armament and mission-system testing\n- **Mwari**: armed version, 20 mm cannon and four or six hardpoints, mission system developed with Boeing\n- **Bronco II**: Americanised version offered in 2020 with Leidos and Vertex Aerospace for the Armed Overwatch programme\n- **Mwewe**: drone derived from the quarter-scale flying model, first named Mwari, four hours'' endurance',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Advanced_High_Performance_Reconnaissance_Light_Aircraft',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Paramount_Mwari',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Warbirdsfly',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Paramount Mwari';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Paramount Mwari';
