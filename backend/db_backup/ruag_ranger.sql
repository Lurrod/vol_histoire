-- RUAG Ranger (ADS 95)
--
-- Photo : Ranger RL-12 Lippujuhlanpäivä 2013 01.JPG
--   licence Public domain — MKFI
--   https://commons.wikimedia.org/wiki/File:Ranger_RL-12_Lippujuhlanp%C3%A4iv%C3%A4_2013_01.JPG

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
    'RUAG Ranger',
    'RUAG Ranger',
    'RUAG Ranger (ADS 95)',
    'RUAG Ranger (ADS 95)',
    'Drone suisse lancé par catapulte, dérivé du Scout israélien, livré à l''armée de l''air dès 1999',
    'Swiss catapult-launched drone derived from the Israeli Scout, delivered to the air force from 1999',
    '/assets/airplanes/ruag-ranger.jpg',
    E'## Genèse\nLe **Ranger** est un système de drone tactique conçu en coentreprise helvéto-israélienne : côté suisse **Oerlikon Contraves** et **RUAG Aerospace**, côté israélien **Israel Aerospace Industries** et Tadiran. Sa conception et une partie de sa technologie viennent du **Scout** d''IAI. La Suisse le commande par le programme d''armement 1995, pour 350 millions de francs suisses, sous la désignation **ADS 95**. Un variant antérieur, l''ADS 90, a été employé de 1988 à 1999.\n\n## Conception\nLe Ranger part d''une catapulte hydropneumatique compacte ; un système de traîneaux d''atterrissage lui permet de se poser presque partout, sur herbe, béton, neige ou glace. Long de 4,61 m pour 5,71 m d''envergure, il pèse jusqu''à 285 kg et emporte 45 kg de charge modulaire : caméra stabilisée de télévision et infrarouge, désignateur laser, radar à synthèse d''ouverture, ou matériel d''écoute. Son moteur bicylindre à deux temps de 31,5 kW le mène à 220 km/h et lui donne jusqu''à neuf heures d''endurance. Selon le constructeur, c''est le seul drone tactique certifié pour voler dans l''espace aérien civil et au-dessus de zones habitées.\n\n## Carrière opérationnelle\nLe premier système est livré à l''armée de l''air suisse en juin 1999, après un exercice militaire concluant. La Suisse reçoit 28 appareils (quatre systèmes de sept drones), exploités par l''escadrille de drones 7 à Emmen, et aussi utilisés par la police pour la reconnaissance et les recherches. Le dernier vol suisse a lieu le 27 novembre 2017. La Finlande en exploite 12 au sein de son armée de terre. En juin 2014, la Suisse choisit le **Hermes 900** pour remplacer les ADS 95 ; les sources divergent sur la fin du service, 2017 pour un vol final et novembre 2019 pour le retrait.\n\n## Place dans l''histoire\nLe Ranger a volé pour l''armée de l''air suisse de 1999 jusqu''à l''arrivée du Hermes 900, et pour l''armée de terre finlandaise. Le prototype est conservé au musée de l''aviation militaire de Dübendorf.',
    E'## Genesis\nThe **Ranger** is a tactical drone system designed as a Swiss-Israeli joint venture: on the Swiss side **Oerlikon Contraves** and **RUAG Aerospace**, on the Israeli side **Israel Aerospace Industries** and Tadiran. Its design and part of its technology come from IAI''s **Scout**. Switzerland ordered it under the 1995 Armament Programme, for CHF 350 million, under the designation **ADS 95**. An earlier variant, the ADS 90, had flown from 1988 to 1999.\n\n## Design\nThe Ranger takes off from a compact hydraulic catapult; a skid landing system lets it land almost anywhere, on grass, concrete, snow or ice. It is 4.61 m long with a 5.71 m wingspan and weighs up to 285 kg, carrying a 45 kg modular payload: a stabilised television and infrared camera, a laser designator, synthetic-aperture radar, or intercept equipment. Its 31.5 kW two-cylinder two-stroke engine gives 220 km/h and up to nine hours'' endurance. According to the maker, it is the only tactical drone certified to fly in civil airspace and over populated areas.\n\n## Operational career\nThe first system was delivered to the Swiss Air Force in June 1999 after a successful military exercise. Switzerland received 28 aircraft (four systems of seven drones), operated by Drone Squadron 7 at Emmen and also used by the police for reconnaissance and search missions. The last Swiss flight took place on 27 November 2017. Finland operated 12 in its army. In June 2014 Switzerland chose the **Hermes 900** to replace the ADS 95; sources differ on the end of service, 2017 for a final flight and November 2019 for withdrawal.\n\n## Place in history\nThe Ranger flew for the Swiss Air Force from 1999 until the arrival of the Hermes 900, and for the Finnish Army. The prototype is preserved at the Swiss Air Force museum at Dübendorf.',
    (SELECT id FROM countries WHERE code = 'CHE'),
    NULL,
    NULL,
    '1999-06-01',
    220,
    100,
    (SELECT id FROM manufacturer WHERE code = 'RUAG'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'RUAG Ranger'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'RUAG Ranger'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 4.61,
  wingspan          = 5.71,
  height            = 1.13,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 285,
  service_ceiling   = 4500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Bicylindre à deux temps (31,5 kW, 43 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1999,
  production_end    = NULL,
  units_built       = 40,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **ADS 90** : variante antérieure employée par la Suisse de 1988 à 1999\n- **ADS 95 Ranger** : version suisse, 28 appareils en quatre systèmes de sept drones\n- **Ranger finlandais (RL-01 à RL-12)** : 12 appareils de l''armée de terre finlandaise',
  variants_en       = E'- **ADS 90**: earlier variant used by Switzerland from 1988 to 1999\n- **ADS 95 Ranger**: Swiss version, 28 aircraft in four systems of seven drones\n- **Finnish Ranger (RL-01 to RL-12)**: 12 aircraft of the Finnish Army',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/ADS_95',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/RUAG_Ranger',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'MKFI',
  image_licence     = 'Public domain'
WHERE name = 'RUAG Ranger';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'RUAG Ranger';
