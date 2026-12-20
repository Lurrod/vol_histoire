-- HESA Ababil
--
-- Photo : Hezbollah Ababil UAV.jpg
--   licence CC BY 2.0 — Frode Bjorshol
--   https://commons.wikimedia.org/wiki/File:Hezbollah_Ababil_UAV.jpg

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
    'HESA Ababil',
    'HESA Ababil',
    'HESA Ababil',
    'HESA Ababil',
    'Famille de drones tactiques iraniens, cible d''entraînement et espion, exportée jusqu''aux groupes armés',
    'Family of Iranian tactical drones, training target and spy, exported even to armed groups',
    '/assets/airplanes/hesa-ababil.jpg',
    E'## Genèse\nL''**Ababil** est une famille de drones tactiques multirôles monomoteurs construite par **HESA**, l''industrie aéronautique iranienne. Ses débuts sont mal connus : un annuaire spécialisé place le lancement du programme en 1986 chez Qods Aviation Industries, avec une première livraison en 1993, tandis qu''un expert le situe à l''Iran Electronics Industries, avec une production de série dès 1986. L''**Ababil-2**, mis au point dans les années 1990, vole en 1997 ou entre en production en 1992 selon les sources, qui s''accordent sur sa révélation en 1999.\n\n## Conception\nL''Ababil-2 a un fuselage cylindrique, une hélice propulsive à l''arrière, une aile arrière et un canard avant. Il mesure 2,88 m de long pour 3,25 m d''envergure et pèse au plus 83 kg ; un petit bicylindre de 25 ch lui donne 370 km/h au maximum et un rayon d''action de 120 km. Il se lance depuis une plateforme à fusée ou un camion à lanceur pneumatique, et se récupère par parachute ou sur patins. L''**Ababil-3**, en production en 2008 au plus tard et présenté officiellement en 2010, est une refonte complète en composites, d''environ 7 m d''envergure, jugée dérivée du Seeker sud-africain : 200 km/h, 100 km aller-retour, 4 heures d''autonomie, 5 000 m de plafond ; on estime à 217 le nombre d''Ababil-3 construits en juillet 2019.\n\n## Carrière opérationnelle\nEn Iran, les Ababil-2 servent surtout de cibles pour l''entraînement des équipages de défense aérienne, les Ababil-3 à la surveillance. Le **Hezbollah** reçoit en 2002 des Ababil-2 à double dérive, qu''il emploie sous le nom de Mirsad-1 ; Israël dit qu''il en possédait au moins 12 avant la guerre du Liban de 2006, pendant laquelle trois sont lancés : un F-16 israélien abat le premier le 7 août, le deuxième s''écrase au Liban le 13 août, un autre F-16 abat le troisième quelques heures plus tard, juste à l''intérieur de la frontière israélienne. Des Ababil-3 sont employés en Syrie à partir de 2012, parmi les drones les plus utilisés de la guerre civile, puis en Irak à partir de l''été 2014, peu après la chute de Mossoul , où un exemplaire tombe en territoire tenu par l''État islamique. Au Yémen, les rebelles houthis exploitent l''Ababil-T sous le nom de **Qasef-1**, avec une charge de 30 kg, surtout contre les radars des batteries Patriot saoudiennes et émiraties.\n\n## Place dans l''histoire\nLes Ababil-2 et 3 ont été largement exportés vers des gouvernements et des groupes paramilitaires du Moyen-Orient et d''ailleurs. Les Ababil-4 et 5, dévoilés en 2022, ne sont vus qu''en service iranien.',
    E'## Genesis\nThe **Ababil** is a family of single-engine multirole tactical drones built by **HESA**, the Iranian aircraft manufacturer. Its early history is unclear: a specialist yearbook places the start of the programme in 1986 at Qods Aviation Industries, with a first delivery in 1993, while an expert places it at Iran Electronics Industries, with series production from 1986. The **Ababil-2**, developed in the 1990s, flew in 1997 or entered production in 1992 depending on the source; they agree that it was revealed in 1999.\n\n## Design\nThe Ababil-2 has a cylindrical fuselage, a pusher propeller at the rear, a rear-mounted wing and a front canard. It is 2.88 m long with a 3.25 m span and weighs at most 83 kg; a small 25 hp twin-cylinder engine gives it 370 km/h at most and a combat range of 120 km. It is launched from a rocket platform or a truck with a pneumatic launcher, and recovered by parachute or on skids. The **Ababil-3**, in production by 2008 at the latest and officially unveiled in 2010, is a complete redesign in composites, about 7 m in span, thought to be derived from the South African Seeker: 200 km/h, 100 km round trip, 4 hours of endurance, a 5,000 m ceiling; an estimated 217 Ababil-3s had been built by July 2019.\n\n## Operational career\nIn Iran, Ababil-2s serve mainly as targets for training air-defence crews, and Ababil-3s for surveillance. **Hezbollah** received twin-tail Ababil-2s in 2002 and operates them as the Mirsad-1; Israel says it had at least 12 before the 2006 Lebanon War, during which three were launched: an Israeli F-16 shot down the first on 7 August, the second crashed in Lebanon on 13 August, and another F-16 shot down the third a few hours later, just inside the Israeli border. Ababil-3s were used in Syria from 2012, among the most used drones of the civil war, and then in Iraq from the summer of 2014, shortly after the fall of Mosul, where one came down in Islamic State-held territory. In Yemen the Houthi rebels operate the Ababil-T as the **Qasef-1**, with a 30 kg warhead, mainly against the radars of Saudi and Emirati Patriot batteries.\n\n## Place in history\nThe Ababil-2 and 3 have been widely exported to governments and paramilitaries in the Middle East and elsewhere. The Ababil-4 and 5, unveiled in 2022, are seen only in Iranian service.',
    (SELECT id FROM countries WHERE code = 'IRN'),
    '1986-01-01',
    '1997-01-01',
    '2001-01-01',
    370,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'HESA'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Ababil'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Ababil'), (SELECT id FROM wars WHERE name = 'Guerre du Liban de 2006')),
