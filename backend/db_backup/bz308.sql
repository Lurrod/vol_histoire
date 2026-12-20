-- Breda-Zappata BZ.308
--
-- Photo : Breda BZ 308.jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:Breda_BZ_308.jpg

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
    'Breda-Zappata BZ.308',
    'Breda-Zappata BZ.308',
    'Breda-Zappata BZ.308',
    'Breda-Zappata BZ.308',
    'Le quadrimoteur de ligne italien resté prototype, devenu transport de l''Aeronautica Militare',
    'The Italian four-engined airliner that stayed a prototype and ended up an air force transport',
    '/assets/airplanes/breda-zappata-bz308.jpg',
    E'## Genèse\nL''ingénieur **Filippo Zappata** dessine chez **Breda**, en 1942, un quadrimoteur long-courrier pour les lignes européennes et transatlantiques. La guerre n''en fait pas une priorité : au 8 septembre 1943, seul le fuselage du prototype existe, puis les Allemands et la Commission alliée de contrôle, qui interdit tout programme aéronautique jusqu''au début de 1946, bloquent les travaux. Les sources divergent sur la reprise, entre début 1946 et janvier 1947 ; les moteurs britanniques tardent ensuite à arriver.\n\n## Conception\nLe **BZ.308** est un grand monoplan métallique à aile basse, mû par quatre moteurs en étoile **Bristol Centaurus** de 2 500 ch entraînant des hélices à cinq pales. L''empennage porte deux dérives d''extrémité et le train est escamotable. Le fuselage ovale abrite cinq hommes d''équipage et 55 passagers en deux cabines, jusqu''à 80 en version haute densité. Il atteint 573 km/h et franchit 7 700 km. Non pressurisé, il devait recevoir la pressurisation sur une version **BZ.308bis**, jamais sortie de la planche à dessin, tandis qu''un hydravion à flotteurs, le **BZ.408**, restait à l''état de projet.\n\n## Carrière opérationnelle\nLe prototype vole le 27 août 1948 aux mains de Mario Stoppani. Les essais sont bons, mais Breda, en difficulté financière et face aux avions de ligne américains, abandonne le programme malgré des commandes annoncées en 1950 par l''Inde, l''Argentine et la Perse. L''**Aeronautica Militare** récupère l''unique exemplaire (MM61802) en 1949 ou 1950 selon les sources et l''emploie en transport entre Rome et Mogadiscio. Le 21 février 1954, il est détruit par la collision avec un camion de ciment ; abandonné dans un champ en Somalie, il est ensuite démoli.\n\n## Place dans l''histoire\nUn seul BZ.308 a été construit, et son échec marque la fin de l''activité aéronautique de Breda. La presse de l''époque le comparait favorablement au Lockheed Constellation, alors référence des long-courriers. Il apparaît brièvement dans le film *Vacances romaines* (1953).',
    E'## Genesis\nIn 1942 the engineer **Filippo Zappata** drew up at **Breda** a long-range four-engined aircraft for European and transatlantic routes. The war gave it no priority: by 8 September 1943 only the prototype''s fuselage had been built, and work was then blocked by the Germans and by the Allied Control Commission, which banned all aeronautical programmes until early 1946. Sources differ on when work resumed, between early 1946 and January 1947; British engines then arrived late.\n\n## Design\nThe **BZ.308** was a large all-metal low-wing monoplane powered by four 2,500 hp **Bristol Centaurus** radial engines driving five-bladed propellers. The tailplane carried twin end-plate fins and the undercarriage retracted. The oval fuselage held a crew of five and 55 passengers in two cabins, up to 80 in a high-density layout. It reached 573 km/h and had a range of 7,700 km. Unpressurised, it was to gain pressurisation in a **BZ.308bis** that never left the drawing board, while a floatplane version, the **BZ.408**, remained a project.\n\n## Operational career\nThe prototype flew on 27 August 1948 with Mario Stoppani at the controls. Testing went well, but Breda, in financial trouble and facing American airliners, dropped the programme despite orders announced in 1950 by India, Argentina and Persia. The **Aeronautica Militare** took over the only example (MM61802) in 1949 or 1950 depending on the source and used it as a transport between Rome and Mogadishu. On 21 February 1954 it was damaged beyond repair in a collision with a cement truck; abandoned in a field in Somalia, it was later broken up.\n\n## Place in history\nOnly one BZ.308 was ever built, and its failure ended Breda''s aircraft business. The press of the day compared it favourably with the Lockheed Constellation, then the long-range benchmark. It appears briefly in the film *Roman Holiday* (1953).',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1942-01-01',
    '1948-08-27',
    '1950-01-01',
    573,
    7700,
    (SELECT id FROM manufacturer WHERE code = 'BRED'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Breda-Zappata BZ.308'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Breda-Zappata BZ.308'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 33.52,
  wingspan          = 42.1,
  height            = 7.15,
  wing_area         = 208,
  empty_weight      = 27500,
  mtow              = 46500,
  service_ceiling   = 8000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 5,

  -- Strate 2 : motorisation
  engine_name       = 'Bristol Centaurus 568 (2 500 ch)',
  engine_count      = 4,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1946,
  production_end    = 1948,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **BZ.308** : le prototype unique, quadrimoteur de 55 passagers\n- **BZ.308bis** : version pressurisée, restée à l''état de projet\n- **BZ.408** : hydravion à deux flotteurs sous les ailes, resté à l''état de projet',
  variants_en       = E'- **BZ.308**: the single prototype, a four-engined 55-passenger aircraft\n- **BZ.308bis**: pressurised version, never built\n- **BZ.408**: floatplane with two underwing floats, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Breda-Zappata_BZ.308',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Breda-Zappata_BZ.308',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Breda-Zappata BZ.308';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Breda-Zappata BZ.308';
