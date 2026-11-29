-- Aeronautics Defense Systems Orbiter
--
-- Photo : Bespilotna letelica Orbiter VS.JPG
--   licence Public domain — Alexmilt at Serbian Wikipedia
--   https://commons.wikimedia.org/wiki/File:Bespilotna_letelica_Orbiter_VS.JPG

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
    'Aeronautics Orbiter',
    'Aeronautics Orbiter',
    'Aeronautics Defense Systems Orbiter',
    'Aeronautics Defense Systems Orbiter',
    'Mini-drone israélien de sac à dos, décliné en munition rôdeuse avec l''Orbiter 1K Kingfisher',
    'Israeli backpack mini-drone, turned into a loitering munition with the Orbiter 1K Kingfisher',
    '/assets/airplanes/aeronautics-orbiter.jpg',
    E'## Genèse\nL''Orbiter est un mini-drone israélien conçu par **Aeronautics Defense Systems** pour la reconnaissance « au-delà de la colline », les conflits de basse intensité, le combat urbain et toutes les missions de renseignement à courte portée. Les compagnies et bataillons qui l''emploient le transportent dans un sac à dos, et il ne demande presque aucun soutien logistique. Utilisé au Moyen-Orient depuis ses débuts, il est livré à l''armée irlandaise dès 2007, avec deux premiers Orbiter 1.\n\n## Conception\nLe drone porte dans son nez caméras, capteurs et nacelles, ce qui lui ouvre un large éventail de missions. Il respecte les normes de l''OTAN STANAG 4609, pour l''imagerie vidéo numérique, et STANAG 4586, pour l''interopérabilité des drones. Il se pose sous parachute, un coussin gonflable amortissant le contact. La famille s''étoffe : l''**Orbiter 3** reçoit un moteur électrique qui réduit sa signature sonore, peut emporter des nacelles de guerre électronique ou de désignation laser et agit dans un rayon de 150 km ; l''**Orbiter 4**, plus lourd et à moteur thermique, approche les 24 heures d''autonomie.\n\n## Carrière opérationnelle\nLe 17 décembre 2010, un Orbiter des autorités fédérales mexicaines tombe en panne pendant une surveillance, franchit la frontière et s''écrase à El Paso, au Texas, freiné par son parachute. En mai 2015, Aeronautics présente l''**Orbiter 1K Kingfisher**, dont le fuselage reçoit 2 kg d''explosif : il cherche seul sa cible, plonge sur elle ou rentre se poser s''il n''en trouve pas, et il est déclaré opérationnel en août 2016. En 2017, la société est poursuivie pour fraude et violation des lois israéliennes sur l''exportation : certains de ses employés auraient « démontré » ce drone-suicide par une frappe réelle sur des Arméniens. Les forces armées azerbaïdjanaises emploient ensuite l''Orbiter 1K pendant la **guerre du Haut-Karabagh** de 2020.\n\n## Place dans l''histoire\nL''Orbiter s''est vendu bien au-delà d''Israël : Pologne, Finlande, Serbie, Croatie, Grèce, Singapour, Vietnam ou États-Unis, et l''Azerbaïdjan dispose de sa propre usine. Il reste exposé : pendant la guerre de 2026 contre l''Iran, les médias iraniens affirment avoir intercepté un Orbiter dans la province d''Hormozgan, ce qu''Israël dit ignorer, et le 15 novembre 2026 la défense aérienne iranienne revendique la destruction d''un Orbiter 4 au-dessus de Nahavand.',
    E'## Genesis\nThe Orbiter is an Israeli mini-drone designed by **Aeronautics Defense Systems** for ''over the hill'' reconnaissance, low-intensity conflicts, urban warfare and any close-range intelligence mission. The companies and battalions that use it carry it in a backpack, and it needs almost no logistic support. Used in the Middle East since it was first developed, it was delivered to the Irish Army as early as 2007, with two initial Orbiter 1s.\n\n## Design\nThe drone carries its cameras, sensors and pods in the nose, giving it a wide range of missions. It complies with NATO standards STANAG 4609, for digital motion imagery, and STANAG 4586, for drone interoperability. It lands under a parachute, with an airbag cushioning the touchdown. The family grew: the **Orbiter 3** received an electric motor that reduces its acoustic signature, can carry electronic warfare or laser designation pods and works within a 150 km radius; the heavier, combustion-engined **Orbiter 4** approaches 24 hours'' endurance.\n\n## Operational career\nOn 17 December 2010 an Orbiter of the Mexican federal authorities malfunctioned during a surveillance mission, crossed the border and came down in El Paso, Texas, slowed by its parachute. In May 2015 Aeronautics unveiled the **Orbiter 1K Kingfisher**, whose fuselage takes a 2 kg explosive charge: it searches for its target on its own, dives onto it or returns to land if it finds none, and it was declared operational in August 2016. In 2017 the company faced fraud and export-control charges in Israel: some of its staff allegedly ''demonstrated'' the suicide drone with a real strike on Armenians. Azerbaijan''s armed forces went on to use the Orbiter 1K in the **Nagorno-Karabakh war** of 2020.\n\n## Place in history\nThe Orbiter has sold far beyond Israel: Poland, Finland, Serbia, Croatia, Greece, Singapore, Vietnam and the United States among others, and Azerbaijan has its own factory. It remains exposed: during the 2026 war with Iran, Iranian media claimed an Orbiter had been intercepted over Hormozgan province, which Israel said it was unaware of, and on 15 November 2026 Iran''s air defence force claimed to have shot down an Orbiter 4 over Nahavand.',
    (SELECT id FROM countries WHERE code = 'ISR'),
    NULL,
    NULL,
    '2007-01-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AERN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Aeronautics Orbiter'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Aeronautics Orbiter'), (SELECT id FROM wars WHERE name = 'Guerre du Haut-Karabagh (2020)'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = 1,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Orbiter 1** : premier modèle, livré à l''armée irlandaise dès 2007\n- **Orbiter 2 / 2B** : version standard, la plus exportée (Pologne, Finlande, Irlande, Indonésie, Mexique)\n- **Orbiter 1K Kingfisher** : munition rôdeuse présentée en mai 2015, 2 kg d''explosif, opérationnelle en août 2016\n- **Orbiter 3 / 3B** : moteur électrique silencieux, nacelles de guerre électronique ou de désignation laser, 150 km de rayon d''action\n- **Orbiter 4** : plus grand et plus lourd, moteur thermique, près de 24 heures d''autonomie',
  variants_en       = E'- **Orbiter 1**: first model, delivered to the Irish Army from 2007\n- **Orbiter 2 / 2B**: standard version, the most exported (Poland, Finland, Ireland, Indonesia, Mexico)\n- **Orbiter 1K Kingfisher**: loitering munition unveiled in May 2015, 2 kg warhead, operational in August 2016\n- **Orbiter 3 / 3B**: quiet electric motor, electronic warfare or laser designation pods, 150 km radius\n- **Orbiter 4**: larger and heavier, combustion engine, nearly 24 hours'' endurance',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Aeronautics_Defense_Orbiter',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Aeronautics_Defense_Orbiter',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alexmilt (Wikipédia en serbe)',
  image_licence     = 'Public domain'
WHERE name = 'Aeronautics Orbiter';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Aeronautics Orbiter';
