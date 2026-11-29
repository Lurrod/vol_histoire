-- Yakovlev Yak-30
--
-- Photo : Яковлев Як-30 (RA-0841G).jpg
--   licence CC BY-SA 4.0 — Yevgeny Lebedev
--   https://commons.wikimedia.org/wiki/File:%D0%AF%D0%BA%D0%BE%D0%B2%D0%BB%D0%B5%D0%B2_%D0%AF%D0%BA-30_(RA-0841G).jpg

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
    'Yak-30',
    'Yak-30',
    'Yakovlev Yak-30',
    'Yakovlev Yak-30',
    'Biplace d''entraînement à réaction plus performant que le L-29 Delfín, écarté par une décision politique',
    'Jet trainer that outperformed the L-29 Delfín yet lost to it on a political decision',
    '/assets/airplanes/yakovlev-yak30.jpg',
    E'## Genèse\nEn 1959, l''armée de l''air soviétique lance un concours pour un avion d''entraînement à réaction appelé à équiper l''URSS et les pays du pacte de Varsovie. Jusque-là, les biplaces à réaction soviétiques, comme le **Yak-17UTI**, étaient dérivés de chasseurs. L''enjeu est considérable pour **Yakovlev**, qui fournit l''essentiel des avions d''entraînement soviétiques depuis la Seconde Guerre mondiale : le vainqueur sera construit en grand nombre pendant des années. Son candidat, d''abord désigné Yakovlev 104 puis **Yak-30**, est le seul concurrent soviétique.\n\n## Conception\nLe Yak-30 est un avion entièrement métallique en alliages légers, pensé pour être simple et bon marché : les deux longerons de l''aile sont faits de tôles embouties. Son fuselage elliptique abrite l''élève et l''instructeur en tandem, sous une verrière bombée qui coulisse vers l''arrière et dégage la vue vers le bas ; l''instructeur peut déclencher les deux sièges éjectables. Le réacteur **Toumanski RU-19**, monoarbre à compresseur axial à sept étages, a été conçu pour lui ; alimenté par de petites entrées d''air à l''emplanture des ailes, il peut être descendu pour l''entretien sans démonter le fuselage. Le train tricycle est escamotable, et des emplacements sont prévus pour un armement, jamais installé sur les prototypes.\n\n## Essais\nL''OKB construit une cellule d''essais statiques et quatre prototypes de vol, numérotés 30, 50, 80 et 90. Les essais d''usine durent du 20 mai 1960 à mars 1961 : 82 vols, 43 heures et 36 minutes, sans difficulté d''exploitation. Le concours oppose le Yak-30 au **L-29 Delfín** tchécoslovaque et au **TS-11 Iskra** polonais, vite éliminé. Face au L-29, le Yak est plus léger, plus maniable, plus performant et moins cher à produire ; en août 1961, une décision politique désigne pourtant le Delfín, plus robuste, pour tout le pacte de Varsovie sauf la Pologne. Aussitôt après, le pilote de l''OKB **Smirnov** établit avec le Yak-30 des records du monde pour avions à réaction légers : 767,308 km/h sur 25 km et 16 128 m d''altitude.\n\n## Place dans l''histoire\nBaptisé *Magnum* par l''OTAN, le Yak-30 n''est jamais entré en production, pas plus que sa version monoplace, le **Yak-32**. Son échec a laissé à l''industrie tchécoslovaque le marché des avions d''entraînement à réaction du pacte de Varsovie. L''un des prototypes survivants est exposé au musée central des forces aériennes de Monino, près de Moscou.',
    E'## Genesis\nIn 1959 the Soviet Air Force launched a competition for a jet trainer to equip the Soviet Union and the Warsaw Pact countries. Until then, Soviet two-seat jets such as the **Yak-17UTI** had been derived from fighters. The stakes were high for **Yakovlev**, which had supplied most Soviet trainers since the Second World War: the winner would be built in large numbers for years. Its candidate, first designated Yakovlev 104 and then **Yak-30**, was the only Soviet entrant.\n\n## Design\nThe Yak-30 was an all-metal aircraft in light alloys, designed to be simple and cheap: both wing spars were made of pressed sheet. Its elliptical fuselage seated pupil and instructor in tandem, under a blown canopy that slid rearwards and improved the downward view; the instructor could fire both ejection seats. The **Tumansky RU-19** engine, a single-shaft turbojet with a seven-stage axial compressor, was designed for it; fed by small intakes at the wing roots, it could be lowered for maintenance without dismantling the fuselage. The tricycle landing gear was retractable, and provision was made for armament, never fitted to the prototypes.\n\n## Testing\nThe bureau built a static test airframe and four flying prototypes, numbered 30, 50, 80 and 90. Factory testing ran from 20 May 1960 to March 1961: 82 flights, 43 hours 36 minutes, with no operating difficulties. The competition set the Yak-30 against the Czechoslovak **L-29 Delfín** and the Polish **TS-11 Iskra**, which was quickly eliminated. Against the L-29, the Yak was lighter, more manoeuvrable, better performing and cheaper to produce; in August 1961, however, a political decision chose the more robust Delfín for the whole Warsaw Pact except Poland. Immediately afterwards, bureau pilot **Smirnov** set world records for light jets in the Yak-30: 767.308 km/h over a 25 km course and an altitude of 16,128 m.\n\n## Place in history\nGiven the NATO name *Magnum*, the Yak-30 never entered production, nor did its single-seat version, the **Yak-32**. Its failure left the Warsaw Pact jet trainer market to Czechoslovak industry. One of the surviving prototypes is displayed at the Central Air Force Museum at Monino, near Moscow.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1959-01-01',
    '1960-05-20',
    NULL,
    660,
    965,
    (SELECT id FROM manufacturer WHERE code = 'YAK'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Yak-30'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.14,
  wingspan          = 9.38,
  height            = 3.4,
  wing_area         = 14.3,
  empty_weight      = 1555,
  mtow              = 2550,
  service_ceiling   = 11500,
  climb_rate        = 18,
  g_limit_pos       = 7,
  g_limit_neg       = -5,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Toumanski RU-19-300',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 10.51,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 4,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Yakovlev 104** : désignation d''origine du projet\n- **Yak-30** : quatre prototypes de vol (30, 50, 80 et 90) et une cellule d''essais statiques, essayés de 1960 à 1961\n- **Yak-32 (Yak-104PS)** : version monoplace de sport et d''attaque légère, trois prototypes\n- **Yak-32Sh** : projet d''attaque légère du Yak-32, avec charges extérieures',
  variants_en       = E'- **Yakovlev 104**: original project designation\n- **Yak-30**: four flying prototypes (30, 50, 80 and 90) and a static test airframe, tested from 1960 to 1961\n- **Yak-32 (Yak-104PS)**: single-seat sport and light attack version, three prototypes\n- **Yak-32Sh**: light attack project derived from the Yak-32, with external stores',

  -- Strate 4 : qualitatif
  nickname          = 'Magnum',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Yakovlev_Yak-30',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Yakovlev_Yak-30_(1960)',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Yevgeny Lebedev',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Yak-30';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Yak-30';
