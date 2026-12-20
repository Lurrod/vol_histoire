-- Hughes H-4 Hercules « Spruce Goose »
--
-- Photo : H-4 Hercules 2.jpg
--   licence Public domain — SDASM Archives
--   https://commons.wikimedia.org/wiki/File:H-4_Hercules_2.jpg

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
    'Hughes H-4 Hercules',
    'Hughes H-4 Hercules',
    'Hughes H-4 Hercules « Spruce Goose »',
    'Hughes H-4 Hercules "Spruce Goose"',
    'L''hydravion à coque le plus grand jamais construit, en bouleau, qui n''a volé qu''une fois, sur un mille',
    'The largest seaplane ever built, made of birch, which flew only once, for a mile',
    '/assets/airplanes/hughes-h4-hercules.jpg',
    E'## Genèse\nEn 1942, les cargos alliés subissent de lourdes pertes dans l''Atlantique face aux sous-marins allemands, alors qu''il faut ravitailler la Grande-Bretagne. Le département de la Guerre demande un avion capable de traverser l''océan avec une lourde charge, sans employer de métaux stratégiques comme l''aluminium. L''idée vient de l''industriel **Henry J. Kaiser**, constructeur des cargos Liberty, qui s''associe au concepteur **Howard Hughes** : le projet s''appelle d''abord **HK-1**. Il doit transporter 68 tonnes, 750 soldats équipés ou deux chars Sherman de 30 tonnes. Le contrat de développement porte sur trois appareils en deux ans.\n\n## Conception\nSept configurations sont étudiées, avec une ou deux coques et quatre, six ou huit moteurs ; le choix se porte sur un géant à une coque, de 97,51 m d''envergure et 24 m de haut, construit en bois stratifié, en majorité du bouleau, par le procédé **Duramold** de contreplaqué et de résine, une forme de matériau composite. Les gouvernes de profondeur et de direction sont entoilées. Huit moteurs **Pratt & Whitney R-4360** de 3 000 ch entraînent des hélices de 5,23 m. Kaiser, frustré par les retards, se retire après la construction du premier appareil ; Hughes poursuit seul sous le nom de **H-4 Hercules**, avec un nouveau contrat limité à un exemplaire. Les critiques le surnomment **Spruce Goose**, un nom que Hughes déteste.\n\n## Essais\nLa guerre est finie depuis longtemps quand l''avion est prêt, et le Sénat enquête à l''été 1947 sur l''usage des fonds publics. Le 2 novembre 1947, pendant une pause des auditions, Hughes mène des essais de roulage à Long Beach ; trente-six personnes sont à bord. Lors du dernier passage, l''hydravion décolle et reste en l''air vingt-six secondes, à 21 m au-dessus de l''eau, sur environ 1,6 km ; il est encore dans l''effet de sol. Les sources divergent sur la vitesse (217 ou 129 km/h) et sur la durée du vol, qui va de 26 secondes à environ une minute. Il ne volera plus jamais ; sa charge utile et son plafond n''ont jamais été essayés.\n\n## Place dans l''histoire\nLe programme a coûté 23 millions de dollars. Après l''unique vol, une équipe de 300 personnes entretient l''avion en état de vol dans un hangar climatisé, jusqu''en 1976, à la mort de Hughes. Exposé à Long Beach de 1980 à 1992, il est ensuite transporté par barge, train et camion jusqu''à McMinnville, dans l''Oregon, où il est arrivé le 27 février 1993. C''est le plus grand hydravion jamais construit, et il a détenu l''envergure la plus grande de tous les avions ayant volé jusqu''au premier vol du Stratolaunch en 2019.',
    E'## Genesis\nIn 1942 Allied shipping in the Atlantic was suffering heavy losses to German U-boats, while Britain had to be supplied. The War Department asked for an aircraft able to cross the ocean with a heavy load, without using strategic metals such as aluminium. The idea came from industrialist **Henry J. Kaiser**, builder of the Liberty ships, who teamed up with designer **Howard Hughes**: the project was first called the **HK-1**. It was to carry 68 tonnes, 750 fully equipped troops or two 30-tonne Sherman tanks. The development contract covered three aircraft in two years.\n\n## Design\nSeven configurations were studied, with one or two hulls and four, six or eight engines; the choice fell on a single-hull giant, of 97.51 m span and 24 m height, built of laminated wood, mostly birch, using the **Duramold** plywood-and-resin process, a form of composite technology. The elevators and rudder were fabric-covered. Eight 3,000 hp **Pratt & Whitney R-4360** engines drove 5.23 m propellers. Kaiser, frustrated by the delays, withdrew after the first aircraft was built; Hughes continued alone as the **H-4 Hercules**, under a new contract limited to one example. Critics nicknamed it the **Spruce Goose**, a name Hughes disliked.\n\n## Testing\nThe war had long been over when the aircraft was ready, and the Senate was investigating the use of public funds in summer 1947. On 2 November 1947, during a break in the hearings, Hughes ran taxi tests at Long Beach; thirty-six people were on board. On the last run the flying boat lifted off and stayed airborne for twenty-six seconds, 21 m above the water, for about 1.6 km; it was still within ground effect. The sources differ on the speed (217 or 129 km/h) and on the duration of the flight, which ranges from 26 seconds to about a minute. It never flew again; its lifting capacity and ceiling were never tested.\n\n## Place in history\nThe programme cost 23 million dollars. After the single flight, a crew of 300 kept the aircraft in flying condition in a climate-controlled hangar until 1976, when Hughes died. Displayed at Long Beach from 1980 to 1992, it was then moved by barge, train and truck to McMinnville, Oregon, where it arrived on 27 February 1993. It is the largest seaplane ever built, and it held the largest wingspan of any aircraft to have flown until the first flight of the Stratolaunch in 2019.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1942-01-01',
    '1947-11-02',
    NULL,
    NULL,
    4800,
    (SELECT id FROM manufacturer WHERE code = 'HUG'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Hughes H-4 Hercules'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Hughes H-4 Hercules'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Hughes H-4 Hercules'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 66.65,
  wingspan          = 97.51,
  height            = 24.18,
  wing_area         = NULL,
  empty_weight      = 113398,
  mtow              = NULL,
  service_ceiling   = 6400,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-4360 Wasp Major (3 000 ch)',
  engine_count      = 8,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **HK-1** : désignation d''origine du projet Hughes-Kaiser, contrat de 1942 pour trois appareils\n- **H-4 Hercules** : l''unique exemplaire construit par Hughes seul, NX37602\n- **Configurations étudiées** : sept projets de 1942, à une ou deux coques et quatre à huit moteurs',
  variants_en       = E'- **HK-1**: original designation of the Hughes-Kaiser project, 1942 contract for three aircraft\n- **H-4 Hercules**: the single example built by Hughes alone, NX37602\n- **Studied configurations**: seven 1942 designs, with one or two hulls and four to eight engines',

  -- Strate 4 : qualitatif
  nickname          = 'Spruce Goose',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Hughes_H-4_Hercules',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Hughes_H-4_Hercules',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'SDASM Archives',
  image_licence     = 'Public domain'
WHERE name = 'Hughes H-4 Hercules';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Hughes H-4 Hercules';
