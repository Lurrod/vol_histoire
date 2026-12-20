-- Stinson L-13 Grasshopper
--
-- Photo : Convair L-13A CAL NG flight (4749697803).jpg
--   licence CC BY-SA 2.0 — Bill Larkins
--   https://commons.wikimedia.org/wiki/File:Convair_L-13A_CAL_NG_flight_(4749697803).jpg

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
    'Stinson L-13',
    'Stinson L-13',
    'Stinson L-13 Grasshopper',
    'Stinson L-13 Grasshopper',
    'Avion de liaison et d''observation à verrière en serre, construit à 300 exemplaires par Convair',
    'Greenhouse-canopy liaison and observation aircraft, built by Convair in 300 examples for the US Air Force',
    '/assets/airplanes/stinson-l13.jpg',
    E'## Genèse\nL''armée de l''Air américaine demande un avion léger d''observation et de liaison, et **Stinson** y répond en 1945. À l''époque, la firme est une filiale de **Consolidated-Vultee**. Les deux premiers prototypes, les **XL-13**, sont construits dans l''usine Stinson du Michigan.\n\n## Conception\nLe L-13 est un monoplan à aile haute et train classique, taillé pour les missions qui exigent de faibles vitesses d''atterrissage et de courts roulages : observation, liaison, évacuation sanitaire. Une grande verrière « serre » aux vitrages de toit lui donne un excellent champ de vision. Il emporte un pilote et deux passagers, et son moteur est un **Franklin O-425** à six cylindres à plat de 250 ch.\n\n## Carrière opérationnelle\nEn 1948, Convair réorganise ses divisions et cède Stinson à **Piper Aircraft**, mais le projet L-13 reste exclu de la vente : Convair poursuit la production et livre trois cents **L-13A**. Vingt-huit d''entre eux sont convertis en **L-13B** pour les climats froids, avec la possibilité d''opérer sur roues, skis ou flotteurs. Après le déclenchement de la guerre de Corée, l''US Army reçoit quarante-trois L-13A de l''armée de l''Air et les emploie sur le territoire américain, ce qui libère d''autres appareils pour l''outre-mer.\n\n## Place dans l''histoire\nRevendus au civil, plusieurs L-13 ont connu une seconde vie comme avions de brousse : Acme Aircraft en fait le **Centaur** à moteur en étoile, et Caribbean Traders le **Husky**. Une poignée survit dans des musées américains et brésilien, et l''un d''eux, un L-13B, vole encore au Heritage Flight Museum de l''État de Washington.',
    E'## Genesis\nThe US Army Air Forces asked for a light observation and liaison aircraft, and **Stinson** answered in 1945. At the time the company was a subsidiary of **Consolidated-Vultee**. The first two prototypes, the **XL-13**, were built at Stinson''s plant in Michigan.\n\n## Design\nThe L-13 was a high-wing monoplane with conventional landing gear, suited to missions that call for low landing speeds and short ground runs: observation, liaison and air ambulance. A large "greenhouse" canopy with roof windows gave it an excellent field of view. It carried a pilot and two passengers, and was powered by a six-cylinder flat **Franklin O-425** of 250 hp.\n\n## Operational career\nIn 1948 Convair restructured its divisions and sold Stinson to **Piper Aircraft**, but the L-13 project was specifically left out of the sale: Convair carried on production and built three hundred **L-13As**. Twenty-eight were converted to **L-13B** standard for cold weather, able to operate on wheels, skis or floats. After the outbreak of the Korean War the US Army received forty-three ex-Air Force L-13As and flew them within the United States, which freed other aircraft for overseas.\n\n## Place in history\nSold on to the civil market, several L-13s found a second life as bush aircraft: Acme Aircraft turned them into the radial-engined **Centaur**, and Caribbean Traders into the **Husky**. A handful survive in American and Brazilian museums, and one, an L-13B, still flies at the Heritage Flight Museum in Washington State.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1945-01-01',
    '1947-01-01',
    185,
    592,
    (SELECT id FROM manufacturer WHERE code = 'CVR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Stinson L-13'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'Stinson L-13'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.68,
  wingspan          = 12.33,
  height            = 2.57,
  wing_area         = 25,
  empty_weight      = 939,
  mtow              = 1445,
  service_ceiling   = 4600,
  climb_rate        = 4.2,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Franklin O-425-9 (250 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 302,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **XL-13** : deux prototypes, moteur Franklin O-425-6 de 245 ch\n- **L-13A** : version de série à moteur O-425-9 de 250 ch, 300 exemplaires\n- **L-13B** : L-13A adapté au grand froid, sur roues, skis ou flotteurs, 28 conversions\n- **Acme Centaur** : conversion civile à six places avec moteur en étoile Lycoming ou Jacobs de 300 ch\n- **Caribbean Traders Husky** : conversion civile du L-13A, de 250 à 450 ch selon la version',
  variants_en       = E'- **XL-13**: two prototypes, 245 hp Franklin O-425-6 engine\n- **L-13A**: production version with a 250 hp O-425-9 engine, 300 built\n- **L-13B**: L-13A adapted for cold weather, on wheels, skis or floats, 28 conversions\n- **Acme Centaur**: six-seat civil conversion with a 300 hp Lycoming or Jacobs radial engine\n- **Caribbean Traders Husky**: civil conversion of the L-13A, from 250 to 450 hp depending on the version',

  -- Strate 4 : qualitatif
  nickname          = 'Grasshopper',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Stinson_L-13',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Bill Larkins',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Stinson L-13';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Stinson L-13';
