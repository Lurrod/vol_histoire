-- Beriev A-60
--
-- Photo : Taganrog Beriev Aircraft Company Beriev A-60 IMG 7981 1725.jpg
--   licence CC BY-SA 3.0 — Alexxx1979
--   https://commons.wikimedia.org/wiki/File:Taganrog_Beriev_Aircraft_Company_Beriev_A-60_IMG_7981_1725.jpg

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
    'Beriev A-60',
    'Beriev A-60',
    'Beriev A-60',
    'Beriev A-60',
    'Il-76 transformé en laboratoire volant pour mettre au point le laser aéroporté soviétique',
    'An Il-76 turned into a flying laboratory to develop the Soviet airborne laser',
    '/assets/airplanes/beriev-a60.jpg',
    E'## Genèse\nDans les années 1970, l''URSS crée à l''usine de construction mécanique de **Taganrog** un complexe aéronautique spécial chargé de mettre au point le laser aéroporté. En 1977, le bureau d''études **Beriev** lance la conception d''un laboratoire volant baptisé **1A**. Il doit résoudre les problèmes scientifiques et techniques d''un laser embarqué et étudier la propagation des faisceaux dans les hautes couches de l''atmosphère. Son principal partenaire est le **TsKB Almaz** de **B. V. Bounkine**.\n\n## Conception\nLa base retenue est l''**Il-76MD**, profondément transformé. Le nez laisse place à une tourelle orientable qui dirige le faisceau d''un lidar de visée ; une grande tourelle dorsale escamotable tire le laser principal, dont l''optique ne pouvait pas tenir dans le nez. Deux longues nacelles courent au bas du fuselage : l''une abrite les turbogénérateurs qui alimentent le laser, l''autre le groupe auxiliaire du lidar. Les portes cargo arrière et le poste du mitrailleur de queue disparaissent, mais la rampe reste en place, car elle fait partie de la structure. Le laser, un laser au dioxyde de carbone de 1 MW, vient d''une branche de l''institut **Kourtchatov** de l''énergie atomique.\n\n## Essais\nLe 1A vole pour la première fois le 19 août 1981, aux commandes d''**E. A. Lakhmostov** ; il est détruit par un incendie en juin 1988 sur l''aérodrome d''essais de Tchkalovski. Le second laboratoire, le **1A2** immatriculé СССР-86879, reçoit une nouvelle variante du laser tirée des essais du premier et vole le 29 août 1991 avec l''équipage du pilote d''essai **V. P. Demianovski**. Mis sous cocon pendant plus de quinze ans, le programme est apparemment réactivé en mai 2009, quand des témoins aperçoivent un A-60 en vol près de Rostov-sur-le-Don et de Taganrog. C''est sur cet appareil que la Russie développe le laser aéroporté militaire **1LK222 Sokol Echelon**.\n\n## Place dans l''histoire\nEn 2016, le RA-86879 est retiré et garé sur l''aéroport de Taganrog, tandis que le ministère russe de la Défense annonce l''adoption d''« armes laser » non précisées, issues de ces recherches ; en 2020, Beriev étudie une version modernisée sur base d''**Il-76MD-90A**. Le 25 novembre 2025, pendant la guerre russo-ukrainienne, des drones ukrainiens à longue portée visent les installations de Beriev à Taganrog et détruisent le dernier A-60. Vingt ans avant que le **Boeing YAL-1** américain ne reprenne l''idée d''une tourelle de nez, cette fois pour son laser principal, l''A-60 avait ouvert la voie du laser embarqué sur un avion de transport.',
    E'## Genesis\nIn the 1970s the Soviet Union set up a special aviation complex at the **Taganrog** machine-building factory to develop airborne laser technology. In 1977 the **Beriev** design bureau began designing a flying laboratory designated **1A**. Its task was to solve the scientific and engineering problems of an airborne laser and to study how beams propagate in the upper layers of the atmosphere. Its main partner was **TsKB Almaz**, headed by **B. V. Bunkin**.\n\n## Design\nThe chosen base was the **Il-76MD**, extensively modified. The nose gave way to a steerable turret directing the beam of a targeting lidar; a large retractable dorsal turret fired the main laser, whose optics could not be fitted into the nose. Two long nacelles ran along the lower fuselage: one housed the turbo-generators powering the laser, the other the lidar''s auxiliary power unit. The rear cargo doors and the tail-gunner position were removed, but the ramp was retained, as it was a structural element. The laser, a 1 MW carbon-dioxide laser, came from a branch of the **Kurchatov** Institute of Atomic Energy.\n\n## Testing\nThe 1A first flew on 19 August 1981, flown by **E. A. Lakhmostov**; it was destroyed by fire in June 1988 at the Chkalovsky test airfield. The second laboratory, the **1A2** registered СССР-86879, received a new variant of the laser derived from the tests of the first and flew on 29 August 1991 with a crew led by test pilot **V. P. Demyanovskiy**. Mothballed for more than fifteen years, the programme was apparently reactivated in May 2009, when eyewitnesses saw an A-60 flying near Rostov-on-Don and Taganrog. It was on this aircraft that Russia developed the military airborne laser **1LK222 Sokol Eshelon**.\n\n## Place in history\nIn 2016 RA-86879 was retired and parked at Taganrog airport, while the Russian Ministry of Defence announced the adoption of unspecified ''laser weapons'' based on this research; in 2020 Beriev was exploring an upgraded version based on the **Il-76MD-90A**. On 25 November 2025, during the Russo-Ukrainian War, Ukrainian long-range drones struck the Beriev facilities at Taganrog and destroyed the last A-60. Twenty years before the American **Boeing YAL-1** took up the idea of a nose turret, this time for its main laser, the A-60 had pioneered the airborne laser on a transport aircraft.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1977-01-01',
    '1981-08-19',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BER'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Beriev A-60'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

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
  service_ceiling   = NULL,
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
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **1A** : premier laboratoire volant, premier vol le 19 août 1981, détruit par un incendie en juin 1988\n- **1A2 (СССР-86879, puis RA-86879)** : second laboratoire, nouvelle variante du laser, premier vol le 29 août 1991\n- **1LK222 Sokol Echelon** : laser aéroporté militaire développé sur l''A-60\n- **Projet sur Il-76MD-90A** : version modernisée étudiée par Beriev en 2020',
  variants_en       = E'- **1A**: first flying laboratory, first flight on 19 August 1981, destroyed by fire in June 1988\n- **1A2 (СССР-86879, later RA-86879)**: second laboratory with a new laser variant, first flight on 29 August 1991\n- **1LK222 Sokol Eshelon**: military airborne laser developed on the A-60\n- **Il-76MD-90A project**: upgraded version explored by Beriev in 2020',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Beriev_A-60',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Beriev_A-60',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alexxx1979',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Beriev A-60';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Beriev A-60';
