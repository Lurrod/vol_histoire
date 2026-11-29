-- Curtiss XF15C-1
--
-- Photo : Curtiss XF15C-1.jpg
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:Curtiss_XF15C-1.jpg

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
    'Curtiss XF15C',
    'Curtiss XF15C',
    'Curtiss XF15C-1',
    'Curtiss XF15C-1',
    'Moteur en étoile à l''avant, réacteur à l''arrière : le gros chasseur mixte voulu pour les porte-avions Midway',
    'Radial engine up front, jet in the back: the big mixed-power fighter meant for the Midway-class carriers',
    '/assets/airplanes/curtiss-xf15c.jpg',
    E'## Genèse\nEn 1943, l''US Navy s''intéresse aux chasseurs embarqués à propulsion mixte. Les réacteurs de l''époque répondent lentement à la manette, un danger en cas d''approche manquée sur porte-avions, et consomment beaucoup : un moteur à pistons assurerait la croisière et l''autonomie, le réacteur servant au combat. Deux appareils sont commandés, le petit **Ryan FR Fireball** pour les porte-avions d''escorte et le Curtiss XF15C, bien plus gros, destiné aux missions à long rayon d''action depuis les porte-avions de la classe **Midway**. Curtiss, qui juge sans issue son chasseur **XF14C** privé de moteur, soumet le projet en décembre 1943 ; le Bureau of Aeronautics commande trois prototypes le 24 février 1944, les contrats étant signés le 7 avril.\n\n## Conception\nLe XF15C-1 est un monoplace à aile basse et train tricycle. Un moteur en double étoile **Pratt & Whitney R-2800-34W** de 2 100 ch tourne dans le nez, tandis qu''un turboréacteur **Allis-Chalmers J36** de 12 kN est logé dans le fuselage arrière, alimenté par des conduits dans les emplantures d''aile. Pour simplifier le circuit, les deux moteurs brûlent la même essence aviation. L''aile à profil laminaire se replie vers le haut et le pilote dispose d''une verrière bulle. Quatre canons de 20 mm, huit roquettes de 127 mm et deux bombes de 454 kg étaient prévus, mais aucun prototype ne reçut d''armes.\n\n## Essais\nLe premier prototype vole le 28 février 1945 sans son réacteur, puis avec lui le 3 mai ; le 8 mai, il s''écrase en approche et tue son pilote, à court de carburant à cause d''une jauge bloquée et d''un voyant d''alerte peu visible. Le deuxième prototype vole le 9 juillet, le troisième en novembre. Évalué à Patuxent River à partir d''octobre, l''avion révèle de sérieux problèmes de stabilité longitudinale, directionnelle et latérale ; le 18 janvier 1946, le train avant refuse de sortir et l''appareil se pose sur le ventre. En octobre 1946, la Navy, qui ne croit plus à la propulsion mixte, arrête le programme.\n\n## Place dans l''histoire\nLe XF15C appartient à la courte génération des chasseurs mixtes commandés avant que les avions entièrement à réaction aient prouvé qu''ils pouvaient opérer depuis un porte-avions. Avec une vitesse estimée à 781 km/h et une montée de près de 1 500 m par minute, le projet promettait de surpasser tous les avions alors en service ; il atteignit 755 km/h avec ses deux moteurs. Des trois prototypes, l''un s''est écrasé et un autre a été ferraillé vers 1947. Le dernier, exposé à Quonset jusqu''à l''effondrement du toit du musée en 2014, se trouve au Hickory Aviation Museum, en Caroline du Nord.',
    E'## Genesis\nIn 1943 the US Navy became interested in mixed-power carrier fighters. Jet engines of the day responded slowly to the throttle, a danger in a missed carrier approach, and burned a lot of fuel: a piston engine would provide cruise power and range, with the jet kept for combat. Two aircraft were ordered, the small **Ryan FR Fireball** for escort carriers and the much larger Curtiss XF15C, intended for longer-range missions from the **Midway**-class carriers. Curtiss, which saw no future for its engine-starved **XF14C** fighter, put forward the design in December 1943; the Bureau of Aeronautics ordered three prototypes on 24 February 1944, with contracts signed on 7 April.\n\n## Design\nThe XF15C-1 was a single-seat, low-wing monoplane with tricycle landing gear. A 2,100 hp **Pratt & Whitney R-2800-34W** twin-row radial turned in the nose, while a 12 kN **Allis-Chalmers J36** turbojet sat in the rear fuselage, fed by ducts in the wing roots. To simplify the fuel system, both engines burned the same aviation gasoline. The laminar-flow wing folded upwards and the pilot had a bubble canopy. Four 20 mm cannon, eight 127 mm rockets and two 454 kg bombs were planned, but no prototype was ever armed.\n\n## Testing\nThe first prototype flew on 28 February 1945 without its jet, then with it on 3 May; on 8 May it crashed on approach, killing its pilot, out of fuel because of a stuck gauge and a hard-to-see warning light. The second prototype flew on 9 July, the third in November. Evaluated at Patuxent River from October, the aircraft showed serious longitudinal, directional and lateral stability problems; on 18 January 1946 the nose gear would not lower and the aircraft made a belly landing. In October 1946 the Navy, having lost faith in mixed power, ended the programme.\n\n## Place in history\nThe XF15C belongs to the short-lived generation of mixed-power fighters ordered before pure jets had proved they could operate from carriers. With an estimated top speed of 781 km/h and a climb of nearly 1,500 m per minute, the design promised to outperform every aircraft then in service; it reached 755 km/h on both engines. Of the three prototypes, one crashed and another was scrapped around 1947. The last, displayed at Quonset until the museum''s roof collapsed in 2014, is now at the Hickory Aviation Museum in North Carolina.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1943-12-01',
    '1945-02-28',
    NULL,
    755,
    2229,
    (SELECT id FROM manufacturer WHERE code = 'CW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Curtiss XF15C'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Curtiss XF15C'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Curtiss XF15C'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Curtiss XF15C'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.41,
  wingspan          = 14.63,
  height            = 4.65,
  wing_area         = 37.2,
  empty_weight      = 5737,
  mtow              = 8481,
  service_ceiling   = 12740,
  climb_rate        = 25.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-2800-34W Double Wasp (2 100 ch) + Allis-Chalmers J36 (12 kN)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile et turboréacteur',
  engine_type_en    = 'Radial engine and turbojet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **XF15C-1** : trois prototypes, le premier détruit le 8 mai 1945, le deuxième ferraillé vers 1947\n- **R-2800-34W et J36** : moteur en étoile de 2 100 ch dans le nez, turboréacteur de 12 kN dans le fuselage arrière\n- **Empennage en T** : proposé en juin 1945 pour serrer les avions au parking et améliorer leur tenue\n- **Survivant unique** : exposé au Hickory Aviation Museum, en Caroline du Nord',
  variants_en       = E'- **XF15C-1**: three prototypes, the first destroyed on 8 May 1945, the second scrapped around 1947\n- **R-2800-34W and J36**: 2,100 hp radial in the nose, 12 kN turbojet in the rear fuselage\n- **T-tail**: proposed in June 1945 to park aircraft closer together and improve handling\n- **Sole survivor**: on display at the Hickory Aviation Museum, North Carolina',

  -- Strate 4 : qualitatif
  nickname          = 'Stingaree',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Curtiss_XF15C',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Curtiss_XF15C',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Curtiss XF15C';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Curtiss XF15C';
