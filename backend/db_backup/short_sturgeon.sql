-- Short S.A.1 / S.A.2 Sturgeon
--
-- Photo : Img912 Short Sturgeon TT.2 TS475.jpg
--   licence Public domain — Official UK government photographer
--   https://commons.wikimedia.org/wiki/File:Img912_Short_Sturgeon_TT.2_TS475.jpg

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
    'Short Sturgeon',
    'Short Sturgeon',
    'Short S.A.1 / S.A.2 Sturgeon',
    'Short S.A.1 / S.A.2 Sturgeon',
    'Bombardier de reconnaissance embarqué devenu remorqueur de cibles, à hélices contrarotatives',
    'A carrier reconnaissance bomber turned target tug, with contra-rotating propellers',
    '/assets/airplanes/short-sturgeon.jpg',
    E'## Genèse\nLe Sturgeon naît d''une exigence de 1943 : la spécification S.11/43 réclame un bimoteur embarqué de reconnaissance visuelle et photographique, de jour comme de nuit, capable aussi de bombarder, pour les porte-avions des classes **Audacious** et **Centaur**. Elle impose une masse de 24 000 livres au plus, 18,3 m d''envergure et un repliage motorisé des ailes. **Short Brothers** répond avec le S.38 à deux **Rolls-Royce Merlin**, face à des projets d''Armstrong Whitworth, Blackburn, Fairey et Westland. Le 19 octobre 1943, Shorts reçoit l''ordre de lancement et une commande de trois prototypes, désignés Sturgeon S.1.\n\n## Conception\nLe pilote est assis au niveau du bord d''attaque, le navigateur derrière le caisson central de l''aile et l''opérateur radio derrière lui, devant les appareils photographiques. Les deux Merlin entraînent des **hélices contrarotatives**, qui autorisent des pales plus courtes et des moteurs plus proches de l''axe ; les ailes se replient à l''extérieur des nacelles. L''armement prévu comprend deux mitrailleuses de 12,7 mm dans le nez, une bombe de 1 000 livres ou quatre grenades anti-sous-marines en soute et seize roquettes RP-3, avec un radar ASV.\n\n## Carrière opérationnelle\nLe premier prototype vole à Rochester le 7 juin 1946, avec d''excellentes qualités de vol, et achève ses essais d''appontage en 1947. Mais la fin de la guerre suspend la construction des porte-avions auxquels il était destiné : la version de reconnaissance est annulée et la commande de série, réduite de 30 à 23 avions, est convertie en remorqueur de cibles **TT.2**, au long nez vitré abritant un poste photographique. Les TT.2 servent surtout au 728 Squadron à Hal Far, à Malte, et au 771 Squadron à Ford de 1950 à 1954, pour les tirs sol-air et air-air et l''étalonnage des radars. En 1953, cinq sont convertis en TT.3 à nez court, et en 1951 un TT.2 sert de remorqueur au planeur expérimental **Short SB.1**.\n\n## Place dans l''histoire\nLes deux derniers Sturgeon sont reconstruits en 1949 en prototypes **S.B.3** de lutte anti-sous-marine, à turbopropulseurs **Armstrong Siddeley Mamba** et à énorme nez bulbeux abritant deux opérateurs radar. Le souffle des Mamba déstabilise l''avion et rend impossible le vol sur un seul moteur, indispensable aux longues patrouilles : le projet est abandonné et les deux appareils ferraillés en 1951. Bon avion né trop tard, le Sturgeon a ainsi été mué en un hybride décrit comme « infortuné et grotesque ». Au total, 28 exemplaires ont été construits.',
    E'## Genesis\nThe Sturgeon grew out of a 1943 requirement: specification S.11/43 called for a twin-engined carrier aircraft for visual and photographic reconnaissance and shadowing, by day or night, also able to operate as a bomber, for the **Audacious** and **Centaur**-class carriers. It set a maximum weight of 24,000 lb, an 18.3 m span and powered wing folding. **Short Brothers** answered with the twin-**Rolls-Royce Merlin** S.38, against designs from Armstrong Whitworth, Blackburn, Fairey and Westland. On 19 October 1943 Shorts received the instruction to proceed and an order for three prototypes, designated Sturgeon S.1.\n\n## Design\nThe pilot sat level with the wing leading edge, the navigator behind the wing centre section and the radio operator behind him, ahead of the cameras. The two Merlins drove **contra-rotating propellers**, which allowed shorter blades and engines closer to the centreline; the wings folded outboard of the nacelles. Planned armament comprised two 12.7 mm machine guns in the nose, a 1,000 lb bomb or four depth charges in the bomb bay and sixteen RP-3 rockets, with ASV radar.\n\n## Operational career\nThe first prototype flew at Rochester on 7 June 1946, handling excellently, and completed deck landing trials in 1947. But the end of the war suspended the carriers it was meant for: the reconnaissance version was cancelled and the production order, cut from 30 to 23 aircraft, was converted to the **TT.2** target tug, with a long glazed nose housing a camera station. The TT.2s served mainly with No. 728 Squadron at Hal Far, Malta, and No. 771 Squadron at Ford from 1950 to 1954, towing targets for ground-to-air and air-to-air firing and calibrating radars. In 1953 five were converted to short-nosed TT.3s, and in 1951 a TT.2 towed the experimental **Short SB.1** glider.\n\n## Place in history\nThe last two Sturgeons were rebuilt in 1949 as **S.B.3** anti-submarine prototypes, with **Armstrong Siddeley Mamba** turboprops and a huge bulbous nose housing two radar operators. The Mambas'' efflux destabilised the aircraft and made flight on one engine, essential for long patrols, impossible: the project was abandoned and both aircraft were scrapped in 1951. A good aircraft born too late, the Sturgeon was thus turned into what has been called a "hapless and grotesque-looking hybrid". In all, 28 were built.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1943-10-19',
    '1946-06-07',
    NULL,
    589,
    2575,
    (SELECT id FROM manufacturer WHERE code = 'SHO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Short Sturgeon'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Short Sturgeon'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Short Sturgeon'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.41,
  wingspan          = 18.26,
  height            = 4.03,
  wing_area         = 48.16,
  empty_weight      = 7696,
  mtow              = 9843,
  service_ceiling   = 10700,
  climb_rate        = 11.8,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Merlin 140 (2 080 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en V',
  engine_type_en    = 'V engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 28,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Sturgeon S.1 (S.A.1)** : bombardier de reconnaissance embarqué, deux prototypes ont volé, série de 30 annulée\n- **Sturgeon TT.2 (S.A.2)** : remorqueur de cibles à long nez vitré, principale version, 23 commandés\n- **Sturgeon TT.3 (S.B.9)** : cinq TT.2 convertis à partir de 1953, nez court\n- **S.B.3** : prototype anti-sous-marin à turbopropulseurs Mamba, abandonné, ferraillé en 1951\n- **Sturgeon à réaction** : projet de chasseur de nuit à deux Rolls-Royce AJ.40, resté sur plans',
  variants_en       = E'- **Sturgeon S.1 (S.A.1)**: carrier reconnaissance bomber, two prototypes flew, production of 30 cancelled\n- **Sturgeon TT.2 (S.A.2)**: target tug with a long glazed nose, the main version, 23 ordered\n- **Sturgeon TT.3 (S.B.9)**: five TT.2s converted from 1953, short nose\n- **S.B.3**: Mamba-powered anti-submarine prototype, abandoned, scrapped in 1951\n- **Jet Sturgeon**: night fighter project with two Rolls-Royce AJ.40 engines, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Short_Sturgeon',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Official UK government photographer',
  image_licence     = 'Public domain'
WHERE name = 'Short Sturgeon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Short Sturgeon';
