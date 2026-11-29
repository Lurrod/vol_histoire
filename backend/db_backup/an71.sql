-- Antonov An-71 (Madcap)
--
-- Photo : Ан-71.JPG
--   licence CC BY 3.0 — Михаил Фетисов
--   https://commons.wikimedia.org/wiki/File:%D0%90%D0%BD-71.JPG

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
    'Antonov An-71',
    'Antonov An-71',
    'Antonov An-71 (Madcap)',
    'Antonov An-71 (Madcap)',
    'Radar volant soviétique au disque perché sur la dérive, resté à l''état de prototype',
    'Soviet flying radar with its disc perched on the tail fin, never more than a prototype',
    '/assets/airplanes/an71.jpg',
    E'## Genèse\nDans l''armée de l''air soviétique, les avions de guet aérien **Tu-126** puis **A-50** appartiennent à la défense aérienne du territoire, une armée distincte, et ne dirigent pas les avions tactiques. L''aviation de front, qui regroupe chasseurs, chasseurs-bombardiers et avions d''attaque, réclame donc son propre radar volant, capable de l''appuyer au-dessus de la terre. **Antonov** le conçoit à partir de son transport **An-72**. Le premier prototype vole le 12 juillet 1985 ; la même année, une photographie officielle de la visite de **Mikhaïl Gorbatchev** aux usines Antonov de Kiev révèle son existence.\n\n## Conception\nToute la partie arrière du fuselage est redessinée pour porter, au sommet d''une dérive à grande corde inclinée vers l''avant, le radôme rotatif du radar **Kvant** de Vega-M. La soute, où l''An-72 embarquait son fret, accueille l''électronique et six postes d''opérateurs. L''avion garde l''originalité de son ancêtre : deux réacteurs double flux **Progress D-436K** montés au-dessus des ailes hautes, dont le flux souffle l''extrados pour accroître la portance. Le radar doit repérer cibles aériennes et navales et transmettre ses données à d''autres avions ou à des stations au sol ; c''est ce disque juché sur la dérive qui lui vaut, dans l''OTAN, le nom de code **Madcap**, « chapeau fou ».\n\n## Essais\nTrois exemplaires sont construits : deux prototypes volants, immatriculés CCCP-780151 et CCCP-780361, et une cellule d''essais statiques. Les défauts du radar Kvant ne sont jamais corrigés, et le programme s''éteint avec l''Union soviétique ; les deux avions semblent stockés depuis la fin de 1990. La marine soviétique étudie un temps un dérivé embarqué, l''**An-75**, aux moteurs placés sous l''aile, mais l''abandonne : il aurait fallu le redessiner presque entièrement, et le **Yak-44E**, conçu de zéro, lui est préféré. Au début des années 2000, l''Ukraine tente encore de vendre un An-71 à l''Inde pour 200 millions de dollars, en vain ; il aurait suivi 400 cibles jusqu''à 370 km.\n\n## Place dans l''histoire\nL''An-71 est souvent présenté à tort comme un avion de guet embarqué : il a été conçu pour opérer au-dessus de la terre, au service de l''aviation tactique. Il reflète une doctrine soviétique où chaque armée dispose de ses propres avions de guet, à rebours de la pratique de la plupart des aviations occidentales. Depuis 2010, le prototype CCCP-780361 est exposé au musée d''État de l''aviation d''Ukraine, à Kiev.',
    E'## Genesis\nIn the Soviet armed forces the **Tu-126** and later **A-50** early-warning aircraft belonged to the territorial air defence force, a separate service, and did not direct tactical aircraft. Frontal Aviation, which grouped fighters, fighter-bombers and attack aircraft, therefore wanted its own flying radar to support it over land. **Antonov** designed one from its **An-72** transport. The first prototype flew on 12 July 1985; the same year an official photograph of **Mikhail Gorbachev**''s visit to the Antonov works in Kiev revealed its existence.\n\n## Design\nThe whole rear fuselage was redesigned to carry the rotodome of Vega-M''s **Kvant** radar on top of a broad-chord, forward-swept fin. The hold, where the An-72 carried its cargo, housed the electronics and six operator stations. The aircraft kept its ancestor''s distinctive feature: two **Progress D-436K** turbofans mounted above the high wing, their exhaust blowing over the upper surface to increase lift. The radar was to detect air and sea targets and pass its data to other aircraft or ground stations; the disc perched on the fin earned it the NATO reporting name **Madcap**.\n\n## Testing\nThree airframes were built: two flying prototypes, registered CCCP-780151 and CCCP-780361, and a static test airframe. The problems of the Kvant radar were never solved, and the programme died with the Soviet Union; both aircraft appear to have been in storage since late 1990. The Soviet Navy briefly studied a carrier-based derivative, the **An-75**, with engines under the wing, but dropped it because it would have needed an almost complete redesign, preferring the clean-sheet **Yak-44E**. In the early 2000s Ukraine still tried to sell an An-71 to India for $200 million, without success; it would have tracked 400 targets at up to 370 km.\n\n## Place in history\nThe An-71 is often wrongly described as a carrier-based early-warning aircraft: it was designed to operate over land in support of tactical aviation. It reflects a Soviet doctrine in which each service had its own early-warning aircraft, unlike the practice of most Western air forces. Since 2010 the prototype CCCP-780361 has been on display at the Ukraine State Aviation Museum in Kiev.',
    (SELECT id FROM countries WHERE code = 'UKR'),
    NULL,
    '1985-07-12',
    NULL,
    650,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ANT'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Antonov An-71'), (SELECT id FROM tech WHERE name = 'Radôme rotatif')),
((SELECT id FROM airplanes WHERE name = 'Antonov An-71'), (SELECT id FROM tech WHERE name = 'Volets soufflés par les réacteurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Antonov An-71'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Antonov An-71'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 23.5,
  wingspan          = 31.89,
  height            = 9.2,
  wing_area         = NULL,
  empty_weight      = 19760,
  mtow              = 32100,
  service_ceiling   = 10800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 6,

  -- Strate 2 : motorisation
  engine_name       = 'Progress D-436K',
  engine_count      = 2,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **An-71 n° 1 (CCCP-780151)** : premier prototype, premier vol le 12 juillet 1985\n- **An-71 n° 2 (CCCP-780361)** : second prototype volant, exposé à Kiev depuis 2010\n- **Cellule d''essais statiques** : troisième exemplaire, jamais destiné au vol\n- **An-75** : dérivé embarqué étudié pour la marine soviétique, moteurs sous l''aile, abandonné au profit du Yak-44E\n- **Offre à l''Inde** : proposition d''exportation du début des années 2000, à 200 millions de dollars, sans suite',
  variants_en       = E'- **An-71 No. 1 (CCCP-780151)**: first prototype, first flight on 12 July 1985\n- **An-71 No. 2 (CCCP-780361)**: second flying prototype, on display in Kiev since 2010\n- **Static test airframe**: third airframe, never meant to fly\n- **An-75**: carrier-based derivative studied for the Soviet Navy, engines under the wing, dropped in favour of the Yak-44E\n- **Offer to India**: early-2000s export proposal at $200 million, not pursued',

  -- Strate 4 : qualitatif
  nickname          = 'Madcap',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Antonov_An-71',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Antonov_An-71',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Михаил Фетисов',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Antonov An-71';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Antonov An-71';
