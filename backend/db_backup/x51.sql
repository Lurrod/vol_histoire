-- Boeing X-51A Waverider
--
-- Photo : X-51A before its 5.1 Mach flight.jpg
--   licence Public domain — U.S. Air Force photo/Bobbi Zapka
--   https://commons.wikimedia.org/wiki/File:X-51A_before_its_5.1_Mach_flight.jpg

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
    'Boeing X-51 Waverider',
    'Boeing X-51 Waverider',
    'Boeing X-51A Waverider',
    'Boeing X-51A Waverider',
    'Un statoréacteur largué d''un B-52 qui a tenu plus de trois minutes à Mach 5',
    'A scramjet dropped from a B-52 that held Mach 5 for over three minutes',
    '/assets/airplanes/boeing-x51-waverider.jpg',
    E'## Genèse\nDans les années 1990, l''**Air Force Research Laboratory** (AFRL) lance le programme HyTECH pour maîtriser la propulsion hypersonique. **Pratt & Whitney** obtient un contrat pour un statoréacteur à combustion supersonique (*scramjet*) brûlant un hydrocarbure, d''où naît le SJX61, d''abord prévu pour le **X-43C** de la NASA, finalement annulé. Le moteur est repris fin 2003 par le démonstrateur de l''AFRL, et le véhicule d''essai reçoit la désignation **X-51** le 27 septembre 2005. Le programme associe l''US Air Force, la DARPA, la NASA, **Boeing** et Pratt & Whitney Rocketdyne.\n\n## Conception\nLe X-51A est un engin sans pilote de 7,62 m de long pour 1 814 kg à vide, dont le nom de *waverider* rappelle qu''il exploite la portance de compression créée par ses propres ondes de choc. Un **B-52H** le largue à environ 15 000 m ; un propulseur tiré du missile **MGM-140 ATACMS** l''accélère jusqu''à Mach 4,5 environ, puis est éjecté, et le statoréacteur **SJY61** prend le relais. Il brûle du JP-7, un carburant d''aviation militaire dont l''engin emporte environ 120 kg, et non de l''hydrogène comme les statoréacteurs précédents.\n\n## Essais\nLe premier vol captif sous un B-52 a lieu le 9 décembre 2009. Le 26 mai 2010, le X-51 atteint Mach 5 à 21 000 m et vole plus de 200 secondes, sans tenir les 300 prévues. Le 13 juin 2011, un décrochage de l''entrée d''air interrompt le vol et le moteur ne passe pas correctement de l''éthylène au JP-7. Le 14 août 2012, une dérive qui s''est déverrouillée en vol fait perdre le contrôle de l''engin, qui s''écrase dans le Pacifique avant l''allumage du moteur. Le 1er mai 2013, le quatrième exemplaire réussit : Mach 5,1, 210 secondes de vol propulsé et plus de six minutes en tout.\n\n## Place dans l''histoire\nCe dernier vol est le plus long vol hypersonique à propulsion aérobie réalisé jusque-là, et il clôt le programme avec quatre engins construits. La DARPA y voyait un tremplin vers le démonstrateur Blackswift, annulé en octobre 2008. En mai 2013, l''Air Force envisageait d''appliquer cette technologie à un missile de frappe à haute vitesse dont le premier vol était attendu en 2020.',
    E'## Genesis\nIn the 1990s the **Air Force Research Laboratory** (AFRL) launched the HyTECH programme to master hypersonic propulsion. **Pratt & Whitney** won a contract for a hydrocarbon-fuelled supersonic-combustion ramjet (*scramjet*), which led to the SJX61, first intended for NASA''s **X-43C**, eventually cancelled. The engine was taken up in late 2003 by the AFRL''s scramjet demonstrator, and the flight-test vehicle was designated **X-51** on 27 September 2005. The programme brought together the US Air Force, DARPA, NASA, **Boeing** and Pratt & Whitney Rocketdyne.\n\n## Design\nThe X-51A is an uncrewed vehicle 7.62 m long with an empty weight of 1,814 kg; its name, *waverider*, recalls that it uses the compression lift created by its own shock waves. A **B-52H** releases it at about 15,000 m; a booster taken from the **MGM-140 ATACMS** missile accelerates it to around Mach 4.5, is then jettisoned, and the **SJY61** scramjet takes over. It burns JP-7, a military aviation fuel of which the vehicle carries about 120 kg, rather than hydrogen as earlier scramjets did.\n\n## Testing\nThe first captive flight under a B-52 took place on 9 December 2009. On 26 May 2010 the X-51 reached Mach 5 at 21,000 m and flew for over 200 seconds, short of the 300 planned. On 13 June 2011 an inlet unstart cut the flight short and the engine did not transition properly from ethylene to JP-7. On 14 August 2012 an upper fin that unlocked in flight made the vehicle uncontrollable, and it crashed into the Pacific before the engine lit. On 1 May 2013 the fourth vehicle succeeded: Mach 5.1, 210 seconds of powered flight and over six minutes in all.\n\n## Place in history\nThat last flight was the longest air-breathing hypersonic flight to date, and it closed the programme with four vehicles built. DARPA had seen the X-51 as a stepping stone to the Blackswift demonstrator, cancelled in October 2008. In May 2013 the Air Force planned to apply the technology to a high-speed strike missile whose first flight was expected in 2020.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2005-09-27',
    '2010-05-26',
    NULL,
    5400,
    740,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing X-51 Waverider'), (SELECT id FROM tech WHERE name = 'Statoréacteur')),
((SELECT id FROM airplanes WHERE name = 'Boeing X-51 Waverider'), (SELECT id FROM tech WHERE name = 'Moteur-fusée'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing X-51 Waverider'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.62,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 1814,
  mtow              = NULL,
  service_ceiling   = 21300,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Rocketdyne SJY61 + propulseur MGM-140 ATACMS',
  engine_count      = 2,
  engine_type       = 'Statoréacteur à combustion supersonique',
  engine_type_en    = 'Scramjet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 4,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **X-51A** : démonstrateur hypersonique, quatre exemplaires construits\n- **Propulseur MGM-140 ATACMS** : accélère l''engin jusqu''à Mach 4,5 environ avant d''être éjecté\n- **Statoréacteur SJY61** : combustion supersonique au JP-7, environ 120 kg de carburant embarqué\n- **Vol du 1er mai 2013** : Mach 5,1, 210 secondes de vol propulsé, plus de six minutes au total',
  variants_en       = E'- **X-51A**: hypersonic demonstrator, four vehicles built\n- **MGM-140 ATACMS booster**: accelerates the vehicle to around Mach 4.5 before being jettisoned\n- **SJY61 scramjet**: supersonic combustion on JP-7, about 120 kg of fuel on board\n- **Flight of 1 May 2013**: Mach 5.1, 210 seconds of powered flight, over six minutes in all',

  -- Strate 4 : qualitatif
  nickname          = 'Waverider',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Boeing_X-51',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_X-51_Waverider',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Bobbi Zapka, U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Boeing X-51 Waverider';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Boeing X-51 Waverider';
