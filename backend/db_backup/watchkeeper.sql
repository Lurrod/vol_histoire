-- Thales Watchkeeper WK450
--
-- Photo : Thales Watchkeeper WK450 (52221780936).jpg
--   licence CC BY 2.0 — Nick / from United Kingdom
--   https://commons.wikimedia.org/wiki/File:Thales_Watchkeeper_WK450_(52221780936).jpg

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
    'Thales Watchkeeper WK450',
    'Thales Watchkeeper WK450',
    'Thales Watchkeeper WK450',
    'Thales Watchkeeper WK450',
    'L''œil tous temps de la British Army : un Hermes 450 israélien doté d''un radar à synthèse d''ouverture',
    'The British Army''s all-weather eye: an Israeli Hermes 450 given a synthetic aperture radar',
    '/assets/airplanes/watchkeeper-wk450.jpg',
    E'## Genèse\nLe programme naît en juin 2000, quand Racal Defence Electronics remporte la phase d''évaluation du projet **SENDER**, un drone tactique censé fournir à la British Army du renseignement en temps réel sur le champ de bataille. La guerre d''Afghanistan rend le besoin pressant : l''armée veut une surveillance de jour comme de nuit, par tous les temps. En juillet 2004, **Thales** et **Elbit Systems** l''emportent face à Northrop Grumman avec une proposition dérivée des Hermes 180 et Hermes 450 israéliens. L''accord est signé en août 2005 pour 700 millions de livres, et une coentreprise, **UAV Tactical Systems** (U-TacS), s''installe à Leicester pour construire l''appareil.\n\n## Conception\nLe Watchkeeper reprend la cellule de l''**Elbit Hermes 450** : 6,5 m de long, 10,9 m d''envergure, 485 kg au décollage et un moteur rotatif Wankel fourni par UAV Engines, filiale d''Elbit. Il croise à 143 km/h jusqu''à 4 900 m, tient environ 14 heures et s''éloigne jusqu''à 150 km de sa station sol. Sa différence tient aux capteurs : à la tourelle électro-optique et infrarouge, il ajoute un radar bimode à synthèse d''ouverture et à indication des cibles mobiles au sol, le **I-Master** de Thales, qui voit à travers les intempéries. Le décollage et l''atterrissage sont automatiques.\n\n## Carrière opérationnelle\nAprès des essais en vol à Rosh Pina, en Israël, en octobre 2008, il vole pour la première fois au Royaume-Uni le 14 avril 2010, depuis ParcAberporth au pays de Galles. Les retards s''accumulent. En septembre 2014, quelques exemplaires rejoignent enfin Camp Bastion, en **Afghanistan**, pour protéger les troupes britanniques : son I-Master y repère pour des Marines américains une cible qu''un Hermes 450 prend en suivi avant qu''un **MQ-9 Reaper** de la Royal Air Force ne la frappe, et quelque 140 vols sont menés jusqu''à la mi-octobre. La pleine capacité opérationnelle n''est atteinte que le 30 novembre 2018. En 2023, un appareil sur sept a été perdu ; en novembre 2024, seuls 11 des 54 exemplaires acquis restent en service militaire.\n\n## Place dans l''histoire\nLe Watchkeeper montre la difficulté d''un grand programme de drone face à un secteur qui évolue vite : il avait coûté 1,35 milliard de livres en juin 2023, quand la guerre russo-ukrainienne révélait des drones plus modernes et bien moins chers. Annoncé retiré pour mars 2025, il est finalement prolongé en octobre 2025 jusqu''en mars 2027, le temps que son remplaçant du projet **Corvus**, le Tekever AR5 choisi en juillet 2026, entre en service.',
    E'## Genesis\nThe programme began in June 2000, when Racal Defence Electronics won the assessment phase of **SENDER**, a tactical drone meant to give the British Army real-time battlefield intelligence. The war in Afghanistan made the need urgent: the Army wanted day and night, all-weather surveillance. In July 2004 **Thales** and **Elbit Systems** beat Northrop Grumman with a proposal derived from the Israeli Hermes 180 and Hermes 450. The agreement was signed in August 2005 for £700 million, and a joint venture, **UAV Tactical Systems** (U-TacS), was set up in Leicester to build the aircraft.\n\n## Design\nThe Watchkeeper takes the airframe of the **Elbit Hermes 450**: 6.5 m long, a 10.9 m span, 485 kg at take-off and a Wankel rotary engine supplied by Elbit''s subsidiary UAV Engines. It cruises at 143 km/h up to 4,900 m, stays aloft for about 14 hours and operates up to 150 km from its ground station. The difference lies in the sensors: to the electro-optical and infrared turret it adds a dual-mode synthetic aperture and ground moving target indication radar, Thales''s **I-Master**, which sees through bad weather. Take-off and landing are automatic.\n\n## Operational career\nAfter flight trials at Rosh Pina in Israel in October 2008, it first flew in the United Kingdom on 14 April 2010, from ParcAberporth in Wales. Delays piled up. In September 2014 a few aircraft finally reached Camp Bastion in **Afghanistan** to protect British troops: there its I-Master spotted a target for US Marines, which a Hermes 450 then tracked before a Royal Air Force **MQ-9 Reaper** struck it, and some 140 flights were made until mid-October. Full operational capability was only reached on 30 November 2018. By 2023 one aircraft in seven had been lost; in November 2024 only 11 of the 54 acquired remained in military use.\n\n## Place in history\nThe Watchkeeper shows how hard it is for a large drone programme to keep up with a fast-moving field: it had cost £1.35 billion by June 2023, just as the Russo-Ukrainian War was revealing far more modern and much cheaper drones. Announced for retirement in March 2025, it was finally extended in October 2025 until March 2027, while its replacement under **Project Corvus**, the Tekever AR5 chosen in July 2026, enters service.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '2004-07-01',
    '2008-10-01',
    '2014-09-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'UTACS'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450'), (SELECT id FROM tech WHERE name = 'Radar à synthèse d''ouverture'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.5,
  wingspan          = 10.9,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 485,
  service_ceiling   = 4900,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 150,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'UAV Engines, moteur rotatif Wankel',
  engine_count      = 1,
  engine_type       = 'Moteur rotatif',
  engine_type_en    = 'Rotary engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 54,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Elbit Hermes 450** : drone d''origine, loué par la British Army à partir de 2007 pour l''Irak et l''Afghanistan, avec un seul capteur électro-optique et infrarouge\n- **Watchkeeper WK450** : version britannique construite à Leicester, radar I-Master à synthèse d''ouverture et indication des cibles mobiles, décollage et atterrissage automatiques\n- **Watchkeeper X** : variante dérivée du WK450',
  variants_en       = E'- **Elbit Hermes 450**: the original drone, leased by the British Army from 2007 for Iraq and Afghanistan, with a single electro-optical and infrared sensor\n- **Watchkeeper WK450**: British version built in Leicester, I-Master synthetic aperture and moving target radar, automatic take-off and landing\n- **Watchkeeper X**: variant derived from the WK450',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Thales_Watchkeeper_WK450',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Thales_Watchkeeper_WK450',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Nick, from United Kingdom (Flickr)',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Thales Watchkeeper WK450';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Thales Watchkeeper WK450';
