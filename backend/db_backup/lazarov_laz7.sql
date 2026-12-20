-- Lazarov Laz-7
--
-- Photo : LAZ7-Airshow2011.jpg
--   licence CC BY-SA 3.0 — Gonzosft
--   https://commons.wikimedia.org/wiki/File:LAZ7-Airshow2011.jpg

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
    'Lazarov Laz-7',
    'Lazarov Laz-7',
    'Lazarov Laz-7',
    'Lazarov Laz-7',
    'Premier avion de série entièrement bulgare, école de pilotage et bombardier léger de nuit',
    'Bulgaria''s first mass-produced home-designed aircraft, a pilot trainer and night light bomber',
    '/assets/airplanes/lazarov-laz7.jpg',
    E'## Genèse\nEn avril 1946, la Yougoslavie publie un cahier des charges pour un avion d''entraînement élémentaire. **Tsvetan Lazarov**, chef de la conception à la fabrique d''État bulgare **DSF**, monte une équipe et soumet le **Laz-7** en juin ; il arrive deuxième, derrière l''**Ikarus Aero 2**, et deux prototypes sont commandés par Belgrade. La Bulgarie, qui doit remplacer de nombreux pilotes écartés pour manque de fiabilité politique et dont la flotte d''écolage est vieillissante, adopte elle-même l''avion.\n\n## Conception\nC''est un monoplan à aile basse en bois et métal, au fuselage en tubes d''acier recouvert de contreplaqué et de toile, avec un poste fermé pour deux. Le premier prototype vole le 12 juin 1948 avec un **Walter Minor 6-III** de 158 ch ; il se détruit plus tard après une rupture d''aile. Le troisième prototype, de septembre 1949, reçoit un train rentrant, inverse les places (instructeur devant) et emporte deux mitrailleuses de 7,92 mm dans les ailes, avec un support pour une troisième à l''arrière et des bombes sous la voilure.\n\n## Carrière opérationnelle\nLe Laz-7 entre en service complet comme avion-école en 1950 et équipe aussi les régiments bulgares de bombardement léger de nuit. À partir de 1952, le Walter Minor surchargé souffrant de ruptures de vilebrequin, l''appareil reçoit un moteur en étoile soviétique **Shvetsov M-11FR** : c''est le **Laz-7M**, ou **Zak-1**, plus léger et plus robuste. Au total, 160 Laz-7 sont construits de 1949 à 1951 et 150 Laz-7M jusqu''en 1954. Dès 1958, environ 120 appareils désarmés passent aux aéro-clubs de l''organisation DOSO, comme avions de navigation et remorqueurs de planeurs, jusqu''à la fin des années 1960.\n\n## Place dans l''histoire\nLe Laz-7 et le Laz-7M sont les derniers avions produits en série en Bulgarie pendant de nombreuses années, toute la production aéronautique du pays étant arrêtée en 1954 sur ordre du COMECON. Deux Zak-1 sont conservés au musée de l''aviation de Plovdiv et un Laz-7 est exposé devant l''état-major de l''armée de l''Air à Sofia.',
    E'## Genesis\nIn April 1946 Yugoslavia issued a specification for an elementary trainer. **Tsvetan Lazarov**, chief designer at the Bulgarian State Aircraft Factory (**DSF**), set up a team and submitted the **Laz-7** in June; it placed second behind the **Ikarus Aero 2**, and Belgrade ordered two prototypes. Bulgaria, which had to replace the many pilots dismissed for political unreliability and whose training fleet was ageing, adopted the aircraft for itself.\n\n## Design\nIt is a low-wing monoplane of wood and metal, with a steel-tube fuselage covered in plywood and fabric and an enclosed cockpit for two. The first prototype flew on 12 June 1948 with a 158 hp **Walter Minor 6-III**; it was later destroyed after a wing failure. The third prototype, of September 1949, had a retractable undercarriage, swapped the seats (instructor in front) and carried two 7.92 mm machine guns in the wings, with a mount for a third at the rear and bombs under the wings.\n\n## Operational career\nThe Laz-7 entered full service as a trainer in 1950 and also equipped Bulgarian night light bomber regiments. From 1952, as the overloaded Walter Minor suffered crankshaft failures, it received a Soviet **Shvetsov M-11FR** radial engine: this was the **Laz-7M**, or **Zak-1**, lighter and stronger. In all, 160 Laz-7s were built from 1949 to 1951 and 150 Laz-7Ms up to 1954. From 1958 about 120 disarmed aircraft went to the aero clubs of the DOSO organisation, as navigation trainers and glider tugs, until the late 1960s.\n\n## Place in history\nThe Laz-7 and Laz-7M were the last aircraft mass-produced in Bulgaria for many years, all aeronautical production in the country being stopped in 1954 on COMECON orders. Two Zak-1s are preserved at the Plovdiv aviation museum and one Laz-7 is displayed outside the Air Force headquarters in Sofia.',
    (SELECT id FROM countries WHERE code = 'BGR'),
    '1946-06-01',
    '1948-06-12',
    '1950-01-01',
    212,
    675,
    (SELECT id FROM manufacturer WHERE code = 'DSF'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Lazarov Laz-7'), (SELECT id FROM armement WHERE name = 'vz. 30 7,92 mm'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lazarov Laz-7'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.8,
  wingspan          = 10.6,
  height            = 2.3,
  wing_area         = 16.4,
  empty_weight      = 770,
  mtow              = 1261,
  service_ceiling   = 5500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Shvetsov M-11FR (168 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1949,
  production_end    = 1954,
  units_built       = 310,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Laz-7** : version à Walter Minor 6-III de 158 ch, 160 exemplaires de 1949 à 1951\n- **Laz-7M (Zak-1)** : moteur en étoile Shvetsov M-11FR, structure allégée, 150 exemplaires jusqu''en 1954\n- **Laz-8** : dérivé de liaison à quatre places, un exemplaire en 1949, reconstruit à trois places pour la flottille VIP jusqu''en 1958',
  variants_en       = E'- **Laz-7**: Walter Minor 6-III 158 hp version, 160 built from 1949 to 1951\n- **Laz-7M (Zak-1)**: Shvetsov M-11FR radial engine, lighter structure, 150 built up to 1954\n- **Laz-8**: four-seat liaison derivative, one built in 1949, rebuilt as a three-seater for the VIP flight until 1958',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lazarov_Laz-7',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lazarov_Laz-7',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Gonzosft',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Lazarov Laz-7';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lazarov Laz-7';
