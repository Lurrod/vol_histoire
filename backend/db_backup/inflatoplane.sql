-- Goodyear Inflatoplane (GA-468)
--
-- Photo : Goodyear GA-447 Inflatoplane.jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:Goodyear_GA-447_Inflatoplane.jpg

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
    'Goodyear Inflatoplane',
    'Goodyear Inflatoplane',
    'Goodyear Inflatoplane (GA-468)',
    'Goodyear Inflatoplane (GA-468)',
    'Un avion en toile gonflable qui s''ouvrait en cinq minutes, conçu pour être largué derrière les lignes',
    'An inflatable fabric aircraft that opened in five minutes, meant to be dropped behind enemy lines',
    '/assets/airplanes/goodyear-inflatoplane.jpg',
    E'## Genèse\nL''idée d''un avion entièrement en tissu gonflable remonte aux expériences de planeur en caoutchouc de Taylor McDaniel en 1931. Goodyear Aircraft, filiale de Goodyear Tire and Rubber, déjà connue pour ses dirigeables, la reprend en 1956 : l''**Inflatoplane** est conçu et construit en douze semaines seulement, pour servir à l''armée d''avion de sauvetage, largué dans un conteneur de 1,25 m³ derrière les lignes ennemies. Le conteneur peut aussi être transporté par camion, remorque de jeep ou avion.\n\n## Conception\nLa surface gonflable est un sandwich de deux matériaux de type caoutchouc, reliés par un réseau de fils de nylon qui forment une poutre en I ; au contact de l''air, le nylon se raidit et donne sa forme à l''ensemble. En vol, l''air comprimé est mis en circulation en permanence par le moteur, ce qui confère une certaine résistance aux perforations : les essais montrent que six balles de calibre .30 ne font pas perdre la pression. Le monoplace **GA-468** se gonfle en cinq minutes à environ 172 kPa, puis le pilote lance à la main son moteur **Nelson** à deux temps de 40 ch ; il vole jusqu''à 116 km/h, sur 630 km. Le **GA-466** est un biplace plus long d''envergure de 1,8 m, avec un moteur McCulloch de 60 ch.\n\n## Essais\nLe programme d''essais, mené près de Wingfoot Lake à Akron, dans l''Ohio, montre que le gonflage peut se faire à seulement 8 psi, moins qu''un pneu de voiture. Il est marqué par un accident mortel : le lieutenant Malcolm « Pug » Wallace, aviateur de l''Army, est tué quand un câble de commande se coince dans une poulie, bloque le manche et resserre un virage en descente jusqu''à ce qu''une aile se replie sur l''hélice. Les sources divergent sur la durée des constructions, de 1955 ou 1956 à 1959 ou 1962.\n\n## Place dans l''histoire\nDouze Inflatoplane sont construits, mais l''armée n''en commande jamais ; le développement se poursuit pourtant jusqu''au début des années 1970, et le projet est annulé en 1972 ou 1973 selon les sources. Un usage militaire, comme secours d''un pilote perdu en territoire ennemi, est contrarié par la fragilité de l''appareil. Goodyear offre deux appareils à des musées en fin de programme, au Franklin Institute de Philadelphie et à la Smithsonian Institution ; d''autres sont exposés ou conservés dans plusieurs musées américains.',
    E'## Genesis\nThe idea of an all-fabric inflatable aircraft went back to Taylor McDaniel''s inflatable rubber glider experiments in 1931. Goodyear Aircraft, a subsidiary of Goodyear Tire and Rubber, already known for its blimps, took it up in 1956: the **Inflatoplane** was designed and built in only twelve weeks, to serve the military as a rescue aircraft dropped in a 1.25 cubic metre container behind enemy lines. The container could also be moved by truck, jeep trailer or aircraft.\n\n## Design\nThe inflatable surface was a sandwich of two rubber-type materials, connected by a mesh of nylon threads forming an I-beam; on contact with air the nylon stiffened and gave the whole its shape. In flight, compressed air was kept circulating by the engine, which gave a degree of puncture resilience: tests showed that six .30 calibre bullets did not make it lose pressure. The single-seat **GA-468** inflated in five minutes to about 172 kPa, then the pilot hand-started its 40 hp two-stroke **Nelson** engine; it flew at up to 116 km/h, for 630 km. The **GA-466** was a two-seater with a span 1.8 m longer, and a 60 hp McCulloch engine.\n\n## Testing\nThe test programme, run near Wingfoot Lake at Akron, Ohio, showed that inflation could be done at only 8 psi, less than a car tyre. It was marked by a fatal accident: Army aviator Lt. Malcolm "Pug" Wallace was killed when a control cable wedged in a pulley, locked the stick and tightened a descending turn until a wing folded over the propeller. The sources differ on the building period, from 1955 or 1956 to 1959 or 1962.\n\n## Place in history\nTwelve Inflatoplanes were built, but the military never ordered any; development nevertheless continued into the early 1970s, and the project was cancelled in 1972 or 1973 depending on the source. A military use, as rescue for a pilot lost in enemy territory, was hampered by the fragility of the aircraft. Goodyear donated two aircraft to museums at the end of the programme, to the Franklin Institute in Philadelphia and the Smithsonian Institution; others are displayed or stored in several American museums.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1956-01-01',
    NULL,
    116,
    630,
    (SELECT id FROM manufacturer WHERE code = 'GOOD'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Goodyear Inflatoplane'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.0,
  wingspan          = 6.7,
  height            = NULL,
  wing_area         = 10,
  empty_weight      = 102,
  mtow              = 268,
  service_ceiling   = 3000,
  climb_rate        = 2.8,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Nelson H-63A (42 ch)',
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
  operators_count   = 1,
  variants          = E'- **GA-33** : premier monoplace à cockpit ouvert, un exemplaire\n- **GA-447** : cockpit fermé et nouvelle aile, essais de trains d''atterrissage, un exemplaire\n- **GA-466 (XAO-2-GI)** : biplace de 60 ch, un exemplaire\n- **GA-468 (XAO-3-GI)** : monoplace de 40 puis 42 ch, cinq exemplaires',
  variants_en       = E'- **GA-33**: first single-seater with open cockpit, one built\n- **GA-447**: enclosed cockpit and new wing, used for landing gear experiments, one built\n- **GA-466 (XAO-2-GI)**: 60 hp two-seater, one built\n- **GA-468 (XAO-3-GI)**: single-seater with 40 then 42 hp, five built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Goodyear_Inflatoplane',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Goodyear_Inflatoplane',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Goodyear Inflatoplane';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Goodyear Inflatoplane';
