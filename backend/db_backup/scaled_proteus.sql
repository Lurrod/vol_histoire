-- Scaled Composites Model 281 Proteus
--
-- Photo : ERAST Program Proteus Aircraft in Flight over the Mojave Desert in California (EC99-45110-11).jpg
--   licence Public domain — NASA/Patrick Wright
--   https://commons.wikimedia.org/wiki/File:ERAST_Program_Proteus_Aircraft_in_Flight_over_the_Mojave_Desert_in_California_(EC99-45110-11).jpg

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
    'Scaled Composites Proteus',
    'Scaled Composites Proteus',
    'Scaled Composites Model 281 Proteus',
    'Scaled Composites Model 281 Proteus',
    'Avion à ailes en tandem de Burt Rutan, relais volant devenu laboratoire de la haute altitude',
    'Burt Rutan''s tandem-wing aircraft, a flying relay turned high-altitude laboratory',
    '/assets/airplanes/scaled-proteus.jpg',
    E'## Genèse\nLe **Proteus** naît d''un projet de télécommunications : faire tourner un avion pendant des heures à très haute altitude au-dessus d''une ville pour en faire un relais, la plate-forme **HALO** (*high-altitude, long operation*) d''Angel Technologies. **Burt Rutan** en dessine la formule pour **Scaled Composites**. Le Proteus devait être le premier d''une série construite à Montrose, au Colorado, par une filiale qui n''a jamais vu le jour ; seul ce prototype a été construit. Il effectue son premier vol le 26 juillet 1998 à Mojave.\n\n## Conception\nLe Proteus associe deux ailes en tandem à une cellule entièrement en composite, en sandwich graphite-époxy. Son envergure de 23,65 m peut être portée à 28 m avec des saumons amovibles, et deux turboréacteurs double flux **Williams FJ44-2** de 10,2 kN le mènent à 18 600 m en milieu de mission. Ses deux pilotes occupent une cabine pressurisée, mais l''avion peut aussi mener ses missions de façon semi-autonome ou être piloté à distance depuis le sol. Dans le cadre du projet **ERAST**, le centre Dryden de la NASA l''aide à mettre au point un pilote automatique de maintien en position et une liaison de données par satellite ; ses charges utiles se fixent sous un pylône ventral.\n\n## Carrière opérationnelle\nEn juin 1999, il rallie sans escale Bangor, dans le Maine, au Salon du Bourget, où il vole chaque jour. Il enchaîne ensuite les missions scientifiques pour la NASA et le département de l''Énergie, dont TRACE-P en 2001. Le 25 octobre 2000, **Mike Melvill** et **Robert Waldmiller** le mènent à 19 277 m, record du monde d''altitude dans sa catégorie. Il sert aussi la défense : nacelle-cible pour le laser aéroporté du **Boeing YAL-1** en 2002, drone de substitution pour des essais de détection et d''évitement en 2002 et 2003, largage d''une bombe inerte de 227 kg au-dessus de Nellis le 24 février 2005, puis, à partir d''avril 2006, essais du radar MP-RTIP destiné au **RQ-4 Global Hawk**.\n\n## Place dans l''histoire\nLe Proteus a montré qu''un même avion pouvait servir tour à tour de relais de télécommunications, de laboratoire de l''atmosphère et de banc d''essai militaire. Sa voilure a été reprise pour le **White Knight**, l''avion porteur des engins spatiaux de Rutan. Propriété de **Northrop Grumman**, dont Scaled Composites est devenue filiale, il sert à explorer les technologies des drones, pilotable depuis son poste, depuis une station au sol ou de façon semi-autonome ; une version entièrement sans pilote, le **Model 395**, a été proposée au concours *Hunter-Killer* de l''US Air Force.',
    E'## Genesis\nThe **Proteus** grew out of a telecommunications project: keeping an aircraft circling for hours at very high altitude over a city to act as a relay, Angel Technologies'' **HALO** (high-altitude, long operation) platform. **Burt Rutan** devised the layout for **Scaled Composites**. The Proteus was to be the first of a series built in Montrose, Colorado, by a spin-off that never came into being; only this prototype was built. It first flew on 26 July 1998 at Mojave.\n\n## Design\nThe Proteus combines two tandem wings with an all-composite graphite-epoxy sandwich airframe. Its 23.65 m wingspan can be extended to 28 m with removable wingtips, and two **Williams FJ44-2** turbofans of 10.2 kN take it to 18,600 m at mid-mission. Its two pilots sit in a pressurised cabin, but the aircraft can also fly its missions semi-autonomously or be flown remotely from the ground. Under the **ERAST** project, NASA''s Dryden centre helped develop a station-keeping autopilot and a satellite data link; payloads are carried on a ventral pylon.\n\n## Operational career\nIn June 1999 it flew non-stop from Bangor, Maine, to the Paris Air Show, where it flew every day. It then flew a string of science missions for NASA and the Department of Energy, among them TRACE-P in 2001. On 25 October 2000 **Mike Melvill** and **Robert Waldmiller** took it to 19,277 m, a world altitude record in its class. It also served defence work: a target pod for the **Boeing YAL-1** airborne laser in 2002, a surrogate drone for detect-and-avoid trials in 2002 and 2003, the release of an inert 227 kg bomb over Nellis on 24 February 2005, then, from April 2006, tests of the MP-RTIP radar intended for the **RQ-4 Global Hawk**.\n\n## Place in history\nThe Proteus showed that one aircraft could serve in turn as a telecommunications relay, an atmospheric laboratory and a military test bed. Its wing was adapted for the **White Knight**, the carrier aircraft for Rutan''s spacecraft. Owned by **Northrop Grumman**, of which Scaled Composites became a subsidiary, it is used to explore drone technologies, flown from its cockpit, from a ground station or semi-autonomously; a fully uncrewed version, the **Model 395**, was offered for the US Air Force Hunter-Killer competition.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1998-07-26',
    NULL,
    504,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SCA'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Scaled Composites Proteus'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Scaled Composites Proteus'), (SELECT id FROM tech WHERE name = 'Conception aérodynamique pour haute altitude'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Scaled Composites Proteus'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 17.17,
  wingspan          = 23.65,
  height            = 5.38,
  wing_area         = 27.92,
  empty_weight      = 2658,
  mtow              = 5670,
  service_ceiling   = 18593,
  climb_rate        = 17,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Williams FJ44-2',
  engine_count      = 2,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 10.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Model 281 Proteus** : exemplaire unique, ailes en tandem, envergure de 23,65 m portée à 28 m avec saumons amovibles\n- **Configuration Crystal-FACE** (2002) : plans canard de 3 m et rallonges de saumons pour l''étude des cirrus tropicaux\n- **Model 395** : version entièrement sans pilote proposée avec Northrop Grumman au concours Hunter-Killer de l''US Air Force\n- **Model 318 White Knight** : avion porteur dont la voilure reprend celle du Proteus',
  variants_en       = E'- **Model 281 Proteus**: single example, tandem wings, 23.65 m span extended to 28 m with removable wingtips\n- **Crystal-FACE configuration** (2002): 3 m canards and wingtip extensions for the study of tropical cirrus clouds\n- **Model 395**: fully uncrewed version offered with Northrop Grumman for the US Air Force Hunter-Killer competition\n- **Model 318 White Knight**: carrier aircraft whose wing is adapted from the Proteus',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Scaled_Composites_Proteus',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Scaled_Composites_Proteus',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Patrick Wright, NASA',
  image_licence     = 'Public domain'
WHERE name = 'Scaled Composites Proteus';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Scaled Composites Proteus';
