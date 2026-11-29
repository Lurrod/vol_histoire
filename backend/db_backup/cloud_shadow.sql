-- AVIC Cloud Shadow (Wing Loong-10 / WZ-10)
--
-- Photo : AVIC Cloud Shadow side view.jpg
--   licence CC BY-SA 4.0 — Mztourist
--   https://commons.wikimedia.org/wiki/File:AVIC_Cloud_Shadow_side_view.jpg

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
    'AVIC Cloud Shadow',
    'AVIC Cloud Shadow',
    'AVIC Cloud Shadow (Wing Loong-10 / WZ-10)',
    'AVIC Cloud Shadow (Wing Loong-10 / WZ-10)',
    'Le drone à réaction de Chengdu, entrée d''air sur le dos et dérives en V, décliné de l''export aux typhons',
    'Chengdu''s jet drone, with a dorsal intake and canted fins, spun off from export model to typhoon hunter',
    '/assets/airplanes/avic-cloud-shadow.jpg',
    E'## Genèse\nEn 2007, **Chengdu Aircraft Industry Group** présente au salon du Bourget le **Sky Wing III**, drone tactique rapide de haute altitude d''apparence proche du **General Atomics Avenger** alors en développement : 15 km de plafond, 750 km/h, six heures d''endurance. En 2014, il devient le **Wind Shadow**, biréacteur plus endurant aux formes furtives, montré à Zhuhai et destiné à l''armée de l''air chinoise. Le **Cloud Shadow**, version d''exportation, est dévoilé au même salon en 2016 ; toute la famille prend ensuite le nom de **Wing Loong-10**, la désignation militaire chinoise étant **WZ-10**.\n\n## Conception\nAiles, fuselage et empennage sont en matériaux composites. Le nez bulbeux s''effile vers l''arrière, l''entrée d''air est posée sur le dos, encadrée de deux dérives inclinées vers l''extérieur, une forme choisie pour réduire la signature radar. Là où le Wind Shadow cache ses deux turboréacteurs double flux WS-500 dans le fuselage, le Cloud Shadow se contente d''un turboréacteur WP-11C ou ZF850 de 9,8 kN à tuyère non masquée, deux petits réacteurs AEF-50E étant proposés en option. Pour 3 200 kg au décollage, il emporte 400 kg sur six points d''emport : bombes guidées par GPS YL-12 de 50 kg ou GB-4 de 100 kg, missiles air-sol Blue Arrow, missiles de croisière légers. Il croise à 620 km/h jusqu''à 15 000 m et tient l''air 20 heures ; une station au sol pilote trois appareils à la fois, en mode manuel ou autonome.\n\n## Carrière opérationnelle\nDepuis 2018, le Wind Shadow sert aussi l''Administration météorologique chinoise, qui l''utilise pour suivre les typhons ; la version de série Wing Loong-10 effectue un vol de détection de typhon le 2 août 2020. L''armée de l''air chinoise compte 12 WZ-10 en 2018, plateformes de reconnaissance et de guerre électronique présentées au public à Zhuhai en 2022. En mai 2024, un appareil de la famille est repéré au-dessus de la mer de Chine orientale, près d''Okinawa. L''Arabie saoudite est réputée utiliser des Wing Loong-10B en 2024.\n\n## Place dans l''histoire\nAvec le Cloud Shadow et ses frères, la réaction entre dans la gamme Wing Loong de Chengdu, qui ne comptait jusque-là que des drones à turbopropulseur. Décliné en versions de combat et de renseignement, il a donné naissance aux Wing Loong-10A et 10B pour l''export et au WZ-10 pour l''armée chinoise.',
    E'## Genesis\nIn 2007 **Chengdu Aircraft Industry Group** showed the **Sky Wing III** at the Paris Air Show, a fast, high-altitude tactical drone that looked much like the **General Atomics Avenger** then in development: a 15 km ceiling, 750 km/h and six hours'' endurance. In 2014 it became the **Wind Shadow**, a longer-endurance twin-jet with stealthy shaping, shown at Zhuhai and intended for the Chinese air force. The **Cloud Shadow** export version was unveiled at the same show in 2016; the whole family then took the name **Wing Loong-10**, the Chinese military designation being **WZ-10**.\n\n## Design\nThe wings, fuselage and tail are made of composite materials. The bulbous nose tapers to the rear and the air intake sits on top, straddled by two outward-canted fins, a shape chosen to reduce radar signature. Whereas the Wind Shadow hides its two WS-500 turbofans inside the fuselage, the Cloud Shadow makes do with a single 9.8 kN WP-11C or ZF850 turbojet with an unshielded nozzle, two small AEF-50E engines being offered as an option. For a take-off weight of 3,200 kg it carries 400 kg on six hardpoints: 50 kg YL-12 GPS-guided bombs or 100 kg GB-4 bombs, Blue Arrow air-to-surface missiles and light cruise missiles. It cruises at 620 km/h up to 15,000 m and can stay aloft for 20 hours; one ground station controls three aircraft at once, manually or autonomously.\n\n## Operational career\nSince 2018 the Wind Shadow has also served the China Meteorological Administration, which uses it to track typhoons; the production Wing Loong-10 flew a typhoon detection test on 2 August 2020. The Chinese air force had 12 WZ-10s in 2018, reconnaissance and electronic warfare platforms shown to the public at Zhuhai in 2022. In May 2024 an aircraft of the family was spotted over the East China Sea, close to Okinawa. Saudi Arabia was believed to be operating Wing Loong-10Bs in 2024.\n\n## Place in history\nWith the Cloud Shadow and its siblings, jet power entered Chengdu''s Wing Loong range, which had until then included only turboprop drones. Offered in combat and intelligence versions, it led to the Wing Loong-10A and 10B for export and to the WZ-10 for the Chinese military.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    '2007-01-01',
    '2014-01-01',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'CAC'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'AVIC Cloud Shadow'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'AVIC Cloud Shadow'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'AVIC Cloud Shadow'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'AVIC Cloud Shadow'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'AVIC Cloud Shadow'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9,
  wingspan          = 20,
  height            = 3.66,
  wing_area         = NULL,
  empty_weight      = 2300,
  mtow              = 3200,
  service_ceiling   = 15000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'WP-11C ou ZF850',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 9.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Sky Wing III** : premier prototype, montré au salon du Bourget en 2007\n- **Wind Shadow** : version militaire chinoise biréacteur à tuyères masquées, dévoilée en 2014\n- **Cloud Shadow** : version d''exportation monoréacteur, dévoilée en 2016\n- **Wing Loong-10 / 10A / 10B** : versions de série et d''exportation, de 2020 à 2022\n- **WZ-10** : désignation militaire chinoise, plateforme de reconnaissance et de guerre électronique dévoilée en 2022',
  variants_en       = E'- **Sky Wing III**: first prototype, shown at the Paris Air Show in 2007\n- **Wind Shadow**: Chinese military twin-jet version with shielded nozzles, unveiled in 2014\n- **Cloud Shadow**: single-jet export version, unveiled in 2016\n- **Wing Loong-10 / 10A / 10B**: production and export versions, from 2020 to 2022\n- **WZ-10**: Chinese military designation, reconnaissance and electronic warfare platform unveiled in 2022',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Chengdu_WZ-10',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Mztourist',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'AVIC Cloud Shadow';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'AVIC Cloud Shadow';
