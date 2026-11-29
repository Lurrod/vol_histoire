-- Ikarus 451 / 451M Mlazni
--
-- Photo : BAM-41-Ikarus 451 M.jpg
--   licence CC BY 3.0 — Belgrade Aviation Museum Photo Archive
--   https://commons.wikimedia.org/wiki/File:BAM-41-Ikarus_451_M.jpg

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
    'Ikarus 451',
    'Ikarus 451',
    'Ikarus 451 / 451M Mlazni',
    'Ikarus 451 / 451M Mlazni',
    'Laboratoire volant yougoslave à pilote couché, dont la version à réaction fut le premier jet national à voler',
    'Yugoslav prone-pilot research aircraft whose jet version was the first home-built jet to fly in the country',
    '/assets/airplanes/ikarus-451.jpg',
    E'## Genèse\nPour étudier le pilotage en position couchée et les commandes adaptées, les usines aéronautiques d''État yougoslaves réalisent d''abord l''**Ikarus 232 Pionir**, petit bimoteur à aile basse animé par deux Walter Mikron III de 65 ch. Le **Type 451** en est une version agrandie, construite par **Ikarus** à Belgrade et propulsée par deux six-cylindres en ligne **Walter Minor 6-III** de 160 ch. Il vole en 1952, toujours avec un pilote allongé, et atteint 335 km/h pour un plafond de 4 750 m.\n\n## Conception\nHormis ce poste de pilotage, le 451 est un monoplan classique à aile basse et train escamotable à roulette de queue, dont les jambes principales se replient vers l''arrière dans les nacelles placées sous les ailes. Toute une famille naît de cette cellule commune, qui ne diffère que par la motorisation et l''aménagement du poste. Le **451M Mlazni** (« à réaction ») remplace les moteurs à pistons par deux petits turboréacteurs **Turbomeca Palas** de 1,5 kN et rend au pilote une position assise classique ; son train se replie vers l''intérieur et il peut recevoir un canon Hispano-Suiza de 20 mm sous le fuselage et six roquettes sous les ailes. Il atteint 470 km/h.\n\n## Essais\nLe 25 octobre 1952, le 451M devient le premier avion à réaction de construction nationale à voler en Yougoslavie. Les développements suivants visent un avion militaire viable. Le **S-451M Zolja** (« guêpe »), qui vole en 1954, reçoit un fuselage allongé, des ailes repliables et des nacelles centrées sur la corde de l''aile ; en 1960, il établit un record de vitesse dans sa catégorie de masse à 500,2 km/h. Le **J-451MM Stršljen** (« frelon »), destiné à l''appui rapproché, adopte des Turbomeca Marboré deux fois plus puissants, un train tricycle et deux canons HS.404. Sa version biplace d''entraînement, le **S-451MM Matica** (« reine des abeilles »), bat en 1957 le record de sa catégorie avec 750,34 km/h.\n\n## Place dans l''histoire\nLa famille compte encore le **T-451MM Stršljen II**, monoplace de voltige à l''armement légèrement accru, mais aucun de ses membres n''est produit en nombre. La lignée se prolonge avec l''**Ikarus 452**. En déclinant une même petite cellule, du bimoteur à pistons et pilote couché à l''avion d''appui biréacteur, l''industrie yougoslave a fait ses premiers pas vers la propulsion à réaction. Le 451, le 451M et le J-451MM sont conservés au musée de l''aéronautique de Belgrade.',
    E'## Genesis\nTo research prone-pilot cockpit arrangements and controls, the Yugoslav Government Aircraft Factories first built the **Ikarus 232 Pionir**, a small low-wing twin powered by two 65 hp Walter Mikron III engines. The **Type 451** was an enlarged version, built by **Ikarus** in Belgrade and powered by two 160 hp **Walter Minor 6-III** six-cylinder inline engines. It flew in 1952, still with the pilot lying prone, and reached 335 km/h with a ceiling of 4,750 m.\n\n## Design\nApart from its cockpit, the 451 was a conventional low-wing monoplane with retractable tailwheel landing gear, whose main legs retracted backwards into the nacelles slung beneath the wings. A whole family grew out of this common airframe, differing only in powerplant and cockpit layout. The **451M Mlazni** (''Jet'') replaced the piston engines with two small 1.5 kN **Turbomeca Palas** turbojets and gave the pilot a conventional seated position; its undercarriage retracted inwards and it had provision for a 20 mm Hispano-Suiza cannon under the fuselage and six rockets under the wings. It reached 470 km/h.\n\n## Testing\nOn 25 October 1952 the 451M became the first domestically built jet aircraft to fly in Yugoslavia. Further developments aimed at a viable military aircraft. The **S-451M Zolja** (''Wasp''), flown in 1954, had a stretched fuselage, folding wings and nacelles centred on the wing chord line; in 1960 it set a speed record in its weight class at 500.2 km/h. The **J-451MM Stršljen** (''Hornet''), intended for close air support, adopted Turbomeca Marboré engines with over twice the thrust, a tricycle undercarriage and two HS.404 cannon. Its two-seat trainer version, the **S-451MM Matica** (''Queen bee''), set the record for its class in 1957 at 750.34 km/h.\n\n## Place in history\nThe family also included the **T-451MM Stršljen II**, a single-seat aerobatic trainer with slightly increased armament, but none of its members was produced in any number. The line continued with the **Ikarus 452**. By developing one small airframe from a prone-pilot piston twin into a twin-jet attack aircraft, Yugoslav industry took its first steps into jet propulsion. The 451, the 451M and the J-451MM are preserved at the Aeronautical Museum Belgrade.',
    (SELECT id FROM countries WHERE code = 'YUG'),
    NULL,
    '1952-01-01',
    NULL,
    470,
    300,
    (SELECT id FROM manufacturer WHERE code = 'IKA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Ikarus 451'), (SELECT id FROM armement WHERE name = 'Hispano-Suiza HS.404'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Ikarus 451'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.45,
  wingspan          = 6.78,
  height            = 2.32,
  wing_area         = 8.0,
  empty_weight      = 897,
  mtow              = 1350,
  service_ceiling   = 8500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Palas 056A (451M)',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 1.5,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **451** : bimoteur à pistons Walter Minor 6-III et pilote couché, premier vol en 1952\n- **451M Mlazni** : deux Turbomeca Palas, pilote assis, premier jet yougoslave à voler le 25 octobre 1952\n- **S-451M Zolja** : fuselage allongé, ailes repliables, record de vitesse en 1960\n- **J-451MM Stršljen** : version d''appui rapproché, Turbomeca Marboré, train tricycle, deux canons HS.404\n- **S-451MM Matica** : biplace d''entraînement, record de vitesse en 1957 à 750,34 km/h\n- **T-451MM Stršljen II** : monoplace de voltige',
  variants_en       = E'- **451**: piston twin with Walter Minor 6-III engines and a prone pilot, first flight in 1952\n- **451M Mlazni**: two Turbomeca Palas, seated pilot, first Yugoslav jet to fly on 25 October 1952\n- **S-451M Zolja**: stretched fuselage, folding wings, speed record in 1960\n- **J-451MM Stršljen**: close support version, Turbomeca Marboré, tricycle gear, two HS.404 cannon\n- **S-451MM Matica**: two-seat trainer, speed record in 1957 at 750.34 km/h\n- **T-451MM Stršljen II**: single-seat aerobatic trainer',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Ikarus_451',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Musée de l''aéronautique de Belgrade',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Ikarus 451';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Ikarus 451';
