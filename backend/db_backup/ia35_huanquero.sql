-- DINFIA IA 35 Huanquero
--
-- Photo : DINFIA IA 35.jpg
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:DINFIA_IA_35.jpg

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
    'IA 35 Huanquero',
    'IA 35 Huanquero',
    'DINFIA IA 35 Huanquero',
    'DINFIA IA 35 Huanquero',
    'Le bimoteur à tout faire de l''aviation argentine, école de navigation, de tir et de bombardement',
    'The Argentine air force''s twin-engined all-rounder, a school for navigation, gunnery and bombing',
    '/assets/airplanes/ia35-huanquero.jpg',
    E'## Genèse\nL''**IA 35 Huanquero** est le premier appareil conçu par l''organisme d''État argentin **DINFIA** à entrer en production. L''équipe de conception est dirigée par **Kurt Tank**, ancien ingénieur de Focke-Wulf déjà auteur du chasseur **Pulqui II** ; les sources divergent toutefois, certaines attribuant l''avion à l''ingénieur allemand **Paul Klages**. Pensé d''abord comme avion de transport, il doit aussi pouvoir larguer bombes et roquettes et porter des mitrailleuses.\n\n## Conception\nLe Huanquero est un monoplan bimoteur à aile basse cantilever, entièrement métallique à l''exception des ailerons entoilés, avec un empennage horizontal surélevé à deux dérives et un train tricycle escamotable. Deux moteurs en étoile I.Ae. 19R El Indio de 620 ch entraînent des hélices tripales à pas variable. La version d''entraînement à la navigation embarque pilote, copilote, radio, instructeur et quatre élèves ; elle atteint 362 km/h, parcourt 1 570 km et tient l''air 4 h 40, 7 h 40 avec des réservoirs supplémentaires.\n\n## Carrière opérationnelle\nLe prototype vole le 21 septembre 1953 et le premier avion de série le 29 mars 1957. Sur les 100 prévus, moins de la moitié sont construits avant l''arrêt de la production au milieu des années 1960. L''armée de l''air argentine les emploie à l''entraînement à la navigation et au vol aux instruments, à l''entraînement au tir et au bombardement, au transport léger, à l''évacuation sanitaire et à la reconnaissance photographique ; la version d''attaque reçoit deux mitrailleuses Browning de 12,7 mm, des bombes de 100 kg et quatre roquettes. Jugé dépassé, le Huanquero est retiré du service le 31 décembre 1973.\n\n## Place dans l''histoire\nDans les années 1960, l''ingénieur **Hector Eduardo Ruíz** est chargé de le remotoriser avec des turbopropulseurs Turbomeca Bastan ; il en redessine au passage portes, empennage, train et nez : le projet, d''abord appelé Constancia II puis Guaraní I, aboutit au **Guaraní II**, qui prend sa place sur les chaînes. Deux Huanquero sont préservés, l''un au musée national de l''aéronautique de Morón, l''autre à la 2e brigade aérienne de Paraná.',
    E'## Genesis\nThe **IA 35 Huanquero** was the first design from the Argentine state organisation **DINFIA** to enter production. The design team was led by **Kurt Tank**, the former Focke-Wulf designer who had already produced the **Pulqui II** fighter; sources differ, however, some crediting the German engineer **Paul Klages**. Conceived first as a transport, it was also meant to drop bombs and rockets and carry machine guns.\n\n## Design\nThe Huanquero was a twin-engined, low-wing cantilever monoplane, all-metal except for its fabric-covered ailerons, with a high-mounted tailplane carrying twin fins and rudders, and a retractable tricycle undercarriage. Two I.Ae. 19R El Indio radial engines of 620 hp drove three-bladed controllable-pitch propellers. The navigation training version carried a pilot, co-pilot, radio operator, instructor and four pupils; it reached 362 km/h, covered 1,570 km and could stay aloft for 4 h 40 min, or 7 h 40 min with auxiliary tanks.\n\n## Operational career\nThe prototype flew on 21 September 1953 and the first production aircraft on 29 March 1957. Of the 100 planned, fewer than half were built before production ended in the mid-1960s. The Argentine Air Force used them for navigation and instrument training, gunnery and bombing training, light transport, air ambulance work and photographic reconnaissance; the attack version received two 12.7 mm Browning machine guns, 100 kg bombs and four rockets. Judged obsolete, the Huanquero was withdrawn from service on 31 December 1973.\n\n## Place in history\nIn the 1960s the engineer **Hector Eduardo Ruíz** was tasked with re-engining it with Turbomeca Bastan turboprops; along the way he redesigned the doors, tail, undercarriage and nose: the project, first called Constancia II then Guaraní I, led to the **Guaraní II**, which replaced it on the production lines. Two Huanqueros are preserved, one at the National Aeronautics Museum at Morón, the other at the Second Air Brigade in Paraná.',
    (SELECT id FROM countries WHERE code = 'ARG'),
    NULL,
    '1953-09-21',
    '1957-01-01',
    362,
    1570,
    (SELECT id FROM manufacturer WHERE code = 'FMA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IA 35 Huanquero'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'IA 35 Huanquero'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'IA 35 Huanquero'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.98,
  wingspan          = 19.6,
  height            = NULL,
  wing_area         = 42,
  empty_weight      = 3500,
  mtow              = 5700,
  service_ceiling   = 6400,
  climb_rate        = 5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 8,

  -- Strate 2 : motorisation
  engine_name       = 'I.Ae. 19R El Indio (620 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1957,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **IA 35 Type IA** : entraînement à la navigation et au vol aux instruments\n- **IA 35 Type IB / IU** : bombardement, avec mitrailleuses de 12,7 mm, bombes et roquettes, et entraînement au tir et au bombardement\n- **IA 35 Type II / III** : transport léger de sept passagers et avion sanitaire à quatre civières\n- **IA 35 Type IV** : reconnaissance photographique\n- **IA 35-X-III Pandora** : transport civil de dix passagers',
  variants_en       = E'- **IA 35 Type IA**: navigation and instrument trainer\n- **IA 35 Type IB / IU**: bomber, with 12.7 mm machine guns, bombs and rockets, and gunnery and bombing trainer\n- **IA 35 Type II / III**: seven-passenger light transport and four-stretcher air ambulance\n- **IA 35 Type IV**: photographic reconnaissance\n- **IA 35-X-III Pandora**: ten-passenger civil transport',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/DINFIA_IA_35_Huanquero',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/DINFIA_IA_35',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'IA 35 Huanquero';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IA 35 Huanquero';
