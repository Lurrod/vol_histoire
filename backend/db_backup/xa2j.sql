-- North American XA2J-1 Super Savage
--
-- Photo : XA2J-1 during first flight at Edwards AFB 1952.jpeg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:XA2J-1_during_first_flight_at_Edwards_AFB_1952.jpeg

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
    'North American XA2J Super Savage',
    'North American XA2J Super Savage',
    'North American XA2J-1 Super Savage',
    'North American XA2J-1 Super Savage',
    'Un AJ Savage agrandi et passé aux turbopropulseurs, condamné par ses moteurs Allison T40',
    'An enlarged, turboprop-powered AJ Savage, doomed by its Allison T40 engines',
    '/assets/airplanes/xa2j-super-savage.jpg',
    E'## Genèse\nLe XA2J naît en décembre 1947 comme une simple version à turbopropulseurs de l''**AJ Savage**, le bombardier embarqué de **North American Aviation**, dont il devait reprendre une large part des éléments. Le projet évolue pourtant peu à peu : on reconnaît que le Savage manque de performances et s''accommode mal des porte-avions, et le nouvel avion doit corriger ces deux défauts. Il s''agit d''obtenir un avion d''attaque embarqué plus rapide et mieux adapté au pont que son aîné. La construction de deux prototypes commence le 1er octobre 1948.\n\n## Conception\nLe XA2J est pour l''essentiel un Savage agrandi : aile haute sans flèche, munie de becs de bord d''attaque et de grands volets, repliable à l''extérieur des nacelles. Les deux moteurs à pistons et le turboréacteur d''appoint logé dans la queue de l''AJ cèdent la place à deux turbopropulseurs **Allison T40** de 5 035 ch, formés chacun de deux sections motrices qui entraînent de grandes **hélices contrarotatives** par une boîte de réduction commune. Les trois hommes d''équipage, pilote, copilote-bombardier et mitrailleur, sont réunis dans une cabine pressurisée à l''avant. Une vaste soute centrale reçoit jusqu''à 4 800 kg de bombes, et une tourelle de queue télécommandée à deux canons de 20 mm était prévue, sans jamais être installée.\n\n## Essais\nRetardé par ses moteurs, le premier vol n''a lieu que le 4 janvier 1952. Dès la fin de 1951, North American propose un XA2J-2 plus petit et plus léger, taillé pour la nouvelle bombe nucléaire **Mark 5**, plus compacte, et capable aussi d''appui rapproché et de mouillage de mines. Mais en octobre 1952 vole le concurrent de Douglas, le **XA3D**, commandé un an après la mise en chantier du XA2J et nettement plus performant. Après une série d''incidents dus aux moteurs, le programme est abandonné : le second prototype ne volera jamais.\n\n## Place dans l''histoire\nL''échec du XA2J tient d''abord au T40 : ce moteur ambitieux souffre d''un développement interminable, et ses sections motrices comme sa boîte de réduction se révèlent peu fiables. Le même moteur équipe d''autres appareils expérimentaux de l''époque, dont le **Douglas A2D Skyshark**, qu''il condamne de la même façon. C''est le Douglas XA3D, devenu **A-3 Skywarrior**, qui succède finalement à l''AJ Savage sur les porte-avions de l''US Navy. Avec le Super Savage s''éteint le projet d''un successeur à hélices de l''AJ Savage.',
    E'## Genesis\nThe XA2J began in December 1947 as a simple turboprop version of the **AJ Savage**, **North American Aviation**''s carrier bomber, reusing a large share of its components. The design gradually evolved, however: it was recognised that the Savage lacked performance and was a poor carrier aircraft, and the new design was to remedy both flaws. The aim was a carrier attack aircraft faster and better suited to the deck than its forebear. Construction of two prototypes began on 1 October 1948.\n\n## Design\nThe XA2J was essentially an enlarged Savage: an unswept high wing with leading-edge slats and large flaps, folding outboard of the nacelles. The AJ''s two piston engines and its tail-mounted booster jet gave way to two 5,035 hp **Allison T40** turboprops, each made up of two power sections driving large **contra-rotating propellers** through a combining gearbox. The three crew, pilot, co-pilot/bombardier and gunner, sat together in a pressurised cabin in the nose. A large central bomb bay held up to 4,800 kg of bombs, and a remotely controlled tail turret with two 20 mm cannon was planned but never fitted.\n\n## Testing\nHeld back by its engines, the first flight did not take place until 4 January 1952. As early as late 1951 North American proposed a smaller, lighter XA2J-2, sized for the new, more compact **Mark 5** nuclear bomb and also capable of close air support and minelaying. But in October 1952 Douglas''s rival **XA3D** flew; ordered a year after work on the XA2J began, it had far superior performance. After a series of engine-related mishaps the programme was abandoned: the second prototype never flew.\n\n## Place in history\nThe XA2J''s failure was above all that of the T40: an ambitious engine, it suffered protracted development, and both its power sections and its gearbox proved unreliable. The same engine powered other experimental aircraft of the time, including the **Douglas A2D Skyshark**, which it doomed in the same way. It was the Douglas XA3D, which became the **A-3 Skywarrior**, that finally succeeded the AJ Savage aboard US Navy carriers. With the Super Savage ended the plan for a propeller-driven successor to the AJ Savage.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1947-12-01',
    '1952-01-04',
    NULL,
    726,
    3508,
    (SELECT id FROM manufacturer WHERE code = 'NAA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'North American XA2J Super Savage'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'North American XA2J Super Savage'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'North American XA2J Super Savage'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'North American XA2J Super Savage'), (SELECT id FROM missions WHERE name = 'Frappe stratégique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 21.42,
  wingspan          = 21.8,
  height            = 7.37,
  wing_area         = 77.7,
  empty_weight      = 16035,
  mtow              = 27760,
  service_ceiling   = 11400,
  climb_rate        = 34.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Allison T40-A-6 (5 035 ch)',
  engine_count      = 2,
  engine_type       = 'Turbopropulseur à hélices contrarotatives',
  engine_type_en    = 'Contra-rotating turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **XA2J-1** : deux prototypes mis en chantier le 1er octobre 1948, seul le premier a volé\n- **XA2J-2** : version réduite proposée fin 1951 pour la bombe nucléaire Mark 5, l''appui rapproché et le mouillage de mines\n- **Allison T40** : deux sections motrices couplées, hélices contrarotatives, cause principale de l''échec\n- **Armement prévu** : 4 800 kg de bombes en soute, tourelle de queue à deux canons de 20 mm jamais installée',
  variants_en       = E'- **XA2J-1**: two prototypes laid down on 1 October 1948, only the first flew\n- **XA2J-2**: smaller version proposed in late 1951 for the Mark 5 nuclear bomb, close air support and minelaying\n- **Allison T40**: two coupled power sections, contra-rotating propellers, the main cause of failure\n- **Planned armament**: 4,800 kg of bombs internally, tail turret with two 20 mm cannon never fitted',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/North_American_XA2J_Super_Savage',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/North_American_XA2J_Super_Savage',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'North American XA2J Super Savage';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'North American XA2J Super Savage';
