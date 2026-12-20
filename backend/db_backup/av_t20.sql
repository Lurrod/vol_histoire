-- AeroVironment T-20 (ex-Arcturus T-20)
--
-- Photo : Arcturus T-20 UAV in flight Aug 2011.jpg
--   licence CC BY-SA 3.0 — Efolkestad
--   https://commons.wikimedia.org/wiki/File:Arcturus_T-20_UAV_in_flight_Aug_2011.jpg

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
    'AeroVironment T-20',
    'AeroVironment T-20',
    'AeroVironment T-20 (ex-Arcturus T-20)',
    'AeroVironment T-20 (formerly Arcturus T-20)',
    'Un drone de reconnaissance qui se lance à la catapulte et se pose sur n''importe quel terrain',
    'A reconnaissance drone launched by catapult that lands on almost any ground',
    '/assets/airplanes/av-t20.jpg',
    E'## Genèse\nLe **T-20** est conçu en 2009 à Rohnert Park, en Californie, par la société **Arcturus UAV**, comme plateforme de renseignement, de surveillance et de reconnaissance capable d''emporter une caméra sur nacelle et des conteneurs de largage fixés sous les ailes. Les essais du prototype s''achèvent en février 2009 sur la base aérienne d''Edwards. Le premier largage a lieu en août 2009 à Camp Roberts, avec des charges fournies par l''école navale de troisième cycle (*Naval Postgraduate School*), puis en octobre à Yuma lors d''une démonstration de largage de précision autour du parachute dirigeable Snowflake. AeroVironment rachète Arcturus UAV, créateur du T-20 et de sa version à décollage vertical Jump 20, le 22 février 2021.\n\n## Conception\nLe T-20 n''a besoin d''aucune piste : il se lance depuis une catapulte portable, se pose sur la terre, l''herbe, le désert ou une route de gravier, et peut aussi être récupéré par un système d''appontage embarqué sur navire. La cellule est entièrement en composites, avec des ailes réservoirs éprouvées à 10 g. Une nacelle rétractable stabilisée numériquement, à caméra électro-optique et infrarouge, renvoie la vidéo en temps réel vers la station au sol par une liaison en bande C à vue directe. Une soute interne de 28 x 28 x 91 cm reçoit des capteurs préassemblés sur palette. Un moteur à essence à quatre temps et injection de 190 cm³ le fait voler à 111 km/h pendant plus de 24 heures, pour une consommation de 910 g de carburant par heure en croisière. Le système complet comprend trois appareils, une station de contrôle, un lanceur portable et une remorque de soutien.\n\n## Carrière opérationnelle\nEn mars 2012, le commandement aérien naval américain (NAVAIR) inscrit le T-20 à un contrat-cadre de services de renseignement. Le 24 octobre 2012, en Californie, il devient le premier drone à détecter et éviter un avion habité de l''aviation générale grâce à un transpondeur ADS-B. En août 2013, il monte à 7 200 m sans modification particulière, contre 4 600 m auparavant, après huit heures de vol. La Marine mexicaine l''emploie largement, ainsi que le Jump 20, et le gouvernement turc l''exploite aussi. Le 18 août 2022, l''armée de terre américaine retient le Jump 20 pour la première tranche de son programme de drone tactique futur (FTUAS), destiné à remplacer le **RQ-7 Shadow** ; elle reçoit un système de six appareils le 12 septembre 2022, mais AeroVironment est écarté de la seconde tranche en mai 2023. Un Jump 20 est inclus le 24 février 2023 dans un paquet d''aide américain à l''Ukraine, et un système est livré en 2023 aux garde-côtes de Taïwan.\n\n## Place dans l''histoire\nLe T-20 appartient à la classe des drones tactiques qui se passent d''aérodrome, face au **RQ-7 Shadow** et au **RQ-21 Blackjack**. Sa singularité tient à la polyvalence de sa soute et de ses points d''emport sous l''aile, qui l''ont autant destiné au renseignement qu''au largage de charges. Sa variante Jump 20 a fait entrer la filière dans le programme de l''armée américaine, sans emporter la seconde tranche, mais elle équipe désormais des clients aussi différents que les garde-côtes taïwanais et l''armée ukrainienne.',
    E'## Genesis\nThe **T-20** was designed in 2009 in Rohnert Park, California, by **Arcturus UAV**, as an intelligence, surveillance and reconnaissance platform able to carry a gimballed camera and drop pods mounted under the wings. Flight testing of the prototype was completed in February 2009 at Edwards Air Force Base. The first air drop took place in August 2009 at Camp Roberts, with payloads supplied by the Naval Postgraduate School, followed in October by drops at Yuma for a precision airdrop demonstration around the Snowflake guided parafoil. AeroVironment acquired Arcturus UAV, the original developer of the T-20 and of its vertical take-off version, the Jump 20, on 22 February 2021.\n\n## Design\nThe T-20 needs no runway: it is launched from a portable catapult, lands on dirt, grass, desert or gravel roads, and can also be recovered with a shipboard landing system. The airframe is entirely composite, with wet wings tested to 10 g. A retractable, digitally stabilised gimbal carrying an electro-optical and infrared camera relays video in real time to the ground station over a line-of-sight C-band link. An internal bay of 28 x 28 x 91 cm takes sensor arrays pre-assembled on pallets. A 190 cc four-stroke fuel-injected petrol engine flies it at 111 km/h for more than 24 hours, burning 910 g of fuel an hour at cruise. The full system comprises three aircraft, a ground control station, a portable launcher and a support trailer.\n\n## Operational career\nIn March 2012 the Naval Air Systems Command (NAVAIR) included the T-20 in a multi-award contract for intelligence, surveillance and reconnaissance services. On 24 October 2012, in California, it became the first drone to detect and avoid a manned general-aviation aircraft using an ADS-B transponder. In August 2013 it climbed to 7,200 m with no special modification, against a previous record of 4,600 m, after an eight-hour flight. The Mexican Navy uses it extensively, along with the Jump 20, and the Turkish government also operates it. On 18 August 2022 the US Army selected the Jump 20 for the first increment of its Future Tactical Unmanned Aircraft System (FTUAS), meant to replace the **RQ-7 Shadow**; it received a six-aircraft system on 12 September 2022, but AeroVironment was eliminated from the second increment in May 2023. A Jump 20 was included on 24 February 2023 in an American aid package for Ukraine, and one system was delivered to Taiwan''s Coast Guard Administration in 2023.\n\n## Place in history\nThe T-20 belongs to the class of tactical drones that do without an airfield, alongside the **RQ-7 Shadow** and the **RQ-21 Blackjack**. What sets it apart is the versatility of its bay and wing hardpoints, which suit it to intelligence work as much as to dropping payloads. Its Jump 20 variant brought the family into the US Army programme without winning the second increment, but it now serves customers as different as the Taiwanese coast guard and the Ukrainian army.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2009-01-28',
    NULL,
    139,
    185,
    (SELECT id FROM manufacturer WHERE code = 'ARCT'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'AeroVironment T-20'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'AeroVironment T-20'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'AeroVironment T-20'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'AeroVironment T-20'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.9,
  wingspan          = 5.3,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 50,
  mtow              = 84,
  service_ceiling   = 4600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur à essence 4 temps à injection (190 cm³, 10 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 200,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 5,
  variants          = E'- **T-20 Block I** : version à carburateur\n- **T-20 Block II** : version à injection de carburant\n- **Jump 20** : version à décollage et atterrissage verticaux, retenue en 2022 par l''armée de terre américaine\n- **Soute et conteneurs sous voilure** : capteurs sur palette et charges larguables',
  variants_en       = E'- **T-20 Block I**: carburettor version\n- **T-20 Block II**: fuel-injected version\n- **Jump 20**: vertical take-off and landing version, selected in 2022 by the US Army\n- **Bay and wing pods**: palletised sensors and droppable payloads',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/AeroVironment_T-20',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Efolkestad',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'AeroVironment T-20';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'AeroVironment T-20';