((SELECT id FROM airplanes WHERE name = 'HESA Ababil'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne')),
((SELECT id FROM airplanes WHERE name = 'HESA Ababil'), (SELECT id FROM wars WHERE name = 'Guerre civile yéménite')),
((SELECT id FROM airplanes WHERE name = 'HESA Ababil'), (SELECT id FROM wars WHERE name = 'Guerre contre l''État islamique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.88,
  wingspan          = 3.25,
  height            = 0.91,
  wing_area         = 1.76,
  empty_weight      = 30,
  mtow              = 83,
  service_ceiling   = 3000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 120,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'WAE-342 (25 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Ababil-2** : drone d''origine, en versions cible d''entraînement, surveillance et attaque à double dérive (Ababil-T)\n- **Ababil-3** : refonte complète en composites, dédiée à la surveillance, environ 7 m d''envergure\n- **Ababil-4 et Ababil-5** : dévoilés en 2022, plus grande autonomie, emploi de reconnaissance ou de combat\n- **Qasef-1 et Mirsad-1** : noms de l''Ababil-T chez les houthis et le Hezbollah',
  variants_en       = E'- **Ababil-2**: original drone, in target, surveillance and twin-tail attack (Ababil-T) versions\n- **Ababil-3**: complete redesign in composites for surveillance, about 7 m in span\n- **Ababil-4 and Ababil-5**: unveiled in 2022, longer endurance, reconnaissance or combat role\n- **Qasef-1 and Mirsad-1**: names of the Ababil-T with the Houthis and Hezbollah',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Ababil',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/HESA_Ababil',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Frode Bjorshol',
  image_licence     = 'CC BY 2.0'
WHERE name = 'HESA Ababil';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'HESA Ababil';
