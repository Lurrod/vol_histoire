-- Lockheed Martin X-56
--
-- Photo : X-56A Advances Toward Milestones (AFRC2018-0272-53).jpg
--   licence Public domain — NASA Armstrong Flight Research Center / NASA/Carla Thomas
--   https://commons.wikimedia.org/wiki/File:X-56A_Advances_Toward_Milestones_(AFRC2018-0272-53).jpg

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
    'Lockheed Martin X-56',
    'Lockheed Martin X-56',
    'Lockheed Martin X-56',
    'Lockheed Martin X-56',
    'Drone aux ailes volontairement souples, conçu pour apprendre à dompter le flottement',
    'Drone with deliberately flexible wings, built to learn how to tame flutter',
    '/assets/airplanes/lm-x56.jpg',
    E'## Genèse\nPour voler longtemps à haute altitude, un drone de reconnaissance a besoin d''ailes longues, fines et légères. Mais plus une aile est souple, plus elle s''expose au flottement (*flutter*), une vibration qui s''entretient d''elle-même, et aux charges dues aux rafales. Le **X-56** est conçu pour étudier ce problème : explorer les technologies des futurs drones de reconnaissance à haute altitude et longue endurance, et en particulier la suppression active du flottement et l''atténuation des charges de rafale. Il sort des **Skunk Works**, le bureau des programmes avancés de **Lockheed Martin**, et c''est la revue *Aviation Week* qui le révèle.\n\n## Conception\nLe X-56A hérite des travaux antérieurs de Lockheed sur les drones, et sa silhouette rappelle le **Polecat**, le **Sentinel** et le **DarkStar**. Modulaire, il associe un fuselage de 2,3 m de long à une aile de 8,4 m d''envergure, et vole grâce à deux petits turboréacteurs **JetCat P400** de 0,4 kN chacun. Le programme prévoit deux fuselages et quatre jeux d''ailes : des ailes rigides pour ouvrir le domaine de vol, puis des ailes très souples, véritable objet de l''étude. L''appareil est piloté à distance depuis une console au sol.\n\n## Essais\nLe X-56A vole pour la première fois le 26 juillet 2013 depuis la base d''Edwards ; vingt vols sont prévus pour l''**Air Force Research Laboratory** avant sa remise à la **NASA**. Le second exemplaire vole le 9 avril 2015 sous la conduite de la NASA. Le premier, après 16 vols avec ailes rigides, est gravement endommagé le 19 novembre 2015, peu après son décollage du lac asséché d''Edwards, lors de son premier vol avec ailes souples. Le second effectue huit vols avec ailes rigides, puis vole avec les ailes très souples le 31 août 2017. Le 9 juillet 2021, le X-56B est détruit dans un accident après une « anomalie en vol ».\n\n## Place dans l''histoire\nLe X-56 a montré qu''un mode d''instabilité, le flottement couplé du fuselage (*body freedom flutter*), pouvait être supprimé activement par les commandes de vol numériques à 200 km/h, à l''intérieur du domaine de vol normal. C''est tout l''enjeu du programme : si les commandes de vol savent dompter le flottement, les ingénieurs pourront dessiner des ailes plus élancées, plus souples, plus légères et moins traînantes. Un gain qui intéresse directement les drones de reconnaissance à haute altitude et longue endurance pour lesquels le X-56 a été conçu.',
    E'## Genesis\nTo stay aloft for long periods at high altitude, a reconnaissance drone needs long, slender and light wings. But the more flexible a wing is, the more it is exposed to flutter, a self-sustaining vibration, and to gust loads. The **X-56** was designed to study that problem: to explore technologies for future high-altitude long-endurance reconnaissance drones, and in particular active flutter suppression and gust-load alleviation. It came from the **Skunk Works**, the advanced development programmes division of **Lockheed Martin**, and was first revealed by *Aviation Week*.\n\n## Design\nThe X-56A draws on Lockheed''s earlier drone work, and its shape recalls the **Polecat**, the **Sentinel** and the **DarkStar**. Modular, it combines a fuselage 2.3 m long with an 8.4 m wing, and is powered by two small **JetCat P400** turbojets of 0.4 kN each. The programme called for two fuselages and four sets of wings: stiff wings to clear the flight envelope, then highly flexible wings, the real subject of the study. The aircraft is flown remotely from a ground-based console.\n\n## Testing\nThe X-56A first flew on 26 July 2013 from Edwards Air Force Base; twenty flights were planned for the **Air Force Research Laboratory** before it was handed over to **NASA**. The second aircraft first flew on 9 April 2015 under NASA operation. The first, after 16 flights with stiff wings, was severely damaged on 19 November 2015, shortly after taking off from the Edwards dry lakebed, on its first flexible-wing flight. The second made eight flights with stiff wings, then flew with the highly flexible wings on 31 August 2017. On 9 July 2021 the X-56B was destroyed in a crash after an ''anomaly in flight''.\n\n## Place in history\nThe X-56 showed that one instability mode, body freedom flutter, could be actively suppressed by the digital flight control system at 200 km/h, within the normal flight envelope. That is the whole point of the programme: if flight controls can tame flutter, engineers will be able to design more slender, more flexible, lighter and lower-drag wings. A gain of direct interest to the high-altitude long-endurance reconnaissance drones the X-56 was designed for.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2013-07-26',
    NULL,
    222,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LM'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin X-56'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin X-56'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.3,
  wingspan          = 8.4,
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
  engine_name       = 'JetCat P400',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 0.395,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **X-56A n° 1** : 16 vols avec ailes rigides, gravement endommagé le 19 novembre 2015 lors de son premier vol avec ailes souples\n- **X-56A n° 2** : premier vol le 9 avril 2015 sous la conduite de la NASA, premier vol avec ailes très souples le 31 août 2017\n- **X-56B** : détruit le 9 juillet 2021 après une anomalie en vol\n- **Quatre jeux d''ailes** : ailes rigides pour ouvrir le domaine de vol, ailes très souples pour l''étude du flottement',
  variants_en       = E'- **X-56A No. 1**: 16 flights with stiff wings, severely damaged on 19 November 2015 on its first flexible-wing flight\n- **X-56A No. 2**: first flight on 9 April 2015 under NASA operation, first flight with highly flexible wings on 31 August 2017\n- **X-56B**: destroyed on 9 July 2021 after an anomaly in flight\n- **Four sets of wings**: stiff wings to clear the flight envelope, highly flexible wings for the flutter study',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_Martin_X-56',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_Martin_X-56',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Carla Thomas, NASA',
  image_licence     = 'Public domain'
WHERE name = 'Lockheed Martin X-56';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed Martin X-56';
