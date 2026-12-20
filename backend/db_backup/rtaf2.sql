-- RTAF-2 (B.ThO.2)
--
-- Photo : Unmarked (7880745034).jpg
--   licence CC BY-SA 3.0 — Aeroprints.com
--   https://commons.wikimedia.org/wiki/File:Unmarked_(7880745034).jpg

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
    'RTAF-2',
    'RTAF-2',
    'RTAF-2 (B.ThO.2)',
    'RTAF-2 (B.ThO.2)',
    'Un monomoteur d''entraînement et de liaison thaïlandais dérivé du Fuji LM-1, à un seul exemplaire',
    'A Thai training and liaison single-engined aircraft derived from the Fuji LM-1, built in one example',
    '/assets/airplanes/rtaf2.jpg',
    E'## Genèse\nEn 1957, le Centre de développement des sciences et des systèmes d''armes de l''armée de l''air royale thaïlandaise (RTAF) met au point un monomoteur d''entraînement et de liaison, désigné officiellement **B.ThO.2** et plus connu sous le nom de **RTAF-2**.\n\n## Conception\nL''appareil dérive du **Fuji LM-1 Nikko**, lui-même dérivé du **Beechcraft Bonanza**.\n\n## Essais\nUn seul prototype est construit en 1957 et essayé en 1957-1958. Aucune production n''a suivi.\n\n## Place dans l''histoire\nEn 1984, l''exemplaire unique avait été confié au musée de l''armée de l''air royale thaïlandaise, à Don Mueang (Bangkok), où il est conservé.',
    E'## Genesis\nIn 1957 the Science and Weapon Systems Development Centre of the Royal Thai Air Force (RTAF) developed a single-engined training and liaison aircraft, officially designated **B.ThO.2** and better known as the **RTAF-2**.\n\n## Design\nThe aircraft was derived from the **Fuji LM-1 Nikko**, itself a derivative of the **Beechcraft Bonanza**.\n\n## Testing\nA single prototype was built in 1957 and tested in 1957-58. No production followed.\n\n## Place in history\nBy 1984 the sole example had been handed over to the Royal Thai Air Force Museum at Don Mueang, Bangkok, where it is preserved.',
    (SELECT id FROM countries WHERE code = 'THA'),
    NULL,
    '1957-01-01',
    NULL,
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'RTAF'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'RTAF-2'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = NULL,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = 1,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1957,
  production_end    = 1957,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **RTAF-2 (B.ThO.2)** : prototype unique, 1957\n- **Fuji LM-1 Nikko** : appareil japonais dont il dérive\n- **Beechcraft Bonanza** : modèle américain à l''origine du LM-1',
  variants_en       = E'- **RTAF-2 (B.ThO.2)**: single prototype, 1957\n- **Fuji LM-1 Nikko**: the Japanese aircraft from which it derives\n- **Beechcraft Bonanza**: the American design behind the LM-1',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/RTAF-2',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Aeroprints.com',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'RTAF-2';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'RTAF-2';
