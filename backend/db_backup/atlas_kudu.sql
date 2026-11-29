-- Atlas C4M Kudu
--
-- Photo : Atlas C4M Kudu-001.jpg
--   licence CC BY-SA 3.0 — NJR ZA
--   https://commons.wikimedia.org/wiki/File:Atlas_C4M_Kudu-001.jpg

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
    'Atlas Kudu',
    'Atlas Kudu',
    'Atlas C4M Kudu',
    'Atlas C4M Kudu',
    'Dessiné chez Lockheed, produit sous licence d''Aermacchi : l''utilitaire de la SAAF à la frontière angolaise',
    'Designed at Lockheed, built under Aermacchi licence: the SAAF utility aircraft of the Angolan border',
    '/assets/airplanes/atlas-kudu.jpg',
    E'## Genèse\nLe Kudu descend d''un avion américain que les États-Unis n''ont jamais produit en série. À la fin des années 1950, **Al Mooney**, entré chez **Lockheed** à Marietta, dessine le **CL-402**, un monomoteur utilitaire destiné aux pays en développement ; le premier prototype vole le 15 septembre 1959. Trop cher à fabriquer aux États-Unis, il est construit sous licence au Mexique, puis surtout en Italie, où **Aermacchi** le produit sous le nom d''**AL-60**. Pour sa clientèle africaine, le constructeur italien en tire une version à train classique, l''AL-60C, que l''**Atlas Aircraft Corporation** construit sous licence en Afrique du Sud sous la désignation **C4M Kudu**.\n\n## Conception\nPar rapport aux premiers AL-60 à train tricycle, la version C adopte une roulette de queue, une porte séparée pour le pilote et une dérive agrandie. Le Kudu reçoit un moteur **Lycoming GSO-480-B1B3** de 340 ch à réducteur, bien plus puissant que les 250 à 260 ch des premiers AL-60. Atlas en construit 43 : trois prototypes et 40 appareils de série, produits de 1974 à 1979. Le premier Kudu vole le 16 juin 1975.\n\n## Carrière opérationnelle\nLivrés à la **South African Air Force** à partir de juillet 1976 pour remplacer des Cessna 185, les Kudu servent aux côtés des **Aermacchi AM.3 Bosbok** dans les 41 et 42 Squadrons et dans une unité d''instruction. Pendant la **guerre de la frontière sud-africaine**, ils sont largement employés aux opérations de surveillance de la frontière avec l''Angola. Ils sont remplacés entre 1985 et 1991 par des **Cessna 208 Caravan**. Les sources divergent sur leurs débuts : certaines font servir les Kudu dans la SAAF dès 1974, soit avant le premier vol daté de 1975.\n\n## Place dans l''histoire\nLe Kudu clôt le parcours singulier d''un dessin américain passé par le Mexique, l''Argentine et l''Italie avant d''être construit en Afrique du Sud. Après leur carrière militaire, plusieurs Kudu continuent de voler chez des particuliers et se révèlent bien adaptés au largage de parachutistes ; remotorisés à turbine, ils prennent le nom d''**Atlas Angel** ou de Turbine Kudu. Le même dessin a donné au Canada le **Northwest Ranger**, après la vente des droits par Macchi en 1968.',
    E'## Genesis\nThe Kudu descends from an American aircraft that the United States never put into production. In the late 1950s **Al Mooney**, who had joined **Lockheed** at Marietta, designed the **CL-402**, a single-engined utility aircraft for developing countries; the first prototype flew on 15 September 1959. Too expensive to build in the United States, it was produced under licence in Mexico and, above all, in Italy, where **Aermacchi** built it as the **AL-60**. For its African customers the Italian firm derived a tailwheel version, the AL-60C, which **Atlas Aircraft Corporation** built under licence in South Africa as the **C4M Kudu**.\n\n## Design\nCompared with the early tricycle-gear AL-60s, the C version has a tailwheel, a separate pilot''s door and a larger fin. The Kudu is powered by a geared 340 hp **Lycoming GSO-480-B1B3**, far more powerful than the 250 to 260 hp of the first AL-60s. Atlas built 43: three prototypes and 40 production aircraft, produced from 1974 to 1979. The first Kudu flew on 16 June 1975.\n\n## Operational career\nDelivered to the **South African Air Force** from July 1976 to replace Cessna 185s, the Kudus served alongside the **Aermacchi AM.3 Bosbok** with 41 and 42 Squadrons and a training unit. During the **South African Border War** they were widely used for surveillance operations along the border with Angola. They were replaced between 1985 and 1991 by **Cessna 208 Caravans**. Sources differ on their early years: some have the Kudu in SAAF service as early as 1974, before the first flight dated 1975.\n\n## Place in history\nThe Kudu ended the unusual journey of an American design that passed through Mexico, Argentina and Italy before being built in South Africa. After their military careers, several Kudus went on flying in private hands and proved well suited to dropping skydivers; re-engined with turbines, they became known as the **Atlas Angel** or Turbine Kudu. The same design gave Canada the **Northwest Ranger**, after Macchi sold the rights in 1968.',
    (SELECT id FROM countries WHERE code = 'ZAF'),
    NULL,
    '1975-06-16',
    '1976-07-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ATL'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Atlas Kudu'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'Atlas Kudu'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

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
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming GSO-480-B1B3 (340 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1974,
  production_end    = 1979,
  units_built       = 43,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **CL-402** : prototypes de Lockheed dessinés par Al Mooney, premier vol le 15 septembre 1959 à Marietta\n- **AL-60B** : version d''Aermacchi à train tricycle, 85 exemplaires\n- **AL-60C-4** : prototype à train classique, porte pilote séparée, dérive agrandie et Lycoming GSO-480 de 340 ch\n- **AL-60C-4M Kudu** : version d''Atlas pour la SAAF, 43 exemplaires dont trois prototypes\n- **Atlas Angel / Turbine Kudu** : Kudu civils remotorisés à turbine, employés au largage de parachutistes',
  variants_en       = E'- **CL-402**: Lockheed prototypes designed by Al Mooney, first flight on 15 September 1959 at Marietta\n- **AL-60B**: Aermacchi tricycle-gear version, 85 built\n- **AL-60C-4**: tailwheel prototype with a separate pilot''s door, larger fin and 340 hp Lycoming GSO-480\n- **AL-60C-4M Kudu**: Atlas version for the SAAF, 43 built including three prototypes\n- **Atlas Angel / Turbine Kudu**: civil Kudus re-engined with turbines, used for dropping skydivers',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Aermacchi_AL-60',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Aermacchi_AL-60',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'NJR ZA',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Atlas Kudu';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Atlas Kudu';
