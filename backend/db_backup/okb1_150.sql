-- OKB-1 150
--
-- Photo : Junkers EF 150-3.jpg
--   licence Public domain — Unknown author
--   https://commons.wikimedia.org/wiki/File:Junkers_EF_150-3.jpg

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
    'OKB-1 150',
    'OKB-1 150',
    'OKB-1 150',
    'OKB-1 150',
    'Bombardier à réaction de l''équipe allemande de Dubna, aux commandes de vol électriques, crashé en 1953',
    'Jet bomber of the German team at Dubna with electrically signalled flight controls, wrecked in 1953',
    '/assets/airplanes/okb1-150.jpg',
    E'## Genèse\nÀ la fin de la Seconde Guerre mondiale, le gouvernement soviétique « détache » de nombreux ingénieurs allemands pour qu''ils poursuivent leurs recherches sous sa surveillance. L''**OKB-1**, installé à l''usine d''État GOZ-1 de Doubna, près de Moscou, en est l''équipe la plus marquante ; **Brunolf Baade** en est le chef de bureau d''études et **Semion Alekseïev** le responsable à partir de début 1948, ce qui a longtemps fait attribuer le « 150 » à Alekseïev. Après l''EF 131 et le 140, le bureau étudie en 1948 un nouveau bombardier à réaction, le RB-2, selon un cahier des charges de l''aviation à long rayon d''action, puis le rebaptise « 150 ».\n\n## Conception\nLe 150 est en alliage léger à peau travaillante, avec une aile en flèche de 35° montée en épaule et deux réacteurs **Lioulka TR-3A** sous des nacelles. Son train est inhabituel : un train en bicyclette dont les jambes principales s''agenouillent au roulage pour permettre le décollage sur pistes plus courtes, et des béquilles de bout d''aile logées dans de grandes nacelles qui servent aussi de cloisons et de masses anti-flottement. Ses commandes de vol, électriques et entièrement assistées, comptent parmi les premières du genre : elles ont été éprouvées sur un banc d''essai et sur un Ju 388L capturé, et une turbine à air dynamique les alimente en secours. L''équipage de cinq personnes dispose de tourelles télécommandées dorsale et arrière, d''un radar de cartographie sous le nez et d''une soute pour 6 000 kg de bombes.\n\n## Essais\nLe projet avance lentement, car cette équipe étrangère reçoit peu de ressources, et le bureau doit s''arrêter en juin et juillet 1949 pour convertir le 140 en 140-R. Les essais en vol commencent en septembre 1952 et se déroulent au ralenti, entre météo et défauts à corriger. Le dix-septième vol, le 9 mai 1953, est le dernier : le pilote Iakov Vernikov arrondit mal, l''avion rebondit et retombe sur la piste d''environ 10 m de haut. Les dégâts sont importants mais réparables ; l''appareil n''est jamais remis en état et ses éléments sont dispersés entre d''autres bureaux.\n\n## Place dans l''histoire\nLe 150 est le dernier avion de l''équipe allemande de Doubna : l''OKB-1 est dissous et les ingénieurs sont rapatriés en République démocratique allemande, où ils conçoivent ensuite l''avion de ligne Baade 152. Une version de reconnaissance tactique, le **150-R**, n''a pas dépassé le stade de la maquette. Le 150 reste un exemple précoce d''avion à commandes de vol tout électriques, sans calculateur, et de ce que pouvait produire une équipe étrangère privée de priorité.',
    E'## Genesis\nAt the end of the Second World War the Soviet government ''seconded'' many German engineers to continue their research under its supervision. **OKB-1**, set up at the state plant GOZ-1 at Dubna near Moscow, was the most significant of these teams; **Brunolf Baade** was its chief designer and **Semyon Alekseyev** its supervisor from early 1948, which long led to the ''150'' being credited to Alekseyev. After the EF 131 and the 140, the bureau began studying a new jet bomber in 1948, the RB-2, to a long-range aviation specification, and then renamed it ''150''.\n\n## Design\nThe 150 was built of light alloy stressed skin, with a 35° swept shoulder-mounted wing and two **Lyul''ka TR-3A** turbojets in nacelles. Its undercarriage was unusual: a bicycle arrangement whose main legs knelt during the take-off run to allow shorter runways, plus outrigger legs in large wingtip pods that also served as end plates and anti-flutter balance weights. Its electrically signalled, fully powered flying controls were among the first of their kind: they were proven on a test rig and on a captured Ju 388L, and a ram air turbine supplied back-up power. The crew of five had remotely controlled dorsal and tail barbettes, a ground-mapping radar under the nose and a bay for 6,000 kg of bombs.\n\n## Testing\nProgress was slow, because the foreign team received few resources, and the bureau had to stop in June and July 1949 to convert the 140 into the 140-R. Flight trials began in September 1952 and went slowly, hampered by weather and defects to correct. The seventeenth flight, on 9 May 1953, was the last: pilot Yakov Vernikov misjudged the flare, the aircraft ballooned and dropped onto the runway from about 10 m. The damage was extensive but repairable; the aircraft was never repaired and its parts were dispersed to other bureaux.\n\n## Place in history\nThe 150 was the last aircraft of the German team at Dubna: OKB-1 was disbanded and the engineers were repatriated to the German Democratic Republic, where they went on to design the Baade 152 airliner. A tactical reconnaissance version, the **150-R**, never went beyond a mock-up. The 150 remains an early example of an aircraft with all-electric flight controls and no computer, and of what a foreign team deprived of priority could produce.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1948-01-01',
    '1952-09-01',
    NULL,
    970,
    4500,
    (SELECT id FROM manufacturer WHERE code = 'OKB1'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'OKB-1 150'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'OKB-1 150'), (SELECT id FROM tech WHERE name = 'Aile en flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'OKB-1 150'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 26.74,
  wingspan          = 24.1,
  height            = 7.6,
  wing_area         = 158,
  empty_weight      = 26100,
  mtow              = 47000,
  service_ceiling   = 12500,
  climb_rate        = 16.66,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 5,

  -- Strate 2 : motorisation
  engine_name       = 'Lioulka TR-3A',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 49.05,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **150** : prototype de bombardier à réaction, seul exemplaire construit\n- **150-R** : version de reconnaissance tactique à photographie, étudiée début 1951, maquette seulement\n- **Baade 152** : avion de ligne conçu et construit en RDA par le même bureau après le rapatriement',
  variants_en       = E'- **150**: jet bomber prototype, the only example built\n- **150-R**: tactical photo-reconnaissance version designed in early 1951, mock-up only\n- **Baade 152**: airliner designed and built in the GDR after the team''s repatriation',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/OKB-1_150',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'OKB-1 150';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'OKB-1 150';
