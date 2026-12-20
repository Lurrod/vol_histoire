-- Kawasaki KAT-1
--
-- Photo : Kawasaki KAT-1 ‘JA3084’ (48146847527).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Kawasaki_KAT-1_%E2%80%98JA3084%E2%80%99_(48146847527).jpg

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
    'Kawasaki KAT-1',
    'Kawasaki KAT-1',
    'Kawasaki KAT-1',
    'Kawasaki KAT-1',
    'Entraîneur biplace de Kawasaki, battu par le Mentor à la sélection japonaise et resté à deux exemplaires',
    'Kawasaki two-seat trainer, beaten by the Mentor in the Japanese selection and built only twice',
    '/assets/airplanes/kawasaki-kat1.jpg',
    E'## Genèse\nAu milieu des années 1950, la Force aérienne d''autodéfense japonaise (JADF) cherche un entraîneur de base. **Kawasaki** conçoit pour ce marché le **KAT-1**, un biplace en tandem, en concurrence avec le **Beech Model 45 Mentor** de conception américaine, construit par Fuji. L''appareil a beaucoup de points communs avec le **KAL-2** de Kawasaki, de la même époque, par sa disposition et ses éléments partagés ; la différence essentielle est l''habitacle, le KAL-2 accueillant jusqu''à cinq personnes sur deux rangées sous une large cabine, le KAT-1 deux sièges en tandem sous une verrière plus basse et plus étroite.\n\n## Conception\nC''est un monoplan cantilever à aile basse, dont l''aile trapézoïdale à bouts arrondis est à deux longerons métalliques et revêtement d''aluminium travaillant, avec des volets fendus à commande hydraulique. Le fuselage est un semi-monocoque en alliage, avec un moteur à six cylindres à plat **Lycoming GO-435** de 240 ch dans le nez, qui entraîne une hélice bipale à pas variable. Élève et instructeur occupent deux cockpits en tandem à doubles commandes, sous des sections de verrière coulissantes indépendantes. Le train tricycle est rétractable, à amortisseurs oléopneumatiques et freins hydrauliques. Les performances annoncées sont de 303 km/h au niveau de la mer, 1 140 km de distance franchissable et 6 100 m de plafond.\n\n## Essais\nLe premier vol a lieu le 11 février 1954. Deux prototypes volent, mais la JADF choisit le Mentor comme entraîneur de base. Le premier prototype est ensuite employé par la Force terrestre d''autodéfense japonaise.\n\n## Place dans l''histoire\nLe KAT-1 n''a pas dépassé deux exemplaires, et n''a donc pas été la souche d''une série. Le premier prototype, immatriculé JA3084, est conservé au musée aérospatial de Kakamigahara.',
    E'## Genesis\nIn the mid-1950s the Japan Air Self-Defense Force (JADF) was looking for a primary trainer. **Kawasaki** designed the **KAT-1** for this market, a tandem two-seater, in competition with the American-designed **Beech Model 45 Mentor** built by Fuji. The aircraft has much in common with Kawasaki''s contemporary **KAL-2**, in layout and shared components; the main difference is the accommodation, the KAL-2 seating up to five in two rows under a broad cabin, the KAT-1 two seats in tandem under lower and narrower glazing.\n\n## Design\nIt is a cantilever low-wing monoplane, whose trapezoidal wing with blunt tips has two metal spars and stressed aluminium skin, with hydraulically operated split flaps. The fuselage is a stressed-skin alloy semi-monocoque, with a 240 hp six-cylinder flat **Lycoming GO-435** engine in the nose driving a two-bladed variable-pitch propeller. Student and instructor sit in tandem cockpits with dual controls, under independent sliding sections of canopy. The tricycle undercarriage retracts, with oleo-pneumatic shock absorbers and hydraulic brakes. The announced performance is 303 km/h at sea level, a range of 1,140 km and a ceiling of 6,100 m.\n\n## Testing\nThe first flight took place on 11 February 1954. Two prototypes flew, but the JADF chose the Mentor as its primary trainer. The first prototype was then used by the Japan Ground Self-Defense Force.\n\n## Place in history\nThe KAT-1 never went beyond two examples, and so did not become the parent of a series. The first prototype, registered JA3084, is preserved at the Kakamigahara Aerospace Museum.',
    (SELECT id FROM countries WHERE code = 'JPN'),
    NULL,
    '1954-02-11',
    NULL,
    303,
    1140,
    (SELECT id FROM manufacturer WHERE code = 'KHI'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Kawasaki KAT-1'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.5,
  wingspan          = 11.5,
  height            = 2.8,
  wing_area         = 18.6,
  empty_weight      = 1070,
  mtow              = 1385,
  service_ceiling   = 6100,
  climb_rate        = 5.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming GO-435-C2B (240 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **KAT-1 n° 1 (JA3084)** : premier prototype, employé par la Force terrestre d''autodéfense, conservé au musée de Kakamigahara\n- **KAT-1 n° 2** : second prototype\n- **KAL-2** : cousin de Kawasaki à cinq places, qui partage des éléments avec le KAT-1',
  variants_en       = E'- **KAT-1 No. 1 (JA3084)**: first prototype, used by the Ground Self-Defense Force, preserved at the Kakamigahara museum\n- **KAT-1 No. 2**: second prototype\n- **KAL-2**: five-seat Kawasaki cousin sharing components with the KAT-1',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Kawasaki_KAT-1',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Kawasaki KAT-1';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Kawasaki KAT-1';
