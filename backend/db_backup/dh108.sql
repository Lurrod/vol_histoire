-- de Havilland DH 108 Swallow
--
-- Photo : Swallow deHavilland DH 108 Swallow TG283 (15952958488).jpg
--   licence Public domain — SDASM Archives
--   https://commons.wikimedia.org/wiki/File:Swallow_deHavilland_DH_108_Swallow_TG283_(15952958488).jpg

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
    'de Havilland DH 108',
    'de Havilland DH 108',
    'de Havilland DH 108 Swallow',
    'de Havilland DH 108 Swallow',
    'Banc d''essai sans empennage horizontal tiré du Vampire, dont les trois prototypes ont tous péri en accident',
    'Tailless swept-wing testbed derived from the Vampire, all three prototypes lost in fatal crashes',
    '/assets/airplanes/dh108-swallow.jpg',
    E'## Genèse\nEn 1944, **de Havilland** envisage un avion de ligne à réaction sans empennage horizontal, première ébauche du **DH.106 Comet**. Pour étudier une aile en flèche sans queue, l''ingénieur **John Carver Meadows Frost** dessine en octobre 1945 un banc d''essai volant, commandé à trois exemplaires (spécification E.18/45 de l''Air Ministry). Le Comet adopte finalement un empennage classique, mais le programme continue : il doit fournir des données pour le futur **DH.110** et explorer la flèche jusqu''aux abords du mur du son. Le ministère de l''Approvisionnement baptise l''appareil « Swallow », nom jamais adopté officiellement par le constructeur.\n\n## Conception\nLe DH 108 reprend la partie centrale du fuselage et le réacteur du **de Havilland Vampire**, prélevés sur deux cellules de Vampire F 1, mais remplace les poutres et l''empennage par un fuselage allongé portant une dérive unique. L''aile métallique, en flèche de 43°, offre environ 15 % de surface de plus que celle du Vampire ; le pilotage associe une gouverne de direction classique à des élevons, à la fois gouvernes de profondeur et ailerons. Les trois prototypes diffèrent : le premier est voué aux basses vitesses, le deuxième reçoit une aile à 45° munie de becs automatiques, le troisième un nez effilé, une verrière renforcée, un siège éjectable et un **Goblin 4** de 16,6 kN.\n\n## Essais\nLe premier prototype vole le 15 mai 1946 à RAF Woodbridge. Le 27 septembre 1946, le deuxième se disloque en piqué à Mach 0,9 sur l''estuaire de la Tamise : le longeron principal cède, les ailes se replient et **Geoffrey de Havilland Jr.**, fils du fondateur, est tué. Le troisième, VW120, établit le 12 avril 1948 un record du monde de vitesse sur circuit de 100 km à 974 km/h, puis **John Derry** franchit probablement le mur du son en piqué le 6 septembre 1948. VW120 s''écrase le 15 février 1950 avec le Squadron Leader **Stuart Muller-Rowland**, et le premier prototype est perdu le 1er mai 1950 lors d''essais de décrochage, avec le Squadron Leader **George Genders**.\n\n## Place dans l''histoire\nLe DH 108 est le premier avion à réaction britannique à aile en flèche et le premier sans empennage horizontal. Les trois exemplaires ont effectué 480 vols et tous ont fini en accident mortel ; le pilote d''essai **Eric « Winkle » Brown**, rescapé d''un accident en 1949, le qualifiait de « tueur ». La mort de Geoffrey de Havilland Jr. frappa l''opinion et accrédita l''idée que le mur du son était une limite infranchissable. Ses vols ont pourtant apporté à l''industrie britannique des données précieuses sur la flèche aux grandes vitesses.',
    E'## Genesis\nIn 1944 **de Havilland** was considering a tailless jet airliner, an early outline of the **DH.106 Comet**. To study how a tailless swept wing behaved, engineer **John Carver Meadows Frost** designed a flying testbed in October 1945, ordered as three aircraft to Air Ministry specification E.18/45. The Comet eventually adopted a conventional tail, but the programme went on: it was to provide data for the future **DH.110** and explore sweepback up to the threshold of the sound barrier. The Ministry of Supply named the aircraft "Swallow", a name the company never officially adopted.\n\n## Design\nThe DH 108 took the centre fuselage and engine of the **de Havilland Vampire**, drawn from two airframes on the Vampire F 1 line, but replaced the booms and tail with a lengthened fuselage carrying a single fin. The metal wing, swept at 43°, had about 15% more area than the Vampire''s; control combined a conventional rudder with elevons acting as both elevators and ailerons. The three prototypes differed: the first was meant for low speeds, the second had a 45° wing with automatic slats, the third a pointed nose, a strengthened canopy, an ejection seat and a 16.6 kN **Goblin 4**.\n\n## Testing\nThe first prototype flew on 15 May 1946 at RAF Woodbridge. On 27 September 1946 the second broke up in a dive at Mach 0.9 over the Thames Estuary: the main spar failed, the wings folded back and **Geoffrey de Havilland Jr.**, son of the company''s founder, was killed. The third, VW120, set a world speed record over a 100 km circuit at 974 km/h on 12 April 1948, and on 6 September 1948 **John Derry** probably exceeded the speed of sound in a dive. VW120 crashed on 15 February 1950, killing Squadron Leader **Stuart Muller-Rowland**, and the first prototype was lost on 1 May 1950 during stall tests, killing Squadron Leader **George Genders**.\n\n## Place in history\nThe DH 108 was the first British swept-wing jet aircraft and the first British tailless jet. The three aircraft made 480 flights and all ended in fatal crashes; test pilot **Eric "Winkle" Brown**, who escaped a crash in 1949, called it "a killer". The death of Geoffrey de Havilland Jr. struck the public and lent weight to the idea that the sound barrier could not be crossed. Yet its flights gave British industry valuable data on sweepback at high speed.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1945-10-01',
    '1946-05-15',
    NULL,
    1090,
    1175,
    (SELECT id FROM manufacturer WHERE code = 'DH'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'de Havilland DH 108'), (SELECT id FROM tech WHERE name = 'Aile en flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'de Havilland DH 108'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.08,
  wingspan          = 11.89,
  height            = NULL,
  wing_area         = 30.46,
  empty_weight      = 4055,
  mtow              = NULL,
  service_ceiling   = 10798,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'de Havilland Goblin 4',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 16.6,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **TG283** : premier prototype, aile en flèche de 43°, consacré aux basses vitesses, premier vol le 15 mai 1946\n- **TG306** : deuxième prototype, aile à 45° avec becs automatiques Handley Page et réacteur Goblin 3, perdu le 27 septembre 1946\n- **VW120** : troisième prototype, nez effilé, siège éjectable et Goblin 4, record de vitesse du 12 avril 1948\n- **480 vols** au total pour les trois appareils, tous perdus en accident',
  variants_en       = E'- **TG283**: first prototype, 43° swept wing, dedicated to low speeds, first flight on 15 May 1946\n- **TG306**: second prototype, 45° wing with Handley Page automatic slats and Goblin 3 engine, lost on 27 September 1946\n- **VW120**: third prototype, pointed nose, ejection seat and Goblin 4, speed record of 12 April 1948\n- **480 flights** in all for the three aircraft, all lost in crashes',

  -- Strate 4 : qualitatif
  nickname          = 'Swallow',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/De_Havilland_DH_108',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/De_Havilland_DH_108',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'San Diego Air and Space Museum Archives',
  image_licence     = 'Public domain'
WHERE name = 'de Havilland DH 108';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'de Havilland DH 108';
