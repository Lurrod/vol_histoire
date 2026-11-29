-- SNCASO SO.6000 Triton
--
-- Photo : Sud-Ouest SO.6000N Triton ‘F-WFKY’ (53404474984).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Sud-Ouest_SO.6000N_Triton_%E2%80%98F-WFKY%E2%80%99_(53404474984).jpg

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
    'SNCASO SO.6000 Triton',
    'SNCASO SO.6000 Triton',
    'SNCASO SO.6000 Triton',
    'Sud-Ouest SO.6000 Triton',
    'Premier avion à réaction français, étudié en secret sous l''Occupation',
    'France''s first jet aircraft, designed in secret under the German occupation',
    '/assets/airplanes/so6000-triton.jpg',
    E'## Genèse\nL''histoire du **SO.6000 Triton** commence en 1943, dans la clandestinité : sous l''Occupation, l''ingénieur **Lucien Servanty** mène en secret l''étude d''un avion à réaction. À la Libération, l''industrie aéronautique française sort ruinée de la guerre, mais industriels et pouvoirs publics veulent rattraper leur retard en profitant des recherches allemandes sur la grande vitesse saisies par les Alliés. L''État commande cinq prototypes à la **SNCASO** : un avion à réaction conçu en France doit incarner le redressement industriel et militaire du pays.\n\n## Conception\nHormis sa propulsion, le Triton reste un appareil classique : un biplace compact et désarmé, au fuselage profond et à l''aile droite médiane. Ce fuselage spacieux peut accueillir plusieurs modèles de réacteurs, et il le faut. Le réacteur prévu, le **Rateau-Anxionnaz GTS-65** à compresseur axial, accumule les retards ; pour ne pas bloquer le programme, le premier prototype reçoit un **Junkers Jumo 004-B2** allemand de récupération, d''environ 900 kgp. Les prototypes suivants adoptent le **Rolls-Royce Nene** britannique, construit sous licence par **Hispano-Suiza**.\n\n## Essais\nLe 11 novembre 1946, par mauvais temps, **Daniel Rastel** fait décoller le premier Triton d''Orléans-Bricy. La date est choisie : un salon international de l''aviation ouvre quatre jours plus tard au Grand Palais, et le gouvernement veut montrer qu''il fait jeu égal avec l''Allemagne, le Royaume-Uni et les États-Unis. Trop faible et sujet à la surchauffe, le Jumo permet à peine de tenir l''air, et le deuxième prototype ne sert qu''aux essais statiques. Avec le Nene, les trois autres volent entre 1948 et 1950 : ils établissent un record du monde de vitesse pour biplace à 915 km/h et poussent jusqu''à 955 km/h, mais vibrations et instabilités les gênent près de ces vitesses.\n\n## Place dans l''histoire\nLe programme s''arrête au début des années 1950 sans descendance directe : la propulsion à réaction progresse si vite que le Triton est dépassé avant d''avoir servi, et le GTS-65 n''aura jamais volé. Son concepteur poursuit pourtant l''aventure : Servanty dessine ensuite l''**Espadon**, premier chasseur à réaction français de l''après-guerre, puis participe à la conception du **Concorde**. Le prototype n° 3, immatriculé F-WFKY et complété de pièces du n° 5, est exposé au musée de l''Air et de l''Espace du Bourget.',
    E'## Genesis\nThe story of the **SO.6000 Triton** began in 1943, underground: during the German occupation, engineer **Lucien Servanty** secretly led the design of a jet aircraft. At the Liberation, the French aviation industry emerged from the war in ruins, but industrialists and officials alike wanted to catch up, drawing on the German high-speed research captured by the Allies. The state ordered five prototypes from **SNCASO**: a French-designed jet was to embody the country''s industrial and military recovery.\n\n## Design\nApart from its propulsion, the Triton was a conventional aircraft: a compact, unarmed two-seater with a deep fuselage and a mid-mounted straight wing. The roomy fuselage could take several engine types, and it needed to. The intended powerplant, the axial-flow **Rateau-Anxionnaz GTS-65**, ran late; to avoid holding up the programme, the first prototype received a salvaged German **Junkers Jumo 004-B2** of about 900 kgf. The later prototypes adopted the British **Rolls-Royce Nene**, licence-built by **Hispano-Suiza**.\n\n## Testing\nOn 11 November 1946, in poor weather, **Daniel Rastel** took the first Triton into the air at Orléans-Bricy. The timing was deliberate: an international aviation exhibition opened at the Grand Palais four days later, and the government wanted to show it stood level with Germany, the United Kingdom and the United States. Underpowered and prone to overheating, the Jumo could barely sustain flight, and the second prototype was used only for static tests. With the Nene, the other three flew between 1948 and 1950: they set a world speed record for two-seaters at 915 km/h and reached up to 955 km/h, but suffered vibration and stability problems near those speeds.\n\n## Place in history\nThe programme ended in the early 1950s with no direct follow-on: jet propulsion advanced so fast that the Triton was obsolete before it could serve, and the GTS-65 never flew. Its designer carried on: Servanty went on to the **Espadon**, France''s first post-war jet fighter, then took part in the design of **Concorde**. Prototype No. 3, registered F-WFKY and completed with parts from No. 5, is displayed at the Musée de l''Air et de l''Espace at Le Bourget.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1943-01-01',
    '1946-11-11',
    NULL,
    955,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SNCASO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SNCASO SO.6000 Triton'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.41,
  wingspan          = 9.96,
  height            = NULL,
  wing_area         = 15,
  empty_weight      = NULL,
  mtow              = 4560,
  service_ceiling   = 12000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Hispano-Suiza Nene 101',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 21.6,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 5,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **SO.6000J** : deux exemplaires à réacteur Junkers Jumo 004, dont un réservé aux essais statiques\n- **SO.6000N** : trois exemplaires à réacteur Rolls-Royce Nene construit sous licence par Hispano-Suiza\n- **Rateau-Anxionnaz GTS-65** : réacteur français prévu à l''origine, jamais monté, son développement ayant été arrêté\n- **N° 03 F-WFKY** : seul survivant, exposé au Bourget avec des pièces du n° 05 F-WFKX',
  variants_en       = E'- **SO.6000J**: two aircraft powered by the Junkers Jumo 004, one of them kept for static tests\n- **SO.6000N**: three aircraft powered by the Rolls-Royce Nene, licence-built by Hispano-Suiza\n- **Rateau-Anxionnaz GTS-65**: French engine originally planned, never fitted, its development having been stopped\n- **No. 03 F-WFKY**: sole survivor, displayed at Le Bourget with parts from No. 05 F-WFKX',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/SO.6000_Triton',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sud-Ouest_Triton',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'SNCASO SO.6000 Triton';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SNCASO SO.6000 Triton';
