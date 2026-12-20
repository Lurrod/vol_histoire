-- Aerojet SD-2 Overseer (MQM-58A)
--
-- Photo : Launch of the USD-2 drone.png
--   licence Public domain — U.S. Dept of the Army
--   https://commons.wikimedia.org/wiki/File:Launch_of_the_USD-2_drone.png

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
    'Aerojet SD-2 Overseer',
    'Aerojet SD-2 Overseer',
    'Aerojet SD-2 Overseer (MQM-58A)',
    'Aerojet SD-2 Overseer (MQM-58A)',
    'Le drone de surveillance de l''armée de terre américaine, lancé par fusées depuis un camion, jamais mis en service',
    'The US Army surveillance drone, truck-launched by rockets, that never entered service',
    '/assets/airplanes/aerojet-sd2-overseer.jpg',
    E'## Genèse\nLe développement du drone **SD-2** commence en 1957 chez **Rheem Manufacturing Company** et se poursuit après le rachat de l''entreprise par **Aerojet General** en 1959. Il est conçu pour l''armée de terre américaine comme élément du système de surveillance **AN/USD-2**.\n\n## Conception\nLe SD-2 est lancé depuis un camion par deux fusées d''appoint à propergol solide ; un moteur à pistons **Lycoming LIO-360** de 225 ch prend ensuite le relais. En fin de mission, il est récupéré par parachute. Sa navigation repose sur un système de translatation, comparable au GPS différentiel apparu bien plus tard, qui lui permet de suivre une trajectoire préprogrammée. Ses capteurs sont modulaires et changent selon la mission : caméras pour photographie récupérée ou transmise en temps réel, capteur infrarouge **AN/AAD-2**, radar à visée latérale **AN/DPD-2**, ou réservoirs sous voilure pour disperser des agents biologiques ou chimiques.\n\n## Carrière opérationnelle\nTrente-cinq SD-2 sont construits. En 1963, la révision du système de désignation lui attribue le nom de **MQM-58A**. Les mauvais résultats du système de navigation entraînent l''annulation du programme en 1966, sans qu''aucun Overseer ait servi en opération.\n\n## Place dans l''histoire\nL''Overseer n''a jamais quitté le stade des essais. Il se range parmi les drones de surveillance tactiques de son époque, comme le **Radioplane MQM-57 Falconer** et le Snooper SD-3 de Republic. Ce qui l''a condamné est sa navigation par translatation, dont les résultats sont restés insuffisants ; un principe proche du GPS différentiel, qui ne s''imposera que bien plus tard.',
    E'## Genesis\nDevelopment of the **SD-2** drone began in 1957 at the **Rheem Manufacturing Company** and continued after the company was acquired by **Aerojet General** in 1959. It was designed for the US Army as part of the **AN/USD-2** surveillance system.\n\n## Design\nThe SD-2 was launched from a truck by two solid-fuel rocket boosters; a 225 hp **Lycoming LIO-360** piston engine then took over. At the end of its mission it was recovered by parachute. Its navigation relied on a translateration system, similar to the much later differential GPS, which let it steer a pre-programmed course. Its sensors were modular and changed with the mission: cameras for recovered or real-time photography, an **AN/AAD-2** infrared sensor, an **AN/DPD-2** side-looking radar, or wing tanks to disperse biological or chemical agents.\n\n## Operational career\nThirty-five SD-2s were built. In 1963 the revised designation system gave it the name **MQM-58A**. Poor results from the navigation system led to the programme''s cancellation in 1966, without any Overseer having served operationally.\n\n## Place in history\nThe Overseer never left the trials stage. It belongs with the tactical surveillance drones of its day, such as the **Radioplane MQM-57 Falconer** and Republic''s SD-3 Snooper. What doomed it was its translateration navigation, whose results remained inadequate; a principle close to differential GPS, which would only become established much later.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1957-01-01',
    NULL,
    NULL,
    556,
    185,
    (SELECT id FROM manufacturer WHERE code = 'AERJ'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Aerojet SD-2 Overseer'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 4.9,
  wingspan          = 4.06,
  height            = 1.09,
  wing_area         = 2.58,
  empty_weight      = NULL,
  mtow              = 605,
  service_ceiling   = 6100,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming LIO-360-B1B (225 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 35,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **SD-2 Overseer** : drone de surveillance de l''armée de terre, 35 exemplaires\n- **MQM-58A** : désignation reçue en 1963 avec la révision du système de désignation\n- **Charges utiles modulaires** : caméras, infrarouge AN/AAD-2, radar latéral AN/DPD-2\n- **Dispersion d''agents** : réservoirs sous voilure pour agents biologiques ou chimiques',
  variants_en       = E'- **SD-2 Overseer**: Army surveillance drone, 35 built\n- **MQM-58A**: designation received in 1963 with the revised designation system\n- **Modular payloads**: cameras, AN/AAD-2 infrared sensor, AN/DPD-2 side-looking radar\n- **Agent dispersal**: wing tanks for biological or chemical agents',

  -- Strate 4 : qualitatif
  nickname          = 'Overseer',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Aerojet_SD-2_Overseer',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Aerojet_SD-2_Overseer',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Department of the Army',
  image_licence     = 'Public domain'
WHERE name = 'Aerojet SD-2 Overseer';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Aerojet SD-2 Overseer';
