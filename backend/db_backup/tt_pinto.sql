-- Temco TT-1 Pinto
--
-- Photo : Temco TT-1 Pinto in flight (colour) c1957.jpeg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Temco_TT-1_Pinto_in_flight_(colour)_c1957.jpeg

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
    'Temco TT Pinto',
    'Temco TT Pinto',
    'Temco TT-1 Pinto',
    'Temco TT-1 Pinto',
    'L''essai de l''US Navy d''un réacteur dès l''entraînement primaire, vite arrêté pour manque d''autonomie',
    'The US Navy''s test of a jet from primary training, soon stopped for lack of endurance',
    '/assets/airplanes/temco-tt-pinto.jpg',
    E'## Genèse\nLe **Temco Model 51**, officiellement baptisé **Pinto**, est d''abord proposé à l''US Air Force pour un concours d''entraîneur primaire à réaction, remporté par le **Cessna T-37 Tweet**. Le projet tente de proposer l''instruction de base sur un avion à réaction. Il est ensuite construit pour l''US Navy, qui s''en sert pour une première expérience : employer un avion à réaction comme appareil d''initiation de ses élèves.\n\n## Conception\nLe Pinto est un biplace en tandem à aile médiane et train tricycle, avec une cabine fermée. Un seul turboréacteur Continental **J69-T-9**, version sous licence du Turbomeca Marboré, développe 4,1 kN de poussée ; l''avion n''emporte aucun armement. Les TT-1 reçoivent plusieurs équipements d''avions de combat : sièges éjectables, oxygène liquide, aérofreins, commandes et planche de bord classiques. Les qualités de vol sont jugées bonnes, mais la capacité de remise de gaz est marginale, car l''appareil manque un peu de puissance.\n\n## Essais\nAprès son premier vol en 1956, le prototype est envoyé au Naval Air Test Center de Patuxent River, où il est évalué avec le **Beech Model 73 Jet Mentor**. Quatorze TT-1 sont produits entre 1955 et 1957. En 1959, ils servent au Naval Air Training Command de Pensacola, en Floride, dans un programme de démonstration d''instruction primaire sur avion à réaction. Leur autonomie, d''environ une heure, est insuffisante pour la mission d''entraînement.\n\n## Place dans l''histoire\nLeurs performances sont jugées insuffisantes, et à la fin de 1960 les TT-1 sont retirés du service et vendus comme surplus. L''idée n''est pas morte pour autant : en 1968, American Jet Industries remotorise un TT-1 avec un General Electric **CJ610** de 12,7 kN. Le **T-610 Super Pinto** vole le 28 juin 1968 et atteint 833 km/h ; vendu comme avion d''attaque légère, son prototype est acheté par les Philippines, qui prévoient de le construire sous le nom de T-610 Cali avant que le projet soit abandonné à la chute du régime Marcos. Un prototype est conservé au musée de l''armée de l''air philippine.',
    E'## Genesis\nThe **Temco Model 51**, officially named **Pinto**, was first proposed to the US Air Force for a jet primary trainer competition, won by the **Cessna T-37 Tweet**. The project attempted to provide basic training in a jet aircraft. It was then built for the US Navy, which used it for an initial experiment: employing a jet aircraft as its introductory trainer.\n\n## Design\nThe Pinto was a tandem two-seat mid-wing aircraft with tricycle landing gear and an enclosed cockpit. A single Continental **J69-T-9** turbojet, a licence-built version of the Turbomeca Marboré, produced 4.1 kN of thrust; the aircraft carried no armament. The TT-1s had several features of operational jets: ejection seats, liquid oxygen, speed brakes, typical flight controls and instrument panels. Flight characteristics were considered good, but the wave-off capability was marginal, as the aircraft was slightly underpowered.\n\n## Testing\nAfter its first flight in 1956 the prototype was sent to the Naval Air Test Center at Patuxent River, where it was evaluated alongside the **Beech Model 73 Jet Mentor**. Fourteen TT-1s were produced between 1955 and 1957. In 1959 they served with the Naval Air Training Command at Pensacola, Florida, in a demonstration programme on jet primary training. Their endurance, about an hour, was insufficient for the training mission.\n\n## Place in history\nTheir performance was judged inadequate, and by the end of 1960 the TT-1s were phased out and sold as surplus. The idea did not die entirely: in 1968 American Jet Industries re-engined a TT-1 with a 12.7 kN General Electric **CJ610**. The **T-610 Super Pinto** flew on 28 June 1968 and reached 833 km/h; marketed as a light attack aircraft, its prototype was bought by the Philippines, which planned to build it as the T-610 Cali before the project was shelved when the Marcos regime collapsed. One prototype is preserved at the Philippine Air Force Museum.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1956-01-01',
    '1959-01-01',
    555,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'TEM'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Temco TT Pinto'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.32,
  wingspan          = 9.09,
  height            = 3.3,
  wing_area         = 14,
  empty_weight      = NULL,
  mtow              = 2014,
  service_ceiling   = 9100,
  climb_rate        = 9.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Continental YJ69-T-9',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 4.1,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 14,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **TT-1 Pinto** : biplace d''entraînement primaire à réaction, quatorze exemplaires\n- **T-610 Super Pinto** : TT-1 remotorisé en 1968 avec un CJ610 de 12,7 kN, vendu comme avion d''attaque légère\n- **Modèles McDonnell 182 et 183** : projets de 1961 de banc d''essai de propulsion « spin jet », non réalisés',
  variants_en       = E'- **TT-1 Pinto**: jet primary two-seat trainer, fourteen built\n- **T-610 Super Pinto**: TT-1 re-engined in 1968 with a 12.7 kN CJ610, marketed as a light attack aircraft\n- **McDonnell Models 182 and 183**: 1961 projects for a "spin jet" propulsion testbed, not built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Temco_TT_Pinto',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Temco TT Pinto';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Temco TT Pinto';
