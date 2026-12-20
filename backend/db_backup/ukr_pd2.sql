-- Ukrspecsystems PD-2
--
-- Photo : UKRSPECSYSTEMS PD-2 photo 1.jpg
--   licence CC BY-SA 4.0 — DoroshenkoE
--   https://commons.wikimedia.org/wiki/File:UKRSPECSYSTEMS_PD-2_photo_1.jpg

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
    'Ukrspecsystems PD-2',
    'Ukrspecsystems PD-2',
    'Ukrspecsystems PD-2',
    'Ukrspecsystems PD-2',
    'Drone ukrainien de reconnaissance né de l''élan des volontaires, capable de porter de petites bombes',
    'Ukrainian reconnaissance drone born of the volunteers'' drive, able to carry small bombs',
    '/assets/airplanes/ukrspecsystems-pd2.jpg',
    E'## Genèse\nDepuis la guerre russo-ukrainienne commencée en 2014, les forces armées ukrainiennes ont un besoin pressant de drones, surtout de reconnaissance. Des volontaires achètent des drones civils, qu''ils utilisent tels quels ou modifient pour l''armée. L''organisation de volontaires **People''s Project**, créée pour aider les militaires dans l''est du pays, se heurte à la réticence de certains fabricants étrangers à lui vendre leurs appareils. Elle met alors au point avec **Ukrspecsystems** le **PD-1**, où « PD » signifie *People''s Drone*, le drone du peuple.\n\n## Conception\nLe **PD-2** en est une modernisation profonde, avec une charge utile, une portée de liaison et d''autres éléments améliorés. Les sources divergent sur les dates : 2019 pour le premier vol, 2020 pour la mise au point. Il grimpe jusqu''à 3 000 m et tient jusqu''à 10 heures en l''air. Sa conception modulaire lui permet de décoller sur une piste, ou, avec des modules amovibles comportant des moteurs supplémentaires, à la verticale. Conçu pour la reconnaissance aérienne, il peut aussi emporter des bombes à charge explosive de 3 kg au plus.\n\n## Carrière opérationnelle\nLe système se compose de deux drones de reconnaissance, d''une station de contrôle au sol et d''un poste de commandement mobile monté sur un minibus à quatre roues motrices. Les forces armées ukrainiennes en sont l''utilisateur principal et le PD-2 est présenté comme en service.\n\n## Place dans l''histoire\nLe PD-2 illustre le passage de drones civils détournés à des drones pensés pour l''armée et construits par une industrie ukrainienne. Son origine, la réponse de volontaires au refus de vendre de certains fabricants étrangers, explique le nom de sa famille.',
    E'## Genesis\nSince the Russo-Ukrainian war that began in 2014, the Ukrainian armed forces have had a pressing need for drones, above all for reconnaissance. Volunteers bought civilian drones, which they used as they were or modified for the army. The **People''s Project** volunteer organisation, set up to help the military in the east of the country, met with reluctance from some foreign makers to sell it their aircraft. It then developed the **PD-1** with **Ukrspecsystems**, where ''PD'' stands for *People''s Drone*.\n\n## Design\nThe **PD-2** is a deep modernisation of it, with improved payload, communication range and other features. Sources differ on the dates: 2019 for the first flight, 2020 for the development. It climbs to 3,000 m and stays up for up to 10 hours. Its modular design lets it take off from a runway or, with removable modules carrying additional motors, vertically. Designed for aerial reconnaissance, it can also carry bombs with warheads of up to 3 kg.\n\n## Operational career\nThe system consists of two reconnaissance drones, a ground control station and a mobile command post mounted on a four-wheel-drive minibus. The Ukrainian armed forces are its main user, and the PD-2 is presented as in service.\n\n## Place in history\nThe PD-2 illustrates the move from diverted civilian drones to drones designed for the army and built by a Ukrainian industry. Its origin, a volunteer response to some foreign makers'' refusal to sell, explains the name of its family.',
    (SELECT id FROM countries WHERE code = 'UKR'),
    NULL,
    '2019-01-01',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'UKRS'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Ukrspecsystems PD-2'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = 3000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **PD-1** : premier drone de la famille, né de l''initiative de volontaires\n- **PD-2** : modernisation profonde, décollage sur piste\n- **PD-2 à décollage vertical** : modules amovibles comportant des moteurs supplémentaires',
  variants_en       = E'- **PD-1**: first drone of the family, born of a volunteer initiative\n- **PD-2**: deep modernisation, runway take-off\n- **Vertical take-off PD-2**: removable modules carrying additional motors',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Ukrspecsystems_PD-2',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'DoroshenkoE',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Ukrspecsystems PD-2';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Ukrspecsystems PD-2';
