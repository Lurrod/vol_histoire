-- Grumman F11F-1F Super Tiger
--
-- Photo : Grumman F11F-1F in flight 1956.jpg
--   licence Public domain — USAF
--   https://commons.wikimedia.org/wiki/File:Grumman_F11F-1F_in_flight_1956.jpg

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
    'F11F-1F Super Tiger',
    'F11F-1F Super Tiger',
    'Grumman F11F-1F Super Tiger',
    'Grumman F11F-1F Super Tiger',
    'Le Tiger remotorisé par le J79, premier avion naval au monde à dépasser Mach 2',
    'The J79-powered Tiger, the world''s first naval aircraft to exceed Mach 2',
    '/assets/airplanes/f11f-super-tiger.jpg',
    E'## Genèse\nLe **F11F Tiger** de **Grumman** a un point faible : avec son réacteur Wright J65, il peine à dépasser Mach 1,1. En 1955, le constructeur étudie l''installation dans sa cellule du nouveau **General Electric J79**. L''**US Navy** se montre assez intéressée pour autoriser la modification de deux F11F-1 de série. Leur désignation, **F11F-1F**, signale un F11F-1 de production doté d''une motorisation spéciale ; chez Grumman, l''appareil porte le numéro de projet G-98J.\n\n## Conception\nLes deux avions reçoivent des entrées d''air agrandies et des réacteurs YJ79-GE-3. Après les premiers vols, Grumman ajoute des congés d''emplanture d''aile à 60°, allonge le fuselage de 35 cm et monte un J79 plus puissant, qui atteint 76 kN avec postcombustion. L''armement prévu est celui d''un chasseur embarqué : quatre canons **Colt Mk 12** de 20 mm, à 125 coups chacun, et des missiles **AIM-9 Sidewinder** sur quatre points d''emport.\n\n## Essais\nLe Super Tiger vole pour la première fois le 25 mai 1956 et atteint Mach 1,44 au cours de ses essais. En 1957, il touche Mach 2,04 : il devient le premier avion naval au monde à franchir Mach 2, deux ans avant les **F4H**, **F8U-3** et **A3J**, à la surprise de Grumman, qui n''attendait que Mach 1,4 en altitude. Le 18 avril 1958, à Edwards, il établit un record du monde d''altitude à 23 451 m, bien au-dessus de son plafond nominal de 18 000 m. La Navy ne passe pourtant aucune commande de série.\n\n## Place dans l''histoire\nGrumman le propose alors à l''étranger, handicapé par l''absence de toute commande américaine. En Suisse, il affronte le **Saab 35 Draken**, le **F-104 Starfighter**, le **Mirage III** et le **Fiat G.91** : les évaluateurs le jugent techniquement supérieur, mais le Mirage, moins cher et plus sûr pour les pièces de rechange, l''emporte. Pour l''Allemagne de l''Ouest, Grumman propose même une version à réacteur **Rolls-Royce Avon** ; mais l''Allemagne, le Japon et le Canada choisissent tous le Starfighter, au terme de sélections que l''on dit entachées par les scandales de corruption de Lockheed. Le premier prototype finit détruit lors d''exercices d''incendie dans les années 1980 ; le second, retiré le 10 janvier 1961, est exposé en plein air au musée de China Lake, en Californie.',
    E'## Genesis\n**Grumman**''s **F11F Tiger** had a weak point: with its Wright J65 engine it struggled to exceed Mach 1.1. In 1955 the company studied fitting the new **General Electric J79** into the airframe. The **US Navy** was interested enough to authorise the modification of two production F11F-1s. Their designation, **F11F-1F**, denoted a production F11F-1 with a special engine fit; at Grumman the aircraft carried the project number G-98J.\n\n## Design\nThe two aircraft received enlarged air intakes and YJ79-GE-3 engines. After the first flights, Grumman added 60° wing root fillets, stretched the fuselage by 35 cm and fitted an uprated J79, delivering 76 kN with afterburner. The planned armament was that of a carrier fighter: four 20 mm **Colt Mk 12** cannon with 125 rounds each, and **AIM-9 Sidewinder** missiles on four hardpoints.\n\n## Testing\nThe Super Tiger first flew on 25 May 1956 and reached Mach 1.44 during its trials. In 1957 it hit Mach 2.04, becoming the world''s first naval aircraft to exceed Mach 2, two years before the **F4H**, **F8U-3** and **A3J**, to the surprise of Grumman, which had expected only Mach 1.4 at altitude. On 18 April 1958, at Edwards, it set a world altitude record of 23,451 m, far above its nominal ceiling of 18,000 m. Yet the Navy placed no production order.\n\n## Place in history\nGrumman then offered it abroad, handicapped by the lack of any American order. In Switzerland it faced the **Saab 35 Draken**, the **F-104 Starfighter**, the **Mirage III** and the **Fiat G.91**: the assessors reportedly judged it technically superior, but the Mirage, cheaper and safer for spare parts, won. For West Germany Grumman even offered a **Rolls-Royce Avon**-powered version; but Germany, Japan and Canada all chose the Starfighter, after selections allegedly marred by the Lockheed bribery scandals. The first prototype ended up destroyed in fire-fighting practice in the 1980s; the second, retired on 10 January 1961, is displayed outdoors at the China Lake Museum in California.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1955-01-01',
    '1956-05-25',
    NULL,
    2167,
    1826,
    (SELECT id FROM manufacturer WHERE code = 'GRU'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F11F-1F Super Tiger'), (SELECT id FROM tech WHERE name = 'Réacteur General Electric J79')),
((SELECT id FROM airplanes WHERE name = 'F11F-1F Super Tiger'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F11F-1F Super Tiger'), (SELECT id FROM armement WHERE name = 'Colt Mk 12')),
((SELECT id FROM airplanes WHERE name = 'F11F-1F Super Tiger'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F11F-1F Super Tiger'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 14.85,
  wingspan          = 9.65,
  height            = 4.36,
  wing_area         = 23.25,
  empty_weight      = 6277,
  mtow              = 11833,
  service_ceiling   = 17980,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'General Electric J79-GE-3A',
  engine_count      = 1,
  engine_type       = 'Turboréacteur avec postcombustion',
  engine_type_en    = 'Afterburning turbojet',
  thrust_dry        = 55.7,
  thrust_wet        = 75.6,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **F11F-1F (G-98J)** : deux F11F-1 remotorisés par le J79, numéros 138646 et 138647\n- **F11F-2** : désignation prévue des Super Tiger de série avant 1962\n- **F-11B** : désignation réservée aux Super Tiger de série après 1962\n- **XF12F** : désignation semi-officielle d''une version développée\n- **Version Avon** : proposée à l''Allemagne de l''Ouest avec un Rolls-Royce Avon de 47 kN',
  variants_en       = E'- **F11F-1F (G-98J)**: two F11F-1s re-engined with the J79, BuNos 138646 and 138647\n- **F11F-2**: intended pre-1962 designation of production Super Tigers\n- **F-11B**: post-1962 designation reserved for production Super Tigers\n- **XF12F**: semi-official designation for a developed version\n- **Avon version**: offered to West Germany with a 47 kN Rolls-Royce Avon',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Grumman_F11F-1F_Super_Tiger',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Grumman_F11F-1F_Super_Tiger',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'F11F-1F Super Tiger';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F11F-1F Super Tiger';
