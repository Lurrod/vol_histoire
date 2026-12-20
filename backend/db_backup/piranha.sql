-- American Electric Piranha (Blair-American USA)
--
-- Photo : American Electric Piranha.jpg
--   licence Public domain — Unknown authorUnknown author
--   https://commons.wikimedia.org/wiki/File:American_Electric_Piranha.jpg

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
    'American Electric Piranha',
    'American Electric Piranha',
    'American Electric Piranha (Blair-American USA)',
    'American Electric Piranha (Blair-American USA)',
    'Un monoplace de contre-insurrection tiré d''un avion de course, mort avec son concepteur',
    'A counter-insurgency single-seater drawn from a racing aeroplane, which died with its designer',
    '/assets/airplanes/american-electric-piranha.jpg',
    E'## Genèse\nLe Piranha, aussi appelé Blair-American USA ou American USA, est dessiné au début des années 1960 par Milton Blair et Richard Ennis. Son financement vient de l''**American Electric Corporation**. Il est conçu pour l''**US Air Force**, dans le cadre du **Project Little Brother**, une recherche d''avion léger de contre-insurrection.\n\n## Conception\nL''appareil descend du **LeVier Cosmic Wind**, un petit monoplan de course. C''est un monoplace trapu de 6,5 m² de surface alaire et de 1 451 kg à pleine charge. Son armement prévu tient en deux nacelles de quatre roquettes **Zuni** de 127 mm fixées en bout d''aile et une bombe de 230 kg (500 livres) sous le fuselage.\n\n## Essais\nLe premier vol, en 1966, a lieu à l''aéroport de Mojave, en Californie. Le prototype est ensuite livré à l''US Air Force pour évaluation et essayé sur la base d''Eglin, en Floride.\n\n## Place dans l''histoire\nLe développement s''arrête à la mort de Milton Blair dans un accident d''avion sans rapport avec le projet. Le prototype, immatriculé N1518, vole encore chez un propriétaire privé, au Kansas.',
    E'## Genesis\nThe Piranha, also called the Blair-American USA or American USA, was drawn up in the early 1960s by Milton Blair and Richard Ennis. It was financed by the **American Electric Corporation**. It was designed for the **US Air Force** under **Project Little Brother**, a search for a light counter-insurgency aircraft.\n\n## Design\nThe aircraft descends from the **LeVier Cosmic Wind**, a small racing monoplane. It is a stocky single-seater with a wing area of 6.5 m² and a gross weight of 1,451 kg. Its planned armament was two pods of four 127 mm **Zuni** rockets mounted on the wingtips and a 230 kg (500 lb) bomb under the fuselage.\n\n## Testing\nThe first flight, in 1966, took place at Mojave Airport in California. The prototype was then delivered to the US Air Force for evaluation and tested at Eglin Air Force Base in Florida.\n\n## Place in history\nDevelopment stopped when Milton Blair died in an unrelated aircraft accident. The prototype, registered N1518, is still flown by a private owner in Kansas.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1966-01-01',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'AMEL'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Annulé',
    'Cancelled'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'American Electric Piranha'), (SELECT id FROM armement WHERE name = 'Zuni 127 mm'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'American Electric Piranha'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = 6.5,
  empty_weight      = NULL,
  mtow              = 1451,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Piranha** : prototype unique N1518, monoplace de contre-insurrection\n- Armement prévu : deux nacelles de quatre roquettes Zuni de 127 mm en bout d''aile, une bombe de 230 kg sous le fuselage\n- Dérivé du **LeVier Cosmic Wind**',
  variants_en       = E'- **Piranha**: sole prototype N1518, single-seat counter-insurgency aircraft\n- Planned armament: two pods of four 127 mm Zuni rockets on the wingtips, one 230 kg bomb under the fuselage\n- Derived from the **LeVier Cosmic Wind**',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/American_Electric_Piranha',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'American Electric Piranha';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'American Electric Piranha';
