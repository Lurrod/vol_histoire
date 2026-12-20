-- Auster AOP.6 (Model K)
--
-- Photo : 663 Squadron RAF Auster AOP.6.jpg
--   licence CC BY 3.0 — Ringwayobserver
--   https://commons.wikimedia.org/wiki/File:663_Squadron_RAF_Auster_AOP.6.jpg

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
    'Auster AOP.6',
    'Auster AOP.6',
    'Auster AOP.6 (Model K)',
    'Auster AOP.6 (Model K)',
    'Petit monoplan d''observation d''artillerie qui remplaça les Auster de guerre dans les escadrons AOP',
    'Light artillery observation monoplane that replaced the wartime Austers in the AOP squadrons',
    '/assets/airplanes/auster-aop6.jpg',
    E'## Genèse\nL''**Auster AOP.6** (*Model K* pour le constructeur) est conçu pour succéder aux Taylorcraft Auster produits pendant la guerre, ces petits avions d''observation d''artillerie (*Air Observation Post*). Son prototype, le TW530, prend l''air le 1er mai 1945, et l''appareil entre en service en 1946.\n\n## Conception\nLa cellule est renforcée, la masse maximale augmentée, et le moteur devient un **de Havilland Gipsy Major 7** de 145 ch. Une hélice plus grande oblige à allonger les jambes de train, et des volets non escamotables apparaissent sous les ailes de ce monoplan à aile haute haubanée. Ces détails le distinguent des Auster de guerre.\n\n## Carrière opérationnelle\nEnviron 296 exemplaires sont livrés à la RAF en 1949, puis une seconde commande lancée en 1952 compense des pertes, surtout en Malaisie. Les escadrons AOP (651, 652, 656, 657, 661 à 664 et 666, notamment) les emploient au Royaume-Uni, en Allemagne, en Inde et en Extrême-Orient. La Belgique en reçoit 22 dès 1947, le Canada 21, l''Inde 15 et le Pakistan 5 en septembre 1947 ; la Légion arabe de Jordanie et l''Afrique du Sud en utilisent aussi. Une version à double commande, le **T.7**, vole avec eux, et deux T.7 aménagés (flotteurs ou skis, empennage agrandi, radio) servent à l''expédition transantarctique du Commonwealth de 1956. Le remplacement par l''**Auster AOP.9** commence en 1955.\n\n## Place dans l''histoire\nLes derniers AOP.6 quittent le service vers 1960. Beagle-Auster rachète les survivants de 1960 à 1961 pour le marché civil : ils deviennent remorqueurs de planeurs (**Tugmaster**) puis avions de tourisme **Beagle A.61 Terrier**. Les sources divergent sur le total produit : 378 selon la liste des variantes, environ 400 livrés selon l''historique du type.',
    E'## Genesis\nThe **Auster AOP.6** (*Model K* to its maker) was designed to succeed the Taylorcraft Austers built during the war, small Air Observation Post aircraft for artillery spotting. Its prototype, TW530, flew on 1 May 1945, and the type entered service in 1946.\n\n## Design\nThe airframe was strengthened, the maximum weight increased, and the engine became a 145 hp **de Havilland Gipsy Major 7**. A larger propeller meant longer undercarriage legs, and fixed external flaps appeared under the wings of this strut-braced high-wing monoplane. These details set it apart from the wartime Austers.\n\n## Operational career\nSome 296 were delivered to the RAF by 1949, and a second order placed in 1952 made good losses, especially in Malaya. The AOP squadrons (651, 652, 656, 657, 661 to 664 and 666, among others) flew them in the United Kingdom, Germany, India and the Far East. Belgium received 22 as early as 1947, Canada 21, India 15 and Pakistan 5 in September 1947; the Arab Legion of Jordan and South Africa also used them. A dual-control version, the **T.7**, flew alongside, and two modified T.7s (floats or skis, larger tail, extra radio) served on the 1956 Commonwealth Trans-Antarctic Expedition. Replacement by the **Auster AOP.9** began in 1955.\n\n## Place in history\nThe last AOP.6s left service around 1960. Beagle-Auster bought the survivors between 1960 and 1961 for the civil market: they became glider tugs (**Tugmaster**) and then **Beagle A.61 Terrier** touring aircraft. Sources diverge on the total built: 378 according to the variants list, about 400 delivered according to the type''s history.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    NULL,
    '1945-05-01',
    '1946-01-01',
    200,
    507,
    (SELECT id FROM manufacturer WHERE code = 'AUST'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Auster AOP.6'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.24,
  wingspan          = 10.97,
  height            = 2.55,
  wing_area         = 17.1,
  empty_weight      = 641,
  mtow              = 980,
  service_ceiling   = 4300,
  climb_rate        = 4.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'de Havilland Gipsy Major 7 (145 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 378,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 11,
  variants          = E'- **AOP.6 (Model K)** : version de série d''observation d''artillerie\n- **T.7 (Model Q)** : version d''entraînement à double commande, 77 à 84 exemplaires selon les sources\n- **T.7 Antarctic** : deux appareils pour l''expédition transantarctique de 1956\n- **T.10** : dix AOP.6 convertis au standard T.7\n- **6A Tugmaster / Beagle A.61 Terrier** : conversions civiles, remorquage de planeurs puis tourisme',
  variants_en       = E'- **AOP.6 (Model K)**: production artillery observation version\n- **T.7 (Model Q)**: dual-control training version, 77 to 84 built depending on the source\n- **T.7 Antarctic**: two aircraft for the 1956 Trans-Antarctic Expedition\n- **T.10**: ten AOP.6s converted to T.7 standard\n- **6A Tugmaster / Beagle A.61 Terrier**: civil conversions, glider towing then touring',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Auster_AOP.6',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Auster_AOP.6',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Ringwayobserver',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Auster AOP.6';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Auster AOP.6';
