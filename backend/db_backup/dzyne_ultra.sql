-- Dzyne ULTRA
--
-- Photo : ULTRA early morning takeoff 3.jpg
--   licence Public domain — Tech. Sgt. Kregg York
--   https://commons.wikimedia.org/wiki/File:ULTRA_early_morning_takeoff_3.jpg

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
    'Dzyne ULTRA',
    'Dzyne ULTRA',
    'Dzyne ULTRA',
    'Dzyne ULTRA',
    'Un planeur motorisé civil converti en drone d''observation de plus de 80 heures',
    'A civil motor glider converted into a surveillance drone of over 80 hours',
    '/assets/airplanes/dzyne-ultra.jpg',
    E'## Genèse\nDepuis 2008, l''avion de reconnaissance principal de l''US Air Force est le **MQ-9 Reaper**. À 30 millions de dollars pièce, sa perte coûte cher : pendant la crise de la mer Rouge, d''octobre 2023 à mai 2025, les Houthis en ont abattu au moins 15. Une part du prix tient à sa configuration de drone de frappe, alors que seul un pourcentage « à un chiffre » des missions de surveillance exigeait une capacité de tir. L''Air Force a donc cherché une solution plus simple et moins chère pour la reconnaissance pure.\n\n## Conception\nLe **Centre pour l''innovation rapide** de l''AFRL lance en 2019 le développement d''un système économique capable de vols de plusieurs jours, et passe du concept au premier vol en moins de dix mois. **DZYNE Technologies** avait déjà travaillé sur le programme LEAP, qui avait produit en 2016 un avion autonome capable de voler jusqu''à 40 heures. Pour **ULTRA** (*Unmanned Long-endurance Tactical Reconnaissance Aircraft*), le motoplaneur civil **Stemme S12** est converti en drone durci grâce à des technologies de drones du commerce et à des chaînes d''approvisionnement existantes. L''appareil dépasse 80 heures de vol avec plus de 180 kg de charge utile pour plus de 24 m d''envergure.\n\n## Carrière opérationnelle\nULTRA peut parcourir plus de 3 200 km puis rester une journée au-dessus d''une cible. Il se pilote par « pointer et cliquer », et des liaisons par satellite permettent des opérations à l''échelle mondiale, avec un flux de données en temps réel. En mai 2024, le site The War Zone révèle qu''il opère depuis la base d''Al Dhafra, aux Émirats arabes unis ; en juillet 2024, un vol d''essai de trois jours est décrit au site Axios. L''Air Force commence à l''acheter dans sa demande budgétaire pour 2025 : quatre drones pour 35 millions de dollars. Quatre exemplaires sont construits et quatre autres commandés en 2025.\n\n## Place dans l''histoire\nULTRA est conçu comme un « camion » de renseignement, une plateforme reconfigurable portant des capteurs optiques, infrarouges et radioélectriques peu coûteux, rendus possibles par une altitude de vol plus basse. Il applique à la reconnaissance la logique du suffisant : au lieu d''un drone de frappe polyvalent, un planeur motorisé civil transformé, dont l''endurance permet de couvrir une zone avec moins d''appareils.',
    E'## Genesis\nSince 2008 the US Air Force''s primary reconnaissance aircraft has been the **MQ-9 Reaper**. At $30 million each, losing one is costly: during the Red Sea crisis from October 2023 to May 2025, the Houthis shot down at least 15 Reapers. Part of the cost comes from its strike configuration, yet only a "single-digit percentage" of surveillance missions required a strike capability. The Air Force therefore sought a simpler, cheaper aircraft for pure reconnaissance.\n\n## Design\nThe AFRL''s **Center for Rapid Innovation** began developing an affordable system capable of multi-day flights in 2019, going from concept to first flight in under ten months. **DZYNE Technologies** had previously worked on the LEAP programme, which produced an autonomous aircraft deployed in 2016 that could fly for up to 40 hours. For **ULTRA** (*Unmanned Long-endurance Tactical Reconnaissance Aircraft*), the civil **Stemme S12** motor glider is converted into a hardened drone using commercial off-the-shelf UAV technology and existing supply channels. The aircraft exceeds 80 hours of flight with over 180 kg of payload on a wingspan of more than 24 m.\n\n## Operational career\nULTRA can travel more than 3,200 km and then loiter for a day over a target. It is flown by "point and click", and satellite links allow global operations with a real-time data feed. In May 2024 The War Zone reported that it was operating from Al Dhafra Air Base in the United Arab Emirates; in July 2024 a successful three-day test flight was described to Axios. The Air Force began buying it in its 2025 budget request: four drones for $35 million. Four have been built and another four were ordered in 2025.\n\n## Place in history\nULTRA is designed as an intelligence "truck", a reconfigurable platform carrying low-cost optical, infrared and radio-frequency sensors made possible by a lower operating altitude. It applies a logic of sufficiency to reconnaissance: instead of a versatile strike drone, a converted civil motor glider whose endurance lets fewer aircraft cover an area.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2019-01-01',
    NULL,
    '2024-01-01',
    NULL,
    3200,
    (SELECT id FROM manufacturer WHERE code = 'DZYN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Dzyne ULTRA'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 24.0,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = 1,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 4,
  unit_cost_usd     = 8750000,
  unit_cost_year    = 2025,
  operators_count   = 1,
  variants          = E'- **ULTRA** : drone de reconnaissance dérivé du motoplaneur Stemme S12, plus de 80 heures d''endurance\n- **Charge utile** : plus de 180 kg de capteurs optroniques et radioélectriques interchangeables\n- **Liaisons par satellite** : commande « pointer et cliquer » et flux de renseignement en temps réel\n- **Série** : quatre exemplaires construits, quatre autres commandés en 2025',
  variants_en       = E'- **ULTRA**: reconnaissance drone derived from the Stemme S12 motor glider, over 80 hours of endurance\n- **Payload**: over 180 kg of interchangeable electro-optical and radio-frequency sensors\n- **Satellite links**: "point and click" control and a real-time intelligence feed\n- **Production**: four built, another four ordered in 2025',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Dzyne_ULTRA',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tech. Sgt. Kregg York, U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Dzyne ULTRA';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Dzyne ULTRA';
