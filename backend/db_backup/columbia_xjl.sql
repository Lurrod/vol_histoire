-- Columbia XJL-1
--
-- Photo : Columbia XJL-1 (s-n 31400) 1989-05-29 Andre Gerwing Collection ID 005892.jpg
--   licence CC BY-SA 4.0 — André Gerwing
--   https://commons.wikimedia.org/wiki/File:Columbia_XJL-1_(s-n_31400)_1989-05-29_Andre_Gerwing_Collection_ID_005892.jpg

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
    'Columbia XJL',
    'Columbia XJL',
    'Columbia XJL-1',
    'Columbia XJL-1',
    'Le « Duck monoplan » de Grumman, un amphibie de six passagers frappé de défauts structurels',
    'Grumman''s "single-winged Duck", a six-passenger amphibian beset by structural failures',
    '/assets/airplanes/columbia-xjl.jpg',
    E'## Genèse\nLe **Grumman J2F Duck**, biplan amphibie, sert avec succès dans l''US Navy à partir de fin 1934, et **Columbia Aircraft Corporation** en construit les 330 derniers exemplaires en 1941 et 1942, sous la désignation J2F-6. À la fin de la Seconde Guerre mondiale, **Grumman** en reprend entièrement le dessin sous la forme d''un monoplan amphibie, puis confie son développement et sa construction à Columbia pour se concentrer sur la production de chasseurs pour la Navy.\n\n## Conception\nLe **XJL** ressemble beaucoup au Duck, au point d''être surnommé le « Duck monoplan », mais il s''agit d''un projet entièrement nouveau. C''est un grand amphibie monomoteur, propulsé par un **Wright R-1820-56** de 1 350 ch, avec un équipage de deux hommes et six passagers. L''US Navy en commande trois exemplaires, désignés XJL-1.\n\n## Essais\nLe premier avion sert aux essais de résistance au sol. Les deux autres, numérotés BuAer 31399 et 31400, sont livrés en 1946 au centre d''essais de Patuxent River, dans le Maryland. Ils y révèlent des défaillances structurelles répétées sur diverses pièces, et les essais sont abandonnés le 21 septembre 1948. Les deux avions sont rayés des inventaires en février 1949, puis vendus comme surplus en 1959.\n\n## Place dans l''histoire\nAucune commande de série n''est passée : le XJL ne remplace jamais le Duck. Deux exemplaires survivent. Le 31400, immatriculé N54205, est exposé au Pima Air & Space Museum de Tucson, en Arizona ; le 31399, immatriculé N54207, est en cours de restauration au Yanks Air Museum de Chino, en Californie.',
    E'## Genesis\nThe **Grumman J2F Duck**, a biplane amphibian, served successfully with the US Navy from late 1934, and **Columbia Aircraft Corporation** built the last 330 in 1941 and 1942, as the J2F-6. At the end of the Second World War **Grumman** completely redesigned it as a monoplane amphibian, then handed development and construction to Columbia so as to concentrate on fighter production for the Navy.\n\n## Design\nThe **XJL** closely resembled the Duck, to the point of being nicknamed the "single-winged Duck", but it was an entirely new design. It was a large single-engined amphibian, powered by a 1,350 hp **Wright R-1820-56**, with a crew of two and six passengers. The US Navy ordered three, designated XJL-1.\n\n## Testing\nThe first aircraft was used for ground strength testing. The other two, numbered BuAer 31399 and 31400, were delivered in 1946 to the test establishment at Patuxent River, Maryland. There they showed repeated structural failures of various components, and testing was abandoned on 21 September 1948. The two aircraft were deleted from the inventory in February 1949, then sold as surplus in 1959.\n\n## Place in history\nNo production order was placed: the XJL never replaced the Duck. Two examples survive. The 31400, registered N54205, is on display at the Pima Air & Space Museum in Tucson, Arizona; the 31399, registered N54207, is being restored at the Yanks Air Museum in Chino, California.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    NULL,
    320,
    3330,
    (SELECT id FROM manufacturer WHERE code = 'COLA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Columbia XJL'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Columbia XJL'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 14.0,
  wingspan          = 15.24,
  height            = 4.88,
  wing_area         = 38.4,
  empty_weight      = 3289,
  mtow              = 5897,
  service_ceiling   = NULL,
  climb_rate        = 5.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Wright R-1820-56 (1 350 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XJL-1** : trois prototypes commandés, dont une cellule d''essais au sol et deux avions livrés en 1946\n- **J2F Duck** : biplan amphibie dont le XJL reprend le rôle',
  variants_en       = E'- **XJL-1**: three prototypes ordered, including one ground test airframe and two aircraft delivered in 1946\n- **J2F Duck**: the biplane amphibian whose role the XJL was to take over',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Columbia_XJL',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Columbia_XJL',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'André Gerwing',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Columbia XJL';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Columbia XJL';
