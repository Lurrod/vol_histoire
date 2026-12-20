-- Nord 3202
--
-- Photo : AirExpo 2015 - Nord 3202 (1).jpg
--   licence CC BY-SA 4.0 — Gyrostat
--   https://commons.wikimedia.org/wiki/File:AirExpo_2015_-_Nord_3202_(1).jpg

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
    'Nord 3202',
    'Nord 3202',
    'Nord 3202',
    'Nord 3202',
    'L''entraîneur jaune canari de l''ALAT, qui a formé la plupart de ses pilotes d''avions jusqu''en 1978',
    'The canary-yellow trainer of French Army aviation, which taught most of its fixed-wing pilots until 1978',
    '/assets/airplanes/nord-3202.jpg',
    E'## Genèse\nAu début des années 1950, l''armée de Terre française cherche à remplacer les biplans **Stampe SV.4** qui servent à l''instruction. Elle se tourne vers un projet rudimentaire de la **SNCAN**, doté de capacités secondaires de voltige. Deux prototypes volent en 1954 : le Nord 3200 le 22 juin, avec un moteur Salmson 8AS-04 de 240 ch, et le Nord 3201 le 10 septembre, avec un Régnier 4L-22 de 170 ch.\n\n## Conception\nLa version de série, directement dérivée du 3200, est le **Nord 3202** : il vole en avril 1957. C''est un monoplan à aile basse cantilever, à train classique fixe et moteur en ligne Potez 4D-32 de 240 ch dans le nez. L''élève se place devant et l''instructeur derrière, en tandem sous une cabine fermée. L''avion n''est pas armé. Une seconde tranche reçoit un Potez 4D-34 de 260 ch, et dix appareils équipés d''un radiocompas deviennent des Nord 3212 pour l''instruction au vol aux instruments.\n\n## Carrière opérationnelle\nUne commande de cent appareils est passée le 6 mai 1957 ; le premier avion de série quitte la chaîne en juillet 1959. La France, engagée en Algérie, manque de pilotes, notamment pour l''aviation légère de l''armée de Terre (ALAT) : les 3202 rejoignent l''École de spécialisation de l''ALAT, dont ils deviennent les principaux avions d''entraînement. Peints en jaune canari, ils forment la majorité des pilotes d''avions de l''ALAT, en particulier ceux destinés aux avions d''observation Cessna L-19 et Max Holste MH-1521 Broussard, et servent aux démonstrations de voltige des instructeurs, en France et à l''étranger. Le 29 août 1960, le pilote de voltige **Léon Biancotto** se tue à Bratislava, à bord de son Nord 3202, lors d''un vol d''entraînement pour les championnats du monde de voltige aérienne. L''avion sert jusqu''en 1978 et recule peu à peu dès 1975 ; Aérospatiale en modifie un en Nord 3202B1B, aux ailerons agrandis, pour la voltige de la patrouille de l''ALAT.\n\n## Place dans l''histoire\nConstruit à 101 exemplaires, le Nord 3202 est le dernier avion d''entraînement militaire conçu spécifiquement pour l''ALAT. Il n''a pas été exporté : tous les appareils conservés viennent de l''armée de Terre. Après leur retrait, beaucoup ont été vendus à des particuliers et volent en rassemblements d''avions anciens, en France comme aux États-Unis ; deux sont exposés au Musée de l''Air et de l''Espace.',
    E'## Genesis\nIn the early 1950s the French Army sought to replace the **Stampe SV.4** biplanes used for training. It turned to a rudimentary **SNCAN** project with a secondary aerobatic capability. Two prototypes flew in 1954: the Nord 3200 on 22 June, with a 240 hp Salmson 8AS-04 engine, and the Nord 3201 on 10 September, with a 170 hp Régnier 4L-22.\n\n## Design\nThe production version, directly derived from the 3200, was the **Nord 3202**: it flew in April 1957. It was a cantilever low-wing monoplane with a fixed tailwheel undercarriage and a 240 hp Potez 4D-32 inline engine in the nose. The pupil sat in front and the instructor behind, in tandem under an enclosed cabin. The aircraft was unarmed. A second batch received a 260 hp Potez 4D-34, and ten aircraft fitted with a radio compass became Nord 3212s for instrument flying training.\n\n## Operational career\nAn order for a hundred aircraft was placed on 6 May 1957; the first production aircraft left the line in July 1959. France, engaged in Algeria, was short of pilots, notably for Army light aviation (ALAT): the 3202s joined the ALAT specialist school, where they became the main trainer. Painted canary yellow, they trained the majority of ALAT fixed-wing pilots, in particular those bound for the Cessna L-19 and Max Holste MH-1521 Broussard observation aircraft, and were used for the instructors'' aerobatic displays, in France and abroad. On 29 August 1960 the aerobatic pilot **Léon Biancotto** was killed at Bratislava in his Nord 3202, on a training flight for the world aerobatic championships. The type served until 1978, declining gradually from 1975; Aérospatiale modified one into a Nord 3202B1B, with enlarged ailerons, for the ALAT aerobatic team.\n\n## Place in history\nBuilt to the number of 101, the Nord 3202 was the last military trainer designed specifically for ALAT. It was not exported: all surviving aircraft come from the Army. After retirement many were sold to private owners and fly at vintage aircraft gatherings, in France as in the United States; two are displayed at the Musée de l''Air et de l''Espace.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    NULL,
    '1957-04-17',
    '1959-07-01',
    260,
    1000,
    (SELECT id FROM manufacturer WHERE code = 'SNCAN'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Nord 3202'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.12,
  wingspan          = 9.5,
  height            = 2.82,
  wing_area         = 16.26,
  empty_weight      = 824,
  mtow              = 1220,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Potez 4D-32 (240 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1959,
  production_end    = NULL,
  units_built       = 101,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Nord 3200 / 3201** : prototypes de 1954, moteurs Salmson 8AS-04 et Régnier 4L-22\n- **Nord 3202** : première tranche de série, moteur Potez 4D-32 de 240 ch, 50 exemplaires\n- **Nord 3202B** : seconde tranche, moteur Potez 4D-34 de 260 ch, 50 exemplaires\n- **Nord 3202B1B** : version de voltige de l''ALAT modifiée par Aérospatiale\n- **Nord 3212** : 3202 à radiocompas pour l''instruction aux instruments, dix exemplaires',
  variants_en       = E'- **Nord 3200 / 3201**: 1954 prototypes, Salmson 8AS-04 and Régnier 4L-22 engines\n- **Nord 3202**: first production batch, 240 hp Potez 4D-32 engine, 50 built\n- **Nord 3202B**: second batch, 260 hp Potez 4D-34 engine, 50 built\n- **Nord 3202B1B**: ALAT aerobatic version modified by Aérospatiale\n- **Nord 3212**: 3202s with radio compass for instrument training, ten converted',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Nord_3202',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Nord_3202',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Gyrostat',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Nord 3202';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Nord 3202';
