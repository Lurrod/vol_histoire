-- UTVA-66
--
-- Photo : Utva 66 V-51 (N404RC, cn 0855) (7-28-2023).jpg
--   licence CC BY-SA 4.0 — ZLEA
--   https://commons.wikimedia.org/wiki/File:Utva_66_V-51_(N404RC,_cn_0855)_(7-28-2023).jpg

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
    'UTVA-66',
    'UTVA-66',
    'UTVA-66',
    'UTVA-66',
    'Avion de liaison yougoslave à décollage court, décliné en ambulance, en hydravion et en version armée',
    'Yugoslav STOL liaison aircraft built as an air ambulance, a floatplane and an armed version',
    '/assets/airplanes/utva-66.jpg',
    E'## Genèse\nL''**UTVA-66** est un avion léger utilitaire et de liaison à décollage et atterrissage courts, produit en Yougoslavie par **UTVA** et destiné pour l''essentiel aux forces armées yougoslaves. Il dérive de l''**UTVA-56**, dont il reprend la formule en l''améliorant, et effectue son premier vol en 1966. L''objectif est un avion capable de se poser et de repartir là où il n''existe aucune piste aménagée.\n\n## Conception\nPar rapport à l''UTVA-56, il reçoit des becs de bord d''attaque fixes et un empennage agrandi. Conçu pour opérer depuis des terrains non préparés, il doit ses qualités de vol lent à ces becs, à ses volets et à ses ailerons tombants : il décroche à 80 km/h, franchit 15 m de hauteur après 352 m au décollage et se pose en 181 m depuis cette même hauteur. Un six-cylindres à plat **Lycoming GSO-480** de 270 ch lui donne 250 km/h et 750 km de distance franchissable. Le poste dispose de doubles commandes ; dans la version sanitaire, on retire le siège avant droit et les sièges arrière pour installer deux civières.\n\n## Carrière opérationnelle\nEnviron 130 UTVA-66 sont construits, déclinés en version sanitaire **66AM**, en hydravion **66H** « Hidro », dont les flotteurs peuvent céder la place à des skis ou à des roues, et en version armée **66V**, équipée pour porter de l''armement sous la voilure. L''avion sert d''abord dans l''aviation militaire yougoslave. Pendant les guerres de Yougoslavie, au début des années 1990, des appareils tombent aux mains des forces slovènes et croates, et l''UTVA-66 passe dans les forces aériennes des États issus de l''éclatement du pays : Slovénie, Croatie, Bosnie-Herzégovine, Macédoine du Nord, Republika Srpska. Les derniers exemplaires quittent le service militaire en 1999.\n\n## Place dans l''histoire\nAprès leur retrait, plusieurs appareils sont vendus sur le marché civil, notamment au Canada et aux États-Unis, où ils volent comme avions utilitaires. Plusieurs UTVA-66, dont des prototypes et l''hydravion 66H, sont exposés au musée de l''Aviation de Belgrade. L''avion témoigne de la capacité de l''industrie yougoslave à produire en série ses propres avions légers de liaison, de la même famille que l''**Aermacchi AM.3** ou le **SIAI-Marchetti SM.1019** italiens.',
    E'## Genesis\nThe **UTVA-66** is a light STOL utility and liaison aircraft produced in Yugoslavia by **UTVA** and intended largely for the Yugoslav armed forces. It was developed from the **UTVA-56**, whose formula it refined, and first flew in 1966. The aim was an aircraft able to land and take off where no prepared runway existed.\n\n## Design\nCompared with the UTVA-56 it gained fixed leading-edge slats and a larger tail. Designed to operate from unprepared fields, it owed its slow-flying qualities to those slats, its flaps and its drooping ailerons: it stalled at 80 km/h, cleared 15 m after 352 m on take-off and landed in 181 m from the same height. A 270 hp **Lycoming GSO-480** flat-six gave it 250 km/h and a range of 750 km. The cockpit had dual controls; in the ambulance version the front right seat and rear seats could be removed to take two stretchers.\n\n## Operational career\nAbout 130 UTVA-66s were built, including the **66AM** air ambulance, the **66H** ''Hidro'' floatplane, whose floats could be exchanged for skis or wheels, and the armed **66V**, with provision for underwing armament. The aircraft served first with the Yugoslav Air Force. During the Yugoslav Wars in the early 1990s some aircraft fell into Slovenian and Croatian hands, and the UTVA-66 passed to the air arms of the states that emerged from the break-up of the country: Slovenia, Croatia, Bosnia and Herzegovina, North Macedonia and Republika Srpska. The last examples were withdrawn from military service in 1999.\n\n## Place in history\nAfter their withdrawal a number of aircraft were sold on the civil market, notably in Canada and the United States, where they fly as utility aircraft. Several UTVA-66s, including prototypes and the 66H floatplane, are on display at the Museum of Aviation in Belgrade. The aircraft reflects Yugoslav industry''s ability to mass-produce its own light liaison aircraft, in the same family as Italy''s **Aermacchi AM.3** and **SIAI-Marchetti SM.1019**.',
    (SELECT id FROM countries WHERE code = 'YUG'),
    NULL,
    '1966-01-01',
    NULL,
    250,
    750,
    (SELECT id FROM manufacturer WHERE code = 'UTVA'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA-66'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.38,
  wingspan          = 11.4,
  height            = 3.2,
  wing_area         = 18.08,
  empty_weight      = 1250,
  mtow              = 1814,
  service_ceiling   = 6700,
  climb_rate        = 4.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming GSO-480-B1J6 (270 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 130,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 6,
  variants          = E'- **UTVA-66** : version de base de liaison, Lycoming GSO-480 de 270 ch, becs fixes et empennage agrandi\n- **66AM** : version sanitaire à deux civières\n- **66H « Hidro »** : hydravion à flotteurs, remplaçables par des skis ou des roues\n- **66V** : version armée, armement sous voilure\n- Dérivé de l''**UTVA-56**',
  variants_en       = E'- **UTVA-66**: basic liaison version, 270 hp Lycoming GSO-480, fixed slats and enlarged tail\n- **66AM**: air ambulance with two stretchers\n- **66H ''Hidro''**: floatplane, floats exchangeable for skis or wheels\n- **66V**: armed version, underwing armament\n- Developed from the **UTVA-56**',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Utva_66',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Utva_66',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'ZLEA',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'UTVA-66';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'UTVA-66';
