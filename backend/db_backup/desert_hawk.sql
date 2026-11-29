-- Lockheed Martin Desert Hawk
--
-- Photo : Defense.gov News Photo 050823-F-5143G-073.jpg
--   licence Public domain — Tech. Sgt. Christopher Gish, U.S. Air Force
--   https://commons.wikimedia.org/wiki/File:Defense.gov_News_Photo_050823-F-5143G-073.jpg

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
    'Lockheed Martin Desert Hawk',
    'Lockheed Martin Desert Hawk',
    'Lockheed Martin Desert Hawk',
    'Lockheed Martin Desert Hawk',
    'Minidrone en mousse lancé au sandow, conçu en quelques mois pour veiller sur les bases américaines',
    'A foam mini-drone launched by bungee, designed in a few months to watch over American bases',
    '/assets/airplanes/desert-hawk.jpg',
    E'## Genèse\nÀ la fin de l''hiver 2002, l''US Air Force veut surveiller rapidement les abords de ses bases. Dans le cadre du programme **FPASS** (*Force Protection Airborne Surveillance System*), conduit par son Electronic Systems Center, elle passe un contrat d''urgence aux **Skunk Works** de **Lockheed Martin**. Le premier système est livré dès le début de l''été suivant. Un délai aussi court n''est possible que parce que le programme réutilise les technologies et les études de conception menées pour le microdrone **MicroStar**.\n\n## Conception\nLe Desert Hawk tient de l''avion de modélisme : construit surtout en mousse plastique, il mesure 86 cm de long pour 1,32 m d''envergure et pèse 3,2 kg, dont 1,5 kg de batterie. Un moteur électrique entraîne une hélice propulsive, ce qui le rend très silencieux. Lancé à l''aide d''un sandow, il emporte trois petites caméras à capteur CCD et tient l''air environ une heure. Il vole le plus souvent de manière autonome, l''opérateur suivant sa progression sur un ordinateur portable.\n\n## Carrière opérationnelle\nL''US Air Force l''emploie pour protéger le périmètre de ses bases jusqu''en 2007, année où le bureau FPASS remplace tous ses drones par le **RQ-11B Raven** d''AeroVironment. L''armée britannique l''adopte aussi : le 32e régiment de la Royal Artillery s''en sert comme système de surveillance tactique en Afghanistan et au Mali. Les Pays-Bas l''étudient pour leur programme de minidrones, mais lui préfèrent eux aussi le Raven.\n\n## Place dans l''histoire\nConçu et livré en quelques mois à partir de technologies existantes, le Desert Hawk montre qu''un drone de reconnaissance utile peut naître de matériaux et de méthodes proches du modélisme. Il a depuis été remplacé par le **Desert Hawk III**, plus capable et plus robuste.',
    E'## Genesis\nIn late winter 2002 the US Air Force wanted a quick way to watch over the surroundings of its bases. Under the **FPASS** (Force Protection Airborne Surveillance System) programme, run by its Electronic Systems Center, it issued a quick-reaction contract to **Lockheed Martin**''s **Skunk Works**. The first system was delivered in early summer. Such a short timescale was only possible because the programme reused technology and design studies developed for the **MicroStar** micro air vehicle.\n\n## Design\nThe Desert Hawk resembles a hobby model aircraft: built mostly of plastic foam, it is 86 cm long with a 1.32 m wingspan and weighs 3.2 kg, of which 1.5 kg is battery. An electric motor drives a pusher propeller, making it very quiet. Launched with a bungee cord, it carries three small CCD cameras and stays up for about an hour. It flies mostly under autonomous control, with the operator following its progress on a laptop computer.\n\n## Operational career\nThe US Air Force used it to protect base perimeters until 2007, when the FPASS office switched all its drones to AeroVironment''s **RQ-11B Raven**. The British Army adopted it too: the 32nd Regiment Royal Artillery used it as a tactical surveillance system in Afghanistan and Mali. The Netherlands evaluated it for their mini-drone programme but also chose the Raven.\n\n## Place in history\nDesigned and delivered within a few months from existing technology, the Desert Hawk showed that a useful reconnaissance drone could be built with materials and methods close to model-making. It has since been replaced by the more capable and rugged **Desert Hawk III**.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2002-01-01',
    NULL,
    '2002-01-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LM'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin Desert Hawk'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin Desert Hawk'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin Desert Hawk'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 0.86,
  wingspan          = 1.32,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 3.2,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique à hélice propulsive',
  engine_count      = 1,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Desert Hawk** : version d''origine du programme FPASS de l''US Air Force, livrée en 2002\n- **Desert Hawk britannique** : employé par le 32e régiment de la Royal Artillery en Afghanistan et au Mali\n- **Desert Hawk III** : successeur plus capable et plus robuste, qui remplace la version d''origine',
  variants_en       = E'- **Desert Hawk**: original version for the US Air Force FPASS programme, delivered in 2002\n- **British Desert Hawk**: used by the 32nd Regiment Royal Artillery in Afghanistan and Mali\n- **Desert Hawk III**: more capable and rugged successor that replaced the original version',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_Martin_Desert_Hawk',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_Martin_Desert_Hawk',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tech. Sgt. Christopher Gish, U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Lockheed Martin Desert Hawk';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed Martin Desert Hawk';
