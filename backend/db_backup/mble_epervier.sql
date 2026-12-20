-- MBLE Épervier
--
-- Photo : MBLE Épervier UAV ‘D-47’ (35059091775).jpg
--   licence CC BY-SA 2.0 — Alan Wilson
--   https://commons.wikimedia.org/wiki/File:MBLE_%C3%89pervier_UAV_%E2%80%98D-47%E2%80%99_(35059091775).jpg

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
    'MBLE Épervier',
    'MBLE Épervier',
    'MBLE Épervier',
    'MBLE Épervier',
    'Le drone de reconnaissance à turboréacteur de l''armée belge, lancé par fusée et récupéré sous parachute',
    'The Belgian Army''s jet-powered reconnaissance drone, rocket-launched and recovered by parachute',
    '/assets/airplanes/mble-epervier.jpg',
    E'## Genèse\nL''**Épervier** est un système belge de reconnaissance du champ de bataille, conçu par la **MBLE** (Manufacture belge de lampes et de matériel électronique) pour répondre à un besoin de l''OTAN. Les sources divergent sur les dates : le projet est lancé en 1965 selon l''une, tandis que l''autre place la décision de financement du gouvernement belge en juillet 1969 et le contrat de coopération avec la MBLE début 1971. Cinq prototypes, de X-1 à X-5, se succèdent.\n\n## Conception\nLe X-1 reçoit un moteur Wankel de 23 ch et une hélice carénée ; les X-2 et X-3 gardent cette formule avec plus de puissance. Le X-4 vole en 1968 avec un turboréacteur de 0,50 kN, puis le X-5 l''année suivante : la vitesse du turboréacteur est jugée indispensable à la survie du drone au-dessus du champ de bataille. Le X-5 est un monoplan à aile delta tronquée avec dérives d''extrémité, construit par Fairey SA et propulsé par un **Lucas TJ 125**. Une rampe courte l''envoie en l''air avec une fusée d''appoint ; il revient sous parachute. Il emporte des appareils photo de 70 mm, de jour comme de nuit, ou une ligne de balayage infrarouge transmise en temps réel.\n\n## Carrière opérationnelle\nTesté en Sardaigne en 1972-1973, le X-5 photographie des objectifs jusqu''à 70 km, en vol guidé ou préprogrammé. L''Épervier entre en service dans l''armée belge en 1976 ou 1977 selon les sources, au sein d''une unité du 1er corps d''armée stationnée en Allemagne, près de Cologne. Il est retiré en septembre 1999.\n\n## Place dans l''histoire\nLe **B-Hunter**, de conception belgo-franco-israélienne, lui succède en 2002. L''Épervier reste le drone de reconnaissance de l''armée belge pendant plus de vingt ans.',
    E'## Genesis\nThe **Épervier** ("Sparrowhawk") was a Belgian battlefield reconnaissance system designed by **MBLE** (Manufacture Belge de Lampes et de Matériel Électronique) to meet a NATO requirement. The sources differ on dates: one has the project launched in 1965, while the other places the Belgian government''s funding decision in July 1969 and the cooperation contract with MBLE in early 1971. Five prototypes, X-1 to X-5, followed one another.\n\n## Design\nThe X-1 had a 23 hp Wankel engine and a ducted propeller; the X-2 and X-3 kept that layout with more power. The X-4 flew in 1968 with a 0.50 kN turbojet, followed by the X-5 the next year: the speed of a turbojet was judged essential to the drone''s survival over the battlefield. The X-5 is a monoplane with a clipped delta wing and endplate fins, built by Fairey SA and powered by a **Lucas TJ 125**. A short ramp launches it with a booster rocket; it returns by parachute. It carries 70 mm cameras, for day or night, or an infrared line scanner that transmits in real time.\n\n## Operational career\nTested in Sardinia in 1972-1973, the X-5 photographed targets up to 70 km away, in guided or pre-programmed flight. The Épervier entered service with the Belgian Army in 1976 or 1977 depending on the source, with a unit of the 1st Army Corps stationed in Germany, near Cologne. It was withdrawn in September 1999.\n\n## Place in history\nThe Belgian-French-Israeli **B-Hunter** replaced it in 2002. The Épervier remained the Belgian Army''s reconnaissance drone for more than twenty years.',
    (SELECT id FROM countries WHERE code = 'BEL'),
    '1965-01-01',
    NULL,
    '1977-01-01',
    500,
    70,
    (SELECT id FROM manufacturer WHERE code = 'MBLE'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'MBLE Épervier'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'MBLE Épervier'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'MBLE Épervier'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'MBLE Épervier'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.38,
  wingspan          = 1.72,
  height            = 0.92,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 142,
  service_ceiling   = 1830,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Lucas TJ 125',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 0.5,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **X-1** : premier prototype, moteur Wankel de 23 ch et hélice carénée\n- **X-2 et X-3** : prototypes à moteur plus puissant, même formule\n- **X-4** : premier vol à turboréacteur en 1968\n- **X-5** : version de série, Lucas TJ 125, construite par Fairey SA',
  variants_en       = E'- **X-1**: first prototype, 23 hp Wankel engine and ducted propeller\n- **X-2 and X-3**: more powerful prototypes, same layout\n- **X-4**: first turbojet flight in 1968\n- **X-5**: production version, Lucas TJ 125, built by Fairey SA',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/MBLE_%C3%89pervier',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/MBLE_%C3%89pervier',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'MBLE Épervier';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'MBLE Épervier';
