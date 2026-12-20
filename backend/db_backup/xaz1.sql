-- Mississippi State University XAZ-1 Marvelette
--
-- Photo : AZ-1 Marvelette.jpg
--   licence Public domain — S.C. Roberts, D. Stewart, V. Boaz, G. Bryant, L. Mertaugh, G. Wells and M. Gaddis
--   https://commons.wikimedia.org/wiki/File:AZ-1_Marvelette.jpg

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
    'XAZ-1 Marvelette',
    'XAZ-1 Marvelette',
    'Mississippi State University XAZ-1 Marvelette',
    'Mississippi State University XAZ-1 Marvelette',
    'Un petit monomoteur converti pour essayer l''aile à cambrure variable et l''aspiration de couche limite',
    'A small light aircraft rebuilt to test a variable-camber wing and boundary layer suction',
    '/assets/airplanes/xaz1-marvelette.jpg',
    E'## Genèse\nDepuis 1950, le département d''aérophysique de la **Mississippi State University** étudie pour l''Office of Naval Research et l''armée de terre américaine le contrôle de la couche limite, d''abord sur un planeur **Schweizer TG-3**, un **Piper L-21** et un **Cessna O-1**. L''US Army lui commande ensuite un nouvel avion de recherche à décollage court, le **XV-11 Marvel**, doté d''une aile à cambrure variable en fibre de verre. Avant de bâtir cet appareil complet, l''université choisit de construire un banc d''essai plus petit et moins puissant pour en éprouver les principes.\n\n## Conception\nLa base est un **Anderson Greenwood AG-14**, léger monomoteur à hélice propulsive et à double poutre de queue, que l''université connaissait déjà pour y avoir essayé des hélices carénées. Une simple conversion, la MA-18, est d''abord prévue ; on préfère finalement une version plus proche du futur Marvel, la MA-18A, baptisée **Marvelette** et immatriculée 62-12147 sous la désignation **XAZ-1**. Les poutres de queue disparaissent au profit de l''anneau de l''hélice, dont le bord de fuite porte des segments mobiles qui tiennent lieu de gouvernes de direction et de profondeur. L''aile en fibre de verre intègre le mécanisme de changement de cambrure et des perforations d''aspiration pour le contrôle de la couche limite ; le train tricycle n''est pas escamotable.\n\n## Essais\nLe premier vol a lieu le 16 novembre 1962. L''appareil garde le **Continental C-90** de 95 ch de l''AG-14, qui actionne aussi le système d''aspiration ; plus lourd que l''avion d''origine, il manque de puissance. Les essais n''en sont pas moins concluants : vingt-cinq vols, le dernier en mars 1964, valident les dispositifs prévus pour le Marvel. La cellule sert ensuite aux essais au sol du programme, puis elle est démontée.\n\n## Place dans l''histoire\nLe Marvelette n''a pas d''avenir opérationnel : l''exemplaire unique a été construit pour répondre à des questions, puis mis au rebut. Son intérêt tient à ce qu''il a précédé le **XV-11 Marvel**, dont le mécanisme de cambrure a été modifié et les gouvernes de queue rendues plus classiques à la lumière de ces essais.',
    E'## Genesis\nSince 1950 the Department of Aerophysics at **Mississippi State University** had studied boundary layer control for the Office of Naval Research and the US Army, first on a **Schweizer TG-3** glider, a **Piper L-21** and a **Cessna O-1**. The US Army then ordered a new STOL research aircraft, the **XV-11 Marvel**, with a variable-camber glassfibre wing. Before building the full-size machine, the university chose to build a smaller, less powerful test-bed to try out its principles.\n\n## Design\nThe basis was an **Anderson Greenwood AG-14**, a light single-engined pusher with twin tailbooms, already familiar to the university, which had used one to test ducted propellers. A simple conversion, the MA-18, was planned first; a version closer to the future Marvel was preferred, the MA-18A, named **Marvelette** and carrying serial 62-12147 under the designation **XAZ-1**. The tailbooms gave way to the propeller duct, whose trailing edge carried movable segments serving as rudder and elevator. The glassfibre wing incorporated the camber-changing mechanism and perforations for boundary layer suction; the tricycle undercarriage was fixed.\n\n## Testing\nThe first flight took place on 16 November 1962. The aircraft kept the 95 hp **Continental C-90** of the AG-14, which also drove the suction system; heavier than the original aircraft, it was underpowered. The tests were nonetheless successful: twenty-five flights, the last in March 1964, validated the features planned for the Marvel. The airframe was then used for ground tests in the programme before being dismantled.\n\n## Place in history\nThe Marvelette had no operational future: the single aircraft was built to answer questions, then scrapped. Its interest lies in having preceded the **XV-11 Marvel**, whose camber mechanism was modified and whose tail control surfaces were made more conventional in the light of these tests.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1962-11-16',
    NULL,
    201,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'MSU'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'XAZ-1 Marvelette'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'XAZ-1 Marvelette'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.66,
  wingspan          = 7.98,
  height            = 2.41,
  wing_area         = 9.8,
  empty_weight      = 780,
  mtow              = 907,
  service_ceiling   = NULL,
  climb_rate        = 2.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Continental C-90-12 (95 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1962,
  production_end    = 1962,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **MA-18** : simple conversion de l''AG-14, prévue d''abord puis abandonnée\n- **MA-18A / XAZ-1 Marvelette** : version finale, à l''aspect plus proche du futur Marvel ; un exemplaire\n- Banc d''essai du **XV-11 Marvel**, dont il reprend l''aile et l''hélice carénée',
  variants_en       = E'- **MA-18**: simple conversion of the AG-14, planned first then dropped\n- **MA-18A / XAZ-1 Marvelette**: final version, closer to the future Marvel; one built\n- Test-bed for the **XV-11 Marvel**, whose wing and ducted propeller it took up',

  -- Strate 4 : qualitatif
  nickname          = 'Marvelette',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Mississippi_State_University_XAZ-1_Marvelette',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'S.C. Roberts et al.',
  image_licence     = 'Public domain'
WHERE name = 'XAZ-1 Marvelette';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'XAZ-1 Marvelette';
