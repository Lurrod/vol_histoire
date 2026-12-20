-- Edo XOSE-1
--
-- Photo : Edo XOSE-1 taxiing near NAS Patuxent River in June 1948.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Edo_XOSE-1_taxiing_near_NAS_Patuxent_River_in_June_1948.jpg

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
    'Edo OSE',
    'Edo OSE',
    'Edo XOSE-1',
    'Edo XOSE-1',
    'Le premier avion d''un fabricant de flotteurs : un monoplace d''observation qui emportait une cellule de sauvetage',
    'The first aircraft from a maker of floats: a single-seat scout that carried a rescue cell',
    '/assets/airplanes/edo-ose.jpg',
    E'## Genèse\n**Edo Aircraft Corporation** est un constructeur établi, mais de flotteurs d''hydravions, pas d''avions. En 1946, elle conçoit pour la première fois un appareil complet, l''**OSE**, un hydravion monoplace pour l''US Navy. Il est pensé pour plusieurs emplois, dont l''observation et les patrouilles anti-sous-marines.\n\n## Conception\nLe **XOSE-1** est un monoplan à aile basse cantilever, posé sur un flotteur central unique, avec des flotteurs stabilisateurs fixes aux bouts d''aile. Ses ailes se replient pour le rangement à bord d''un navire. Il est propulsé par un moteur en V inversé **Ranger V-770** de 550 ch, refroidi par air. Particularité remarquable : il peut emporter sous l''aile une cellule de sauvetage pour une personne, destinée au sauvetage en mer. L''armement prévu comprend deux mitrailleuses de 12,7 mm dans les ailes et deux charges de 160 kg, bombes ou grenades sous-marines.\n\n## Essais\nDeux prototypes volent en 1946. L''US Navy commande ensuite huit avions de série, mais aucun n''est accepté en service. Deux appareils sont transformés en biplaces d''observation **XOSE-2** et deux en biplaces d''entraînement **XTE-1** ; les versions de série OSE-2 et TE-2 sont annulées.\n\n## Place dans l''histoire\nL''Edo OSE ne dépasse pas le stade de l''essai : aucun appareil n''est accepté en service, et les versions biplaces restent des transformations d''appareils existants. Il garde pour intérêt d''être le premier avion complet conçu par un fabricant de flotteurs, et d''avoir prévu une cellule de sauvetage sous l''aile.',
    E'## Genesis\n**Edo Aircraft Corporation** was an established company, but one that made seaplane floats, not aircraft. In 1946 it designed a complete aircraft for the first time, the **OSE**, a single-seat floatplane for the US Navy. It was conceived for several roles, including observation and anti-submarine patrols.\n\n## Design\nThe **XOSE-1** was a low-wing cantilever monoplane, sitting on a single central float, with fixed stabilising floats at the wingtips. Its wings folded for stowage aboard ship. It was powered by a 550 hp air-cooled inverted-V **Ranger V-770** engine. A remarkable feature: it could carry a rescue cell under the wing for one person, for air-sea rescue. Planned armament comprised two 12.7 mm machine guns in the wings and two 160 kg loads, bombs or depth charges.\n\n## Testing\nTwo prototypes flew in 1946. The US Navy then ordered eight production aircraft, but none was accepted into service. Two aircraft were converted into **XOSE-2** two-seat scouts and two into **XTE-1** two-seat trainers; the production OSE-2 and TE-2 versions were cancelled.\n\n## Place in history\nThe Edo OSE never went beyond the test stage: no aircraft was accepted into service, and the two-seat versions remained conversions of existing aircraft. Its interest lies in being the first complete aircraft designed by a maker of floats, and in providing for a rescue cell under the wing.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1946-01-01',
    NULL,
    319,
    1400,
    (SELECT id FROM manufacturer WHERE code = 'EDO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Edo OSE'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Edo OSE'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.45,
  wingspan          = 11.57,
  height            = 4.55,
  wing_area         = 22.0,
  empty_weight      = 1802,
  mtow              = 2751,
  service_ceiling   = 6800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Ranger V-770-8 (550 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en V',
  engine_type_en    = 'V engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XS2E-1** : première désignation des hydravions monoplaces d''observation OSE et TE\n- **XOSE-1** : prototypes et avions de série monoplaces\n- **XOSE-2 / OSE-2** : version biplace d''observation, deux XOSE-1 transformés, série annulée\n- **XTE-1 / TE-2** : version biplace d''entraînement, deux XOSE-1 transformés, série annulée',
  variants_en       = E'- **XS2E-1**: original designation of the OSE and TE single-seat scout floatplanes\n- **XOSE-1**: single-seat prototypes and production aircraft\n- **XOSE-2 / OSE-2**: two-seat scout version, two XOSE-1 converted, production cancelled\n- **XTE-1 / TE-2**: two-seat trainer version, two XOSE-1 converted, production cancelled',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Edo_OSE',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Edo OSE';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Edo OSE';
