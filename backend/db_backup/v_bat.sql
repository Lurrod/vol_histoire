-- Shield AI MQ-35A V-BAT
--
-- Photo : V-BAT flies over USS Rushmore.jpg
--   licence Public domain — Lance Cpl. Manuel Alvarado, U.S. Marine Corps
--   https://commons.wikimedia.org/wiki/File:V-BAT_flies_over_USS_Rushmore.jpg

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
    'Shield AI V-BAT',
    'Shield AI V-BAT',
    'Shield AI MQ-35A V-BAT',
    'Shield AI MQ-35A V-BAT',
    'Un drone qui décolle à la verticale sur sa queue et se pose sur le pont d''un navire',
    'A drone that takes off vertically on its tail and lands on a ship deck',
    '/assets/airplanes/v-bat.jpg',
    E'## Genèse\nLe **V-BAT** est un drone américain de la catégorie « groupe 3 », conçu par la société Martin UAV, devenue **Shield AI**. Son idée directrice est de se passer de piste : il décolle et se pose à la verticale, depuis un navire ou un terrain exigu, pour des missions de renseignement, de surveillance, de reconnaissance et de ciblage. En 2021, l''**US Navy** confie à Shield AI un contrat pour prototyper et développer l''appareil, désigné **MQ-35A**.\n\n## Conception\nUn moteur unique entraîne une soufflante carénée qui soulève l''engin à la verticale, puis le fait passer du vol stationnaire au vol horizontal. Long de 3,8 m pour 2,9 m d''envergure, il pèse 75 kg et emporte une boule optronique (caméras électro-optique et infrarouge à ondes moyennes). Son logiciel autonome **Hivemind** lui permet de naviguer sans GPS ni liaison de données. En avril 2025, la version **Block 5.3** remplace le moteur à essence par un moteur de 33 ch à carburant lourd (JP-5), qui porte la charge utile de 11,3 à 18,1 kg ; Shield AI annonce 12 heures d''endurance.\n\n## Carrière opérationnelle\nLe 21 décembre 2022, un V-BAT et un Skyways V2.6B effectuent les premières livraisons de fret sans pilote à un navire de l''US Navy en mer : 22,5 kg chacun sur 370 km. En juillet 2024, les garde-côtes américains lui confient, par un contrat de 198 millions de dollars, l''un des plus importants déploiements de surveillance maritime exploités par le constructeur lui-même. En Ukraine, des V-BAT ont continué à voler malgré le brouillage électronique russe et servi à recueillir et relayer des données de ciblage pour des tirs d''artillerie. La Grèce en reçoit quatre en mai 2025, les Pays-Bas en commandent douze en juillet 2025, le Japon reçoit son premier exemplaire en décembre 2025. Le bilan comporte des ombres : en avril 2024, un marin américain se fait sectionner partiellement trois doigts en aidant l''engin à se poser, d''où un atterrissage rendu autonome ; en juin 2026, l''agence Reuters rapporte que 50 des 200 V-BAT améliorés exploités par Shield AI ont été détruits dans des accidents.\n\n## Place dans l''histoire\nEn mars 2023, l''**US Army** retient le V-BAT, associé à **Northrop Grumman**, pour son programme FTUAS qui doit remplacer le **RQ-7 Shadow**. Son décollage vertical lui ouvre les ponts d''envol et les petits sites terrestres : marines et garde-côtes d''Amérique, d''Europe et d''Asie l''ont adopté. En 2026, un essai de Frontex en Méditerranée centrale a cumulé 150 heures de vol en 19 jours depuis un patrouilleur italien, avec jusqu''à 150 km de distance du navire.',
    E'## Genesis\nThe **V-BAT** is an American "Group 3" drone designed by Martin UAV, now **Shield AI**. Its guiding idea is to do without a runway: it takes off and lands vertically, from a ship or a confined site, for intelligence, surveillance, reconnaissance and targeting missions. In 2021 the **US Navy** gave Shield AI a contract to prototype and develop the aircraft, designated **MQ-35A**.\n\n## Design\nA single engine drives a ducted fan that lifts the vehicle vertically, then shifts it from hover to horizontal flight. It is 3.8 m long with a 2.9 m wingspan, weighs 75 kg and carries an optronic ball with electro-optical and mid-wave infrared cameras. Its autonomous software, **Hivemind**, lets it navigate without GPS or a data link. In April 2025 the **Block 5.3** version replaced the petrol engine with a 33 hp heavy-fuel (JP-5) engine, raising the payload from 11.3 to 18.1 kg; Shield AI states 12 hours of endurance.\n\n## Operational career\nOn 21 December 2022 a V-BAT and a Skyways V2.6B made the first unmanned cargo deliveries to a US Navy ship at sea: 22.5 kg each over 370 km. In July 2024 the US Coast Guard awarded a $198 million contract, one of the largest contractor-operated maritime surveillance deployments. In Ukraine, V-BATs kept flying through Russian electronic jamming and were used to collect and relay targeting data for artillery strikes. Greece received four in May 2025, the Netherlands ordered twelve in July 2025, and Japan received its first in December 2025. The record has its shadows: in April 2024 a US sailor had three fingers partly severed while helping the aircraft land, leading to autonomous landing; in June 2026 Reuters reported that 50 of the 200 upgraded V-BATs operated by Shield AI had been destroyed in accidents.\n\n## Place in history\nIn March 2023 the **US Army** picked the V-BAT, teamed with **Northrop Grumman**, for its FTUAS programme to replace the **RQ-7 Shadow**. Vertical take-off opens ship decks and small land sites to it: navies and coast guards in the Americas, Europe and Asia have adopted it. In 2026 a Frontex trial in the central Mediterranean logged 150 flight hours in 19 days from an Italian patrol vessel, at up to 150 km from the ship.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    NULL,
    90,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SHA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Shield AI V-BAT'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Shield AI V-BAT'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Shield AI V-BAT'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.8,
  wingspan          = 2.9,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 75,
  service_ceiling   = 5500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur à carburant lourd JP-5 (33 ch, Block 5.3)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **V-BAT (MQ-35A)** : version de base, drone à décollage vertical pour le renseignement, la surveillance et le ciblage\n- **V-BAT Block 5.3** : version d''avril 2025, moteur à carburant lourd de 33 ch, charge utile de 18,1 kg, réservoirs agrandis, liaison satellite et décollage sans assistance\n- **Yunying-25 (Cloud Shadow-25)** : appareil de Chengdu Aircraft Corporation d''aspect extérieur semblable, présenté en février 2026',
  variants_en       = E'- **V-BAT (MQ-35A)**: baseline vertical take-off drone for intelligence, surveillance and targeting\n- **V-BAT Block 5.3**: April 2025 version, 33 hp heavy-fuel engine, 18.1 kg payload, larger tanks, satellite link and unassisted take-off\n- **Yunying-25 (Cloud Shadow-25)**: Chengdu Aircraft Corporation aircraft with a similar outward appearance, first shown in February 2026',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Shield_AI_MQ-35_V-BAT',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Lance Cpl. Manuel Alvarado, U.S. Marine Corps',
  image_licence     = 'Public domain'
WHERE name = 'Shield AI V-BAT';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Shield AI V-BAT';
