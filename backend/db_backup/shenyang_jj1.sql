-- Shenyang JJ-1 Hong Zhuan-503
--
-- Photo : Shenyang JJ.1.jpg
--   licence CC BY-SA 3.0 — Olaf Bichel
--   https://commons.wikimedia.org/wiki/File:Shenyang_JJ.1.jpg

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
    'Shenyang JJ-1',
    'Shenyang JJ-1',
    'Shenyang JJ-1 Hong Zhuan-503',
    'Shenyang JJ-1 Hong Zhuan-503',
    'Premier avion à réaction conçu en Chine, dessiné par une équipe dont l''âge moyen était de 22 ans',
    'The first jet aircraft designed in China, drawn up by a team whose average age was 22',
    '/assets/airplanes/shenyang-jj1.jpg',
    E'## Genèse\nDans les années 1950, la rupture avec l''Union soviétique prive la Chine de l''accès aux techniques aéronautiques modernes. Pour que son armée de l''air puisse former ses pilotes au vol à réaction, celle-ci demande à **Shenyang** de concevoir et de construire un prototype d''avion d''entraînement à réaction. Le projet démarre en octobre 1956 sous la direction de **Xu Shunshou**, secondé par **Huang Zhiqian** et **Ye Zhengda**. L''équipe compte 108 personnes, d''un âge moyen de 22 ans, pour la plupart jeunes diplômées : seuls Xu, Huang et **Lu Xiaopeng** ont déjà conçu un avion.\n\n## Conception\nLe JJ-1, surnommé Hong Zhuan-503 (« Rouge spécial »), est un biplace en tandem à aile droite et train tricycle escamotable. La place avant est couverte d''une verrière à charnière latérale, la place arrière d''une verrière coulissante, et les entrées d''air s''ouvrent de part et d''autre du poste avant. Le turboréacteur PF-1A à compresseur centrifuge, copie chinoise du Klimov RD-500, lui-même copie du Rolls-Royce Derwent, est logé au centre du fuselage et souffle par une longue tuyère jusqu''à la queue. Un canon de 23 mm était prévu ; la vitesse maximale atteint 840 km/h à 8 000 m.\n\n## Essais\nLe premier vol a lieu le 26 juillet 1958. Deux prototypes volent, et une troisième cellule sert aux essais statiques. Le programme est pourtant annulé : l''armée constate que ses pilotes passent sans difficulté des chasseurs à hélice aux chasseurs à réaction de base, et juge l''avion superflu. Le prototype 0101 est conservé au musée de l''aviation chinoise de Datangshan, au nord de Pékin.\n\n## Place dans l''histoire\nSans descendance directe, le JJ-1 reste le premier avion à réaction conçu en Chine. Il ouvre une nouvelle ère pour l''industrie aéronautique du pays ; l''un des rares membres expérimentés de son équipe, Lu Xiaopeng, dessinera une dizaine d''années plus tard le chasseur léger **Nanchang J-12**.',
    E'## Genesis\nIn the 1950s the split with the Soviet Union cut China off from modern aviation technology. So that its air force could train pilots on jets, it asked **Shenyang** to design and build a prototype jet trainer. The project began in October 1956 under **Xu Shunshou**, assisted by **Huang Zhiqian** and **Ye Zhengda**. The team numbered 108 people with an average age of 22, mostly recent graduates: only Xu, Huang and **Lu Xiaopeng** had any aircraft design experience.\n\n## Design\nThe JJ-1, nicknamed Hong Zhuan-503 ("Red Special"), was a tandem two-seater with a straight wing and retractable tricycle undercarriage. The front seat had a side-hinged canopy, the rear seat a sliding one, and the intakes were on either side of the front cockpit. The PF-1A centrifugal-compressor turbojet, a Chinese copy of the Klimov RD-500, itself a copy of the Rolls-Royce Derwent, sat in the centre fuselage and exhausted through a long jet pipe running to the tail. A 23 mm cannon was planned; maximum speed was 840 km/h at 8,000 m.\n\n## Testing\nThe first flight took place on 26 July 1958. Two prototypes flew, and a third airframe was used for static tests. The programme was nonetheless cancelled: the air force found that its pilots moved from propeller fighters to basic jet fighters without difficulty, and judged the aircraft unnecessary. Prototype 0101 is preserved at the Chinese Aviation Museum at Datangshan, north of Beijing.\n\n## Place in history\nWith no direct descendants, the JJ-1 remains the first jet aircraft designed in China. It opened a new era for the country''s aircraft industry; one of the few experienced members of its team, Lu Xiaopeng, would design the **Nanchang J-12** light fighter some ten years later.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    '1956-10-01',
    '1958-07-26',
    NULL,
    840,
    1328,
    (SELECT id FROM manufacturer WHERE code = 'SAC'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Shenyang JJ-1'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.56,
  wingspan          = 11.43,
  height            = 3.94,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 4602,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Shenyang PF-1A (copie du Klimov RD-500)',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **JJ-1 (Hong Zhuan-503)** : biplace d''entraînement à réaction en tandem, premier vol le 26 juillet 1958\n- **Deux prototypes volants**, dont le 0101 conservé à Datangshan\n- **Cellule d''essais statiques** : troisième exemplaire, jamais destiné au vol\n- **Armement prévu** : un canon automatique de 23 mm',
  variants_en       = E'- **JJ-1 (Hong Zhuan-503)**: tandem two-seat jet trainer, first flight on 26 July 1958\n- **Two flying prototypes**, including 0101 preserved at Datangshan\n- **Static test airframe**: third example, never meant to fly\n- **Planned armament**: one 23 mm automatic cannon',

  -- Strate 4 : qualitatif
  nickname          = 'Hong Zhuan-503',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Shenyang_JJ-1',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Shenyang_JJ-1',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Olaf Bichel',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Shenyang JJ-1';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Shenyang JJ-1';
