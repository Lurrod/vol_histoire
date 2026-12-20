-- Supermarine Type 525
--
-- Photo : Supermarine 525 VX138 Farnborough 11.09.54 edited-2.jpg
--   licence CC BY 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:Supermarine_525_VX138_Farnborough_11.09.54_edited-2.jpg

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
    'Supermarine Type 525',
    'Supermarine Type 525',
    'Supermarine Type 525',
    'Supermarine Type 525',
    'Prototype de chasseur naval à ailes en flèche qui a essayé le soufflage des volets avant le Scimitar',
    'Naval fighter prototype with swept wings that tried blown flaps ahead of the Scimitar',
    '/assets/airplanes/supermarine-type525.jpg',
    E'## Genèse\nEn novembre 1947, **Supermarine** reçoit commande de trois **Type 508**, selon la spécification N.9/47, comme appareils de mise au point d''un futur chasseur embarqué : intercepteur, avion de reconnaissance et appareil d''attaque nucléaire à basse altitude, la spécification N.113D, qui deviendra le **Scimitar**. Le premier Type 508 vole le 31 août 1951 avec des ailes droites et un empennage en V, conçu pour les atterrissages sur pont souple. Le deuxième, redésigné Type 529, vole le 29 août 1952.\n\n## Conception\nLe troisième exemplaire, VX138, est modifié sur la chaîne pour se rapprocher du standard du Scimitar et devient le **Type 525**. Il reçoit des ailes en flèche, un empennage classique, deux turboréacteurs **Rolls-Royce Avon** et un train tricycle plus haut, placé plus loin vers l''extérieur des ailes. Livré par la route à Boscombe Down le 25 avril 1954, il y fait son premier vol le 27 avril aux mains de Mike Lithgow, puis paraît pour la première fois en public au salon de Farnborough en septembre.\n\n## Essais\nFin 1954, l''appareil poursuit ses essais depuis Chilbolton. Début 1955, il retourne à l''usine de Hursley Park pour recevoir un système de **soufflage des volets** : de l''air prélevé sur le compresseur est projeté par une fente étroite, juste devant les charnières des volets, et l''effet Coandă le rabat sur ceux-ci. Le gain de portance réduit de 29 km/h la vitesse d''approche, précieux à bord d''un porte-avions, et abaisse aussi la vitesse de lancement à la catapulte. Le 5 juillet 1955, lors d''essais de maniabilité à basse vitesse, le Type 525 entre en vrille à plat à 3 000 m et ne peut en sortir ; le lieutenant de vaisseau T. A. Rickell s''éjecte juste avant l''impact, mais meurt de ses blessures.\n\n## Place dans l''histoire\nLe premier prototype du **Scimitar** vole le 19 janvier 1956 et intègre l''expérience du Type 525. L''appareil n''aura donc été qu''un jalon, mais c''est lui qui a mis à l''épreuve, sur un seul exemplaire, la formule en flèche et le soufflage des volets de la future famille.',
    E'## Genesis\nIn November 1947 **Supermarine** received an order for three **Type 508**s to Specification N.9/47, as development aircraft for a future carrier fighter: interceptor, reconnaissance aircraft and low-level nuclear strike aircraft, Specification N.113D, which became the **Scimitar**. The first Type 508 flew on 31 August 1951 with straight wings and a V-tail, designed for rubber-deck landings. The second, redesignated Type 529, flew on 29 August 1952.\n\n## Design\nThe third airframe, VX138, was modified on the production line to be closer to Scimitar standard and became the **Type 525**. It received swept wings, a conventional tail, two **Rolls-Royce Avon** turbojets and a taller tricycle undercarriage set further out along the wings. Delivered by road to Boscombe Down on 25 April 1954, it made its first flight there on 27 April with Mike Lithgow, then appeared in public for the first time at the Farnborough show in September.\n\n## Testing\nIn late 1954 the aircraft continued its trials from Chilbolton. In early 1955 it returned to the Hursley Park factory to be fitted with a **blown-flap system**: air bled from the compressor was projected through a narrow slot just ahead of the flap hinges, and the Coandă effect bent it over the flaps. The extra lift cut the approach speed by 29 km/h, valuable aboard a carrier, and also lowered the catapult launch speed. On 5 July 1955, during low-speed handling tests, the Type 525 entered a flat spin at 3,000 m and could not be recovered; Lieutenant Commander T. A. Rickell ejected just before impact but died of his injuries.\n\n## Place in history\nThe first **Scimitar** prototype flew on 19 January 1956 and embodied the experience of the Type 525. The aircraft was therefore only a stepping stone, but it was the one that tried out, on a single airframe, the swept wing and the blown flaps of the coming family.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1947-11-01',
    '1954-04-27',
    NULL,
    1041,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SUP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Type 525'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Supermarine Type 525'), (SELECT id FROM tech WHERE name = 'Réacteur Rolls-Royce Avon')),
((SELECT id FROM airplanes WHERE name = 'Supermarine Type 525'), (SELECT id FROM tech WHERE name = 'Volets soufflés'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Type 525'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 16.76,
  wingspan          = 11.73,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 12777,
  service_ceiling   = 13000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Avon R.A.3',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 29.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Type 508** : version initiale à ailes droites et empennage en V, premier vol le 31 août 1951\n- **Type 529** : deuxième Type 508, redésigné, premier vol le 29 août 1952\n- **Type 525** : troisième Type 508, modifié à ailes en flèche et empennage classique, premier vol le 27 avril 1954',
  variants_en       = E'- **Type 508**: initial straight-wing version with a V-tail, first flown on 31 August 1951\n- **Type 529**: the second Type 508, redesignated, first flown on 29 August 1952\n- **Type 525**: the third Type 508, modified with swept wings and a conventional tail, first flown on 27 April 1954',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Supermarine_Type_525',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Supermarine Type 525';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Supermarine Type 525';
