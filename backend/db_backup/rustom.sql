-- DRDO Rustom-1
--
-- Photo : Rustom-1 UAV.jpg
--   licence CC BY-SA 4.0 — Udayblr
--   https://commons.wikimedia.org/wiki/File:Rustom-1_UAV.jpg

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
    'DRDO Rustom-1',
    'DRDO Rustom-1',
    'DRDO Rustom-1',
    'DRDO Rustom-1',
    'Le démonstrateur indien de drone MALE, dont le premier vol s''est terminé par un accident en 2009',
    'India''s MALE drone demonstrator, whose first flight ended in a crash in 2009',
    '/assets/airplanes/drdo-rustom1.jpg',
    E'## Genèse\nLe **Rustom** est une famille de drones indiens de moyenne altitude et longue endurance (MALE), conduite par l''**Aeronautical Development Establishment** (ADE), laboratoire de la **DRDO**, pour les trois armées. Son nom rend hommage au professeur **Rustom Damania**, ancien enseignant de l''Institut indien des sciences de Bangalore mort en 2001, dont l''équipe avait conçu dans les années 1980 l''avion de recherche à canard **LCRA** du laboratoire NAL. Le **Rustom-1** en dérive directement et sert de démonstrateur technologique ; la famille doit à terme remplacer ou compléter les **IAI Heron** en service.\n\n## Conception\nLe Rustom-1 mesure 5,12 m de long pour 7,9 m d''envergure et 720 kg à vide, avec un moteur à pistons Lycoming O-320 de 112 kW (150 ch). Il décolle de façon conventionnelle, sans lanceur, et doit voir jusqu''à 250 km avec caméras et radar. La DRDO y applique une méthode d''ingénierie concourante : l''industriel chargé de la production participe à la conception dès l''origine, pour éviter les délais d''un transfert de technologie en fin de projet. La famille repose sur une voilure à grand allongement, des commandes de vol numériques et des liaisons de données.\n\n## Essais\nLe premier vol, le 16 novembre 2009 près de Hosur, se termine par la perte du prototype : une erreur d''estimation de l''altitude conduit à couper le moteur par ordre depuis le sol. La DRDO affirme que roulage et décollage se sont déroulés comme prévu. Un second « premier vol » a lieu le 15 octobre 2010 : 30 minutes à 910 m. Le 12 novembre 2011, le cinquième vol dure 25 minutes à 190 km/h ; le 8 décembre 2011, le huitième emporte pour la première fois une nacelle gyrostabilisée avec caméra de jour et caméra infrarouge. Le quatorzième vol, le 8 mai 2012, atteint environ 3 500 m en 2 h 10. En 2024, le prototype totalise 65 vols d''essai.\n\n## Place dans l''histoire\nLe Rustom-1 n''entre pas en service : il prépare ses descendants. Le monomoteur **Archer**, à hélice propulsive, voit en juillet 2022 **BEL** remporter la production de 20 exemplaires de série limitée, puis décliné en **Archer-NG**, dont les deux premiers vols ont lieu en septembre et novembre 2025. Le bimoteur **Rustom-H**, de conception entièrement différente, devient le **TAPAS-BH-201** (Rustom-2).',
    E'## Genesis\nThe **Rustom** is a family of Indian medium-altitude long-endurance (MALE) drones led by the **Aeronautical Development Establishment** (ADE), a **DRDO** laboratory, for all three services. It is named after Professor **Rustom Damania**, a former teacher at the Indian Institute of Science in Bangalore who died in 2001, whose team designed the NAL laboratory''s **LCRA** canard research aircraft in the 1980s. The **Rustom-1** derives directly from it and serves as a technology demonstrator; the family is meant to replace or supplement the **IAI Heron** in service.\n\n## Design\nThe Rustom-1 is 5.12 m long with a 7.9 m wingspan and an empty weight of 720 kg, powered by a 112 kW (150 hp) Lycoming O-320 piston engine. It takes off conventionally, without a launcher, and is meant to see up to 250 km with cameras and radar. DRDO applies concurrent engineering: the production company takes part in the design from the start, to avoid the delays of a technology transfer at the end of the project. The family relies on a high-aspect-ratio wing, digital flight controls and data links.\n\n## Testing\nThe first flight, on 16 November 2009 near Hosur, ended with the loss of the prototype: a misjudgement of altitude led to the engine being shut down by ground command. DRDO stated that taxiing and take-off went as planned. A second "maiden" flight took place on 15 October 2010: 30 minutes at 910 m. On 12 November 2011 the fifth flight lasted 25 minutes at 190 km/h; on 8 December 2011 the eighth carried a stabilised gimbal with day and infrared cameras for the first time. The fourteenth flight, on 8 May 2012, reached about 3,500 m in 2 h 10 min. By 2024 the prototype had completed 65 test flights.\n\n## Place in history\nThe Rustom-1 never entered service: it prepared its descendants. The single-engine, pusher **Archer** saw **BEL** win the production of 20 limited-series units in July 2022, then developed into the **Archer-NG**, whose first two flights took place in September and November 2025. The twin-engine **Rustom-H**, of an entirely different design, became the **TAPAS-BH-201** (Rustom-2).',
    (SELECT id FROM countries WHERE code = 'IND'),
    NULL,
    '2009-11-16',
    NULL,
    190,
    200,
    (SELECT id FROM manufacturer WHERE code = 'ADE'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'En développement',
    'In development'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique')),
((SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 5.12,
  wingspan          = 7.9,
  height            = 2.4,
  wing_area         = NULL,
  empty_weight      = 720,
  mtow              = NULL,
  service_ceiling   = 6100,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming O-320 (150 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Rustom-1** : démonstrateur technologique monomoteur dérivé du LCRA, objet de cette fiche.\n- **Archer** : développement du Rustom-1, monomoteur à hélice propulsive, de reconnaissance et de renseignement ; une version armée (**SRUAV-W**) a été étudiée.\n- **Archer-NG** : drone MALE armé monomoteur à double poutre, dont le premier vol a eu lieu en septembre 2025.\n- **Rustom-H** : bimoteur de conception différente, devenu le **TAPAS-BH-201** (Rustom-2).',
  variants_en       = E'- **Rustom-1**: single-engine technology demonstrator derived from the LCRA, the subject of this entry.\n- **Archer**: development of the Rustom-1, a single-engine pusher for reconnaissance and intelligence; an armed version (**SRUAV-W**) has been studied.\n- **Archer-NG**: armed single-engine twin-boom MALE drone, first flown in September 2025.\n- **Rustom-H**: twin-engine aircraft of a different design, which became the **TAPAS-BH-201** (Rustom-2).',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/DRDO_Rustom',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Udayblr',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'DRDO Rustom-1';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'DRDO Rustom-1';
