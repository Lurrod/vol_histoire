-- Denel Dynamics Skua
--
-- Photo : Denel Dynamics Skua.jpg
--   licence CC BY-SA 3.0 — Darren Olivier
--   https://commons.wikimedia.org/wiki/File:Denel_Dynamics_Skua.jpg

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
    'Denel Dynamics Skua',
    'Denel Dynamics Skua',
    'Denel Dynamics Skua',
    'Denel Dynamics Skua',
    'Le drone-cible sud-africain à turboréacteur qui joue l''avion d''attaque rapide pour les tirs de missiles',
    'South Africa''s turbojet target drone that plays the fast attack aircraft in missile firings',
    '/assets/airplanes/denel-skua.jpg',
    E'## Genèse\nPour mettre au point et essayer des missiles, il faut une cible qui vole comme un vrai avion d''attaque. Le **Skua**, produit par **Denel Dynamics**, division du groupe sud-africain d''aéronautique et de défense Denel, est un drone-cible à turboréacteur conçu pour simuler des avions d''attaque rapides lors d''exercices et d''essais d''armes sol-air et air-air.\n\n## Conception\nLa cellule est en matériaux composites : 6,00 m de long, 3,57 m d''envergure. Des points d''emport sous voilure reçoivent jusqu''à 160 kg de cibles remorquées et d''équipements d''accentuation de signature, et une soute interne accepte 70 kg. Le Skua atteint Mach 0,86 à 10 000 m, évolue de 10 m à 10 700 m d''altitude et tient 85 minutes à 10 000 m et Mach 0,75. Il se récupère par parachute et se pose à l''envers sur des coussins gonflables, ce qui permet aussi un amerrissage. Un système complet comprend quatre à huit drones, un camion lanceur à rampe de longueur nulle avec démarreur, et une station de contrôle mobile qui pilote deux drones en vol à la fois, jusqu''à 200 km en vue directe.\n\n## Carrière opérationnelle\nLe Skua a servi à la mise au point du missile air-air **A-Darter**, aux essais du **MAA-1 Piranha** brésilien et à ceux du missile sol-air **Umkhonto**, par Denel Dynamics puis pour l''entraînement opérationnel de la marine sud-africaine.\n\n## Place dans l''histoire\nLe Skua ne combat pas : il sert de cible. Sa carrière se mesure aux missiles qu''il a aidé à valider, de l''A-Darter à l''Umkhonto.',
    E'## Genesis\nTo develop and test missiles you need a target that flies like a real attack aircraft. The **Skua**, built by **Denel Dynamics**, a division of the South African aerospace and defence group Denel, is a turbojet target drone designed to simulate fast attack aircraft during surface-to-air and air-to-air training exercises and weapons tests.\n\n## Design\nThe airframe is made of composite materials: 6.00 m long with a 3.57 m wingspan. Under-wing hardpoints carry up to 160 kg of towed targets and signature enhancement equipment, and an internal bay takes 70 kg. The Skua reaches Mach 0.86 at 10,000 m, operates from 10 m to 10,700 m and stays aloft 85 minutes at 10,000 m and Mach 0.75. It is recovered by parachute and lands inverted on airbags, which also allows water landings. A full system comprises four to eight drones, a truck-mounted zero-length launcher with an engine starter, and a mobile ground control station that flies two drones at once, out to 200 km line of sight.\n\n## Operational career\nThe Skua was used in developing the **A-Darter** air-to-air missile, in testing the Brazilian **MAA-1 Piranha**, and in testing the **Umkhonto** surface-to-air missile, by Denel Dynamics and then for operational missile training by the South African Navy.\n\n## Place in history\nThe Skua does not fight: it serves as a target. Its career is measured by the missiles it helped to validate, from the A-Darter to the Umkhonto.',
    (SELECT id FROM countries WHERE code = 'ZAF'),
    NULL,
    NULL,
    NULL,
    913,
    200,
    (SELECT id FROM manufacturer WHERE code = 'DEN'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Denel Dynamics Skua'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Denel Dynamics Skua'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Denel Dynamics Skua'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.0,
  wingspan          = 3.57,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = 10700,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Turboréacteur',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Skua** : drone-cible à turboréacteur, lancé depuis un camion et récupéré par parachute.\n- **Système Skua** : quatre à huit drones, un camion lanceur, une station de contrôle mobile et leurs équipements de soutien.\n- **Charges sous voilure** : cibles remorquées et équipements d''accentuation de signature, jusqu''à 160 kg.',
  variants_en       = E'- **Skua**: turbojet target drone, launched from a truck and recovered by parachute.\n- **Skua system**: four to eight drones, a launcher truck, a mobile control station and support equipment.\n- **Under-wing loads**: towed targets and signature enhancement equipment, up to 160 kg.',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Denel_Dynamics_Skua',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Darren Olivier',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Denel Dynamics Skua';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Denel Dynamics Skua';
