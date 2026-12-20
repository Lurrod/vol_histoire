-- Piaggio PD.808
--
-- Photo : Three-quarter view of PD-808.jpg
--   licence CC BY-SA 4.0 — ItalianAirForce
--   https://commons.wikimedia.org/wiki/File:Three-quarter_view_of_PD-808.jpg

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
    'Piaggio PD.808',
    'Piaggio PD.808',
    'Piaggio PD.808',
    'Piaggio PD.808',
    'Le jet d''affaires sans clients civils devenu avion de liaison et de guerre électronique italien',
    'The business jet that found no civil buyer and became an Italian liaison and electronic warfare aircraft',
    '/assets/airplanes/piaggio-pd808.jpg',
    E'## Genèse\nEn août 1955, **Piaggio** acquiert de **Douglas** les droits d''un programme d''avion d''affaires abandonné, dans l''espoir de s''installer sur un marché naissant. Le projet, baptisé PD.808 pour Piaggio-Douglas et d''abord appelé *Vespa Jet*, est une coentreprise : Douglas fait l''étude de base, le prototype est construit à Finale Ligure. Il vole le 29 août 1965, suivi d''un second prototype et de deux appareils de démonstration.\n\n## Conception\nLe PD.808 est un biréacteur à aile basse cantilever, avec réservoirs en bout d''aile, train tricycle escamotable et deux **Rolls-Royce Viper** logés de part et d''autre de l''arrière du fuselage, à la manière du DC-9. Prévu pour un pilote et six passagers, il atteint 852 km/h et plafonne à 13 715 m. Une version à turbosoufflantes n''a pas dépassé le stade du projet.\n\n## Carrière opérationnelle\nLes clients d''affaires ne suivent pas : le 18 juin 1968, l''un des appareils de démonstration s''écrase contre le mont Jaizkibel, près de Saint-Sébastien, et tue ses six occupants, dont l''industriel Lino Zanussi et le chef pilote d''essai de Piaggio, Davide Albertazzi. Seule l''**Aeronautica Militare** s''y intéresse et commande 25 appareils à moteurs Viper 526, pour la liaison, l''entraînement à la navigation et l''étalonnage des radars. Les versions de guerre électronique PD.808GE1 et GE2 entrent en service en 1972 et 1977 ; en pleine guerre froide, chaque pays de l''OTAN disposait de moyens de ce type. L''Aeronautica Militare en a exploité 22 de 1970 à 2003, et le dernier a quitté le service le 11 mai 2003.\n\n## Place dans l''histoire\nÉchec commercial, le PD.808 est devenu un petit outil de soutien de l''armée de l''Air italienne, pour la liaison comme pour l''étalonnage et la guerre électronique. Plusieurs appareils sont conservés, dont deux PD.808GE au musée de l''Aeronautica Militare de Vigna di Valle et à Lucques, et un PD.808VIP au musée Volandia, près de Milan-Malpensa.',
    E'## Genesis\nIn August 1955 **Piaggio** acquired from **Douglas** the rights to an abandoned business-jet programme, hoping to enter an emerging market. The project, named PD.808 for Piaggio-Douglas and first called the *Vespa Jet*, was a joint venture: Douglas did the basic design work and the prototype was built at Finale Ligure. It flew on 29 August 1965, followed by a second prototype and two civil demonstrators.\n\n## Design\nThe PD.808 was a low-wing cantilever twin-jet with wingtip tanks, retractable tricycle landing gear and two **Rolls-Royce Viper** engines mounted either side of the rear fuselage, DC-9 style. Planned for a pilot and six passengers, it reached 852 km/h and a ceiling of 13,715 m. A turbofan version never went beyond the project stage.\n\n## Operational career\nBusiness customers did not follow: on 18 June 1968 one of the demonstrators flew into Mount Jaizkibel near San Sebastian, killing all six on board, among them the industrialist Lino Zanussi and Piaggio''s chief test pilot Davide Albertazzi. Only the **Aeronautica Militare** showed interest, ordering 25 aircraft with Viper 526 engines for liaison, navigation training and radar calibration. The electronic warfare versions PD.808GE1 and GE2 entered service in 1972 and 1977; at the height of the Cold War, every NATO country had assets of this kind. The Aeronautica Militare operated 22 from 1970 to 2003, and the last one left service on 11 May 2003.\n\n## Place in history\nA commercial failure, the PD.808 became a small support tool of the Italian Air Force, for liaison as well as calibration and electronic warfare. Several survive, including two PD.808GEs at the Aeronautica Militare museum at Vigna di Valle and at Lucca, and a PD.808VIP at the Volandia museum near Milan-Malpensa.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1955-08-01',
    '1965-08-29',
    '1970-01-01',
    852,
    2128,
    (SELECT id FROM manufacturer WHERE code = 'PIA'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Piaggio PD.808'), (SELECT id FROM tech WHERE name = 'Réacteur Rolls-Royce Viper'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Piaggio PD.808'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'Piaggio PD.808'), (SELECT id FROM missions WHERE name = 'Guerre électronique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.85,
  wingspan          = 13.2,
  height            = 4.8,
  wing_area         = 20.9,
  empty_weight      = 4830,
  mtow              = 8165,
  service_ceiling   = 13715,
  climb_rate        = 27.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Viper Mk 526',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 14.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 27,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **PD.808VIP** : transport de personnalités\n- **PD.808TA** : entraîneur à la navigation\n- **PD.808RM** : étalonnage radio et radar, quatre exemplaires\n- **PD.808GE1 / GE2** : guerre électronique, en service en 1972 et 1977\n- **PD.808TF** : version à turbosoufflantes proposée, non construite',
  variants_en       = E'- **PD.808VIP**: VIP transport\n- **PD.808TA**: navigation trainer\n- **PD.808RM**: radio and radar calibration, four built\n- **PD.808GE1 / GE2**: electronic warfare, in service in 1972 and 1977\n- **PD.808TF**: proposed turbofan version, not built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Piaggio_PD-808',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Piaggio_PD.808',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'ItalianAirForce',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Piaggio PD.808';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Piaggio PD.808';
