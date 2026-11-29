-- UTVA Aero 3
--
-- Photo : Aeromiting Grobnik 060708 4.jpg
--   licence CC BY-SA 3.0 — Roberta F.
--   https://commons.wikimedia.org/wiki/File:Aeromiting_Grobnik_060708_4.jpg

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
    'UTVA Aero 3',
    'UTVA Aero 3',
    'UTVA Aero 3',
    'UTVA Aero 3',
    'École primaire yougoslave tout en bois, versée aussi aux escadrilles d''aviation légère de combat',
    'An all-wooden Yugoslav primary trainer that also served with light combat aviation squadrons',
    '/assets/airplanes/utva-aero-3.jpg',
    E'## Genèse\nDans les années 1950, l''armée de l''air yougoslave cherche à remplacer l''**Ikarus Aero 2**, alors en service pour l''instruction de ses pilotes. Elle demande un avion d''écolage primaire qui puisse aussi servir à la coopération avec l''armée de terre. Le constructeur **UTVA** y répond avec l''**Aero 3**, qui vole pour la première fois en août 1956 et entre en service en 1958. Les sources divergent toutefois sur ses débuts : le prototype numéro 40001, exposé à Zagreb, est daté de 1954.\n\n## Conception\nL''Aero 3 est un monoplan à aile basse cantilever, entièrement construit en bois. L''élève et l''instructeur prennent place en tandem sous une verrière en bulle, et le train classique à roulette de queue est fixe. Un moteur à pistons **Lycoming O-435-A** de 190 ch, monté dans le nez, l''emmène à 230 km/h ; il croise à 180 km/h, franchit 680 km et monte jusqu''à 4 300 m. Long de 8,58 m pour 10,5 m d''envergure et 18,9 m² de surface alaire, il pèse 1 198 kg en charge.\n\n## Carrière opérationnelle\nCent dix exemplaires sont construits. De 1958 à 1960, l''Aero 3 équipe le groupe technique de l''école d''aviation ; de 1959 à 1961, il rejoint aussi les escadrilles d''aviation légère de combat des 3e, 5e et 7e commandements aériens, puis, de 1961 à 1965, les 463e, 464e et 465e escadrilles d''aviation légère de combat, conformément au double rôle prévu dès sa conception. Il quitte le service de l''armée de l''air yougoslave au milieu des années 1970, remplacé par l''**UTVA 75**. Le Letalski center de Maribor, en Slovénie, l''exploite comme appareil civil de 1961 à 2011.\n\n## Place dans l''histoire\nL''Aero 3 appartient à la famille des écoles primaires à moteur à pistons de l''après-guerre, aux côtés du **DHC-1 Chipmunk** canadien, du **Zlín Z-226** tchécoslovaque ou du **PZL M-2** polonais. Il a donné à la Yougoslavie un avion d''instruction de conception nationale, dont l''UTVA 75 a repris le rôle. Un prototype et un exemplaire de série sont conservés au musée de l''Aviation de Belgrade, et le prototype 40001 au musée technique Nikola-Tesla de Zagreb.',
    E'## Genesis\nIn the 1950s the Yugoslav Air Force sought to replace the **Ikarus Aero 2**, then in service for pilot training. It wanted a primary trainer that could also be used in the army co-operation role. The manufacturer **UTVA** answered with the **Aero 3**, which first flew in August 1956 and entered service in 1958. Sources differ on its beginnings, however: the prototype numbered 40001, on display in Zagreb, is dated 1954.\n\n## Design\nThe Aero 3 is a low-wing cantilever monoplane of all-wood construction. Student and instructor sit in tandem under a bubble canopy, and the tailwheel landing gear is fixed. A nose-mounted 190 hp **Lycoming O-435-A** piston engine gives it a top speed of 230 km/h; it cruises at 180 km/h, has a range of 680 km and a ceiling of 4,300 m. With a length of 8.58 m, a span of 10.5 m and a wing area of 18.9 m², it weighs 1,198 kg loaded.\n\n## Operational career\nOne hundred and ten were built. From 1958 to 1960 the Aero 3 equipped the aviation technical group of the air force''s flying school; from 1959 to 1961 it also joined the light combat aviation squadrons of the 3rd, 5th and 7th Air Commands, then, from 1961 to 1965, the 463rd, 464th and 465th Light Combat Aviation Squadrons, in line with the dual role planned from the start. It left Yugoslav Air Force service in the mid-1970s, superseded by the **UTVA 75**. The Letalski center Maribor, in Slovenia, operated it as a civil aircraft from 1961 to 2011.\n\n## Place in history\nThe Aero 3 belongs to the family of post-war piston-engined primary trainers, alongside the Canadian **DHC-1 Chipmunk**, the Czechoslovak **Zlín Z-226** and the Polish **PZL M-2**. It gave Yugoslavia a trainer of national design, whose role the UTVA 75 later took over. A prototype and a production example are preserved at the Museum of Aviation in Belgrade, and prototype 40001 at the Nikola Tesla Technical Museum in Zagreb.',
    (SELECT id FROM countries WHERE code = 'YUG'),
    NULL,
    '1956-08-01',
    '1958-01-01',
    230,
    680,
    (SELECT id FROM manufacturer WHERE code = 'UTVA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'UTVA Aero 3'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'UTVA Aero 3'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.58,
  wingspan          = 10.5,
  height            = 2.7,
  wing_area         = 18.9,
  empty_weight      = NULL,
  mtow              = 1198,
  service_ceiling   = 4300,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming O-435-A (190 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 110,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Prototype 40001** : daté de 1954, conservé au musée technique Nikola-Tesla de Zagreb\n- **Aero 3** : version de série biplace en tandem, 110 exemplaires, en service de 1958 au milieu des années 1970\n- **Escadrilles d''aviation légère de combat** : emploi en coopération avec l''armée de terre de 1959 à 1965\n- **Exemplaire civil** : exploité par le Letalski center de Maribor de 1961 à 2011',
  variants_en       = E'- **Prototype 40001**: dated 1954, preserved at the Nikola Tesla Technical Museum in Zagreb\n- **Aero 3**: tandem two-seat production version, 110 built, in service from 1958 to the mid-1970s\n- **Light combat aviation squadrons**: army co-operation use from 1959 to 1965\n- **Civil example**: operated by the Letalski center Maribor from 1961 to 2011',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/UTVA_Aero_3',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Roberta F.',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'UTVA Aero 3';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'UTVA Aero 3';
