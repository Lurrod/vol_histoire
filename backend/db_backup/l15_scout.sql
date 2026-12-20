-- Boeing L-15 Scout (YL-15)
--
-- Photo : Boeing YL-15 N4770C, Anchorage, AK, 6Aug89 (49252681142).jpg
--   licence CC BY 4.0 — Peter Garwood
--   https://commons.wikimedia.org/wiki/File:Boeing_YL-15_N4770C,_Anchorage,_AK,_6Aug89_(49252681142).jpg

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
    'Boeing L-15 Scout',
    'Boeing L-15 Scout',
    'Boeing L-15 Scout (YL-15)',
    'Boeing L-15 Scout (YL-15)',
    'Un avion d''observation repliable et remorquable derrière une jeep, que l''armée n''a pas commandé',
    'A folding observation aircraft that could be towed behind a jeep, never ordered by the Army',
    '/assets/airplanes/boeing-l15.jpg',
    E'## Genèse\nAlors que la Seconde Guerre mondiale touche à sa fin et que sa production d''avions militaires décline, **Boeing** cherche à élargir sa gamme. Dans l''immédiat après-guerre, l''US Army Air Forces demandent aux constructeurs des propositions pour un nouvel avion d''observation. **Aeronca** et **Piper** présentent des versions à peine modernisées de leurs L-3 et L-4, **North American** adapte son **Navion** : Boeing choisit une conception novatrice, le **L-15 Scout**.\n\n## Conception\nLe Scout a un fuselage qui s''effile brusquement derrière le pilote, comme celui d''un hélicoptère, avec une longue poutre haute qui porte l''empennage ; le premier avion a une seule dérive, les suivants deux petites dérives inversées. Il est doté de volets sur toute l''envergure et de déflecteurs à la place des ailerons. L''observateur, assis sur un siège pivotant dans la gondole vitrée, bénéficie d''une vue dégagée vers le bas. Un **Lycoming O-290** de 125 ch le propulse à 180 km/h au plus, mais il décolle en 80 m. Il se replie en un ensemble compact que l''on remorque derrière une jeep, et une équipe de six hommes le démonte en 39 minutes ; en vol, il peut aussi être remorqué par un autre avion. Il peut recevoir des skis ou des flotteurs.\n\n## Essais\nLe premier des deux prototypes XL-15 vole le 13 juillet 1947 à Wichita, dans le Kansas. Les deux avions sont livrés à Wright Field en 1948, avec dix YL-15 de présérie confiés à l''Army pour une évaluation en service ; neuf partent à Fort Bragg, en Caroline du Nord. L''Army renonce à commander l''avion. Boeing, qui avait beaucoup investi dans la conception et l''outillage, en est très déçu.\n\n## Place dans l''histoire\nLes douze appareils sont rachetés par le **United States Fish and Wildlife Service**, qui les emploie quelques années à surveiller les étendues sauvages de l''Alaska, avant de normaliser son matériel. Plusieurs passent à des particuliers, surtout en Alaska, où ils servent d''avions de brousse. Le YL-15 immatriculé N4770C, racheté en 1954 par Norman Brunquist, a été restauré par son fils Keith ; il vole de nouveau depuis 2017.',
    E'## Genesis\nAs the Second World War drew to a close and its military production declined, **Boeing** sought to broaden its product line. In the immediate post-war period the US Army Air Forces asked manufacturers for proposals for a new observation aircraft. **Aeronca** and **Piper** offered barely modernised versions of their L-3 and L-4, **North American** adapted its **Navion**: Boeing chose a novel design, the **L-15 Scout**.\n\n## Design\nThe Scout had a fuselage that tapered sharply behind the pilot, like that of a helicopter, with a long high boom carrying the tail; the first aircraft had a single fin, the later ones two small downward-mounted fins. It had full-span flaps and spoilers in place of ailerons. The observer, on a swivelling seat in the glazed nacelle, enjoyed a clear view downwards. A 125 hp **Lycoming O-290** gave it a top speed of only 180 km/h, but it took off in 80 m. It folded into a compact package that could be towed behind a jeep, and a team of six could dismantle it in 39 minutes; in flight it could also be towed by another aircraft. It could be fitted with skis or floats.\n\n## Testing\nThe first of two XL-15 prototypes flew on 13 July 1947 at Wichita, Kansas. Both were delivered to Wright Field in 1948, with ten pre-production YL-15s handed to the Army for service evaluation; nine went to Fort Bragg, North Carolina. The Army decided not to order the aircraft. Boeing, which had invested heavily in the design and tooling, was greatly disappointed.\n\n## Place in history\nAll twelve aircraft were bought by the **United States Fish and Wildlife Service**, which used them for a few years to patrol the wilderness of Alaska, before standardising its equipment. Several passed to private owners, mostly in Alaska, where they served as bush aircraft. The YL-15 registered N4770C, bought in 1954 by Norman Brunquist, was restored by his son Keith; it has flown again since 2017.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1947-07-13',
    NULL,
    180,
    463,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing L-15 Scout'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.7,
  wingspan          = 12.19,
  height            = 2.65,
  wing_area         = 25.0,
  empty_weight      = 684,
  mtow              = 930,
  service_ceiling   = 5000,
  climb_rate        = 3.19,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming O-290-7 (125 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 12,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **XL-15** : deux prototypes à dérive unique, premier vol le 13 juillet 1947\n- **YL-15** : dix avions de présérie à double dérive et surface alaire agrandie\n- **N4770C (47-0432)** : le dernier YL-15 en état de vol, restauré par la famille Brunquist',
  variants_en       = E'- **XL-15**: two prototypes with a single fin, first flight on 13 July 1947\n- **YL-15**: ten pre-production aircraft with twin fins and increased wing area\n- **N4770C (47-0432)**: the last YL-15 in flying condition, restored by the Brunquist family',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Boeing_L-15_Scout',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_L-15_Scout',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Peter Garwood',
  image_licence     = 'CC BY 4.0'
WHERE name = 'Boeing L-15 Scout';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Boeing L-15 Scout';
