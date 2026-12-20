-- Alenia Aeronautica Sky-Y
--
-- Photo : Alenia Aeronautica Sky-y.jpg
--   licence Public domain — Tangopaso
--   https://commons.wikimedia.org/wiki/File:Alenia_Aeronautica_Sky-y.jpg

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
    'Alenia Sky-Y',
    'Alenia Sky-Y',
    'Alenia Aeronautica Sky-Y',
    'Alenia Aeronautica Sky-Y',
    'Drone d''endurance italien à moteur diesel, démonstrateur financé par son constructeur',
    'Italian diesel-engined endurance drone, a demonstrator funded by its manufacturer',
    '/assets/airplanes/alenia-sky-y.jpg',
    E'## Genèse\nLe **Sky-Y** est un drone d''altitude moyenne et de grande endurance (MALE) conçu par **Alenia Aeronautica** pour la démonstration et la recherche, sur fonds propres. L''appareil est présenté en juin 2007, après douze mois de développement, et vole pour la première fois le 10 juin 2007 sur le site d''essais suédois de Vidsel.\n\n## Conception\nLe Sky-Y sert de banc d''essai pour les technologies clés de ce type de drone : un moteur à carburant lourd dérivé de l''automobile, le turbodiesel **Fiat 1.9 JTD** de 170 ch, un système de décollage et d''atterrissage autonomes de jour comme de nuit, un système anticollision et une liaison de données avancée avec intégration des données des capteurs. Il mesure 9,72 m de long pour 9,94 m d''envergure et peut tenir 14 heures en vol.\n\n## Essais\nUne première campagne explore tout le domaine de vol et les performances du moteur. Le 30 octobre 2007, un vol sans faute de huit heures établit un record européen d''endurance dans la catégorie des drones de plus de 1 000 kg. Les travaux se concentrent ensuite sur le traitement et la fusion des données, avec la caméra infrarouge EOS-45 de Galileo Avionica, le radar à synthèse d''ouverture de Selex Galileo et la liaison par satellite.\n\n## Place dans l''histoire\nLe constructeur regarde alors vers un drone MALE plus grand et à double usage, tiré de l''expérience du Sky-Y : le **Molynx**. Depuis 2016, le constructeur est Leonardo-Finmeccanica, rebaptisé Leonardo en 2017, après la fusion d''Alenia Aermacchi dans l''ancienne Finmeccanica.',
    E'## Genesis\nThe **Sky-Y** is a medium-altitude long-endurance (MALE) drone designed by **Alenia Aeronautica** for demonstration and research, self-financed. The aircraft was rolled out in June 2007, after twelve months of development, and first flew on 10 June 2007 at the Swedish test area of Vidsel.\n\n## Design\nThe Sky-Y serves as a testbed for the key technologies of this type of drone: a heavy-fuel engine of automotive origin, the 170 hp **Fiat 1.9 JTD** turbodiesel, a day-and-night autonomous take-off and landing system, a collision-avoidance system and an advanced data link with sensor-data integration. It is 9.72 m long with a 9.94 m span and can stay airborne for 14 hours.\n\n## Testing\nA first campaign explored the whole flight envelope and the engine''s performance. On 30 October 2007 a spotless eight-hour flight set a European endurance record in the over-1,000 kg category. Work then focused on data processing and fusion, with the Galileo Avionica EOS-45 infrared camera, the Selex Galileo synthetic-aperture radar and the satellite data link.\n\n## Place in history\nThe manufacturer was then looking towards a larger dual-use MALE drone derived from the Sky-Y experience: the **Molynx**. Since 2016 the manufacturer has been Leonardo-Finmeccanica, renamed Leonardo in 2017, after Alenia Aermacchi merged into the former Finmeccanica.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    NULL,
    '2007-06-10',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ALN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Alenia Sky-Y'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique')),
((SELECT id FROM airplanes WHERE name = 'Alenia Sky-Y'), (SELECT id FROM tech WHERE name = 'Fusion de capteurs')),
((SELECT id FROM airplanes WHERE name = 'Alenia Sky-Y'), (SELECT id FROM tech WHERE name = 'Radar à synthèse d''ouverture'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Alenia Sky-Y'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.72,
  wingspan          = 9.94,
  height            = 1.86,
  wing_area         = NULL,
  empty_weight      = 850,
  mtow              = 1200,
  service_ceiling   = 7600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Fiat 1.9 JTD turbodiesel (170 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Sky-Y** : démonstrateur unique d''un drone d''altitude moyenne et grande endurance\n- **Molynx** : drone plus gros à double usage que le constructeur envisageait d''en tirer',
  variants_en       = E'- **Sky-Y**: the sole demonstrator of a medium-altitude long-endurance drone\n- **Molynx**: larger dual-use drone the manufacturer planned to derive from it',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Alenia_Aermacchi_Sky-Y',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tangopaso',
  image_licence     = 'Public domain'
WHERE name = 'Alenia Sky-Y';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Alenia Sky-Y';
