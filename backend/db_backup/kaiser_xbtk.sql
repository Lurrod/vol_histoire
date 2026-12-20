-- Kaiser-Fleetwings XBTK
--
-- Photo : XBTK-1 NAS Pax River 1945.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:XBTK-1_NAS_Pax_River_1945.jpg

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
    'Kaiser-Fleetwings XBTK',
    'Kaiser-Fleetwings XBTK',
    'Kaiser-Fleetwings XBTK',
    'Kaiser-Fleetwings XBTK',
    'Un bombardier-torpilleur à échappements derrière le cockpit, abandonné après cinq exemplaires',
    'A torpedo bomber with exhausts behind the cockpit, dropped after five aircraft',
    '/assets/airplanes/kaiser-xbtk.jpg',
    E'## Genèse\nDébut 1942, le Bureau de l''aéronautique de l''US Navy prépare le remplacement du bombardier en piqué **Curtiss SB2C Helldiver** et du torpilleur **Grumman TBF Avenger**. Fin 1943, les projets étudiés, comme le **Douglas SB2D**, ont tellement grossi que la Navy lance un bombardier en piqué plus petit, prévu pour les porte-avions d''escorte. Pour ne pas surcharger les grands constructeurs, elle en confie l''étude à **Fleetwings**, à Bristol (Pennsylvanie), rachetée en 1943 par **Henry J. Kaiser**. Le programme XBK démarre en février 1944 par une commande de deux prototypes.\n\n## Conception\nPour limiter la taille de l''avion, toute la charge est emportée à l''extérieur, un radar pouvant s''ajouter sous l''aile gauche. Les aérofreins prennent la forme de grilles supérieure et inférieure près de l''emplanture, et le plan horizontal est monté haut sur la dérive pour éviter les secousses d''empennage lorsqu''ils sont sortis. Les échappements du moteur sont placés presque derrière le cockpit, dans l''espoir de réduire nettement la traînée. Début 1945, la Navy demande que l''avion puisse porter une torpille sous le fuselage : il devient le **XBTK**, propulsé par un **Pratt & Whitney R-2800** de 2 100 ch.\n\n## Essais\nLe premier XBTK-1 vole le 12 avril 1945. Les essais révèlent un refroidissement insuffisant et de fortes vibrations du fuselage ; il faut aussi remplacer le moteur R-2800-22W, déjà hors production, par la version -34, et les vols reprennent en juillet 1945. Livré en août au centre d''essais de la Navy à Patuxent River, l''avion montre en piqué des qualités supérieures à celles de tous les bombardiers en piqué en service ou en projet, mais le nouvel échappement chauffe le cockpit et rend l''accès à l''avion très difficile après un arrêt du moteur, et le décrochage est mauvais, surtout moteur coupé. Le second avion, doté de becs de bord d''attaque, améliore nettement ce point, mais des problèmes de vrille apparaissent.\n\n## Place dans l''histoire\nAprès la guerre, la Navy ramène sa commande de 20 à 10 avions, puis décide en mai 1946 de ne terminer que les cinq appareils déjà en construction. Le rôle est déjà tenu par le **Douglas AD Skyraider** et le **Martin AM Mauler**, et le contrat est résilié le 3 septembre 1946. Les cinq prototypes, portant les numéros BuNo 44313 et 44314, puis 90484 à 90486, sont ferraillés. Aucun exemplaire ne subsiste.',
    E'## Genesis\nIn early 1942 the US Navy''s Bureau of Aeronautics began planning replacements for the **Curtiss SB2C Helldiver** dive bomber and the **Grumman TBF Avenger** torpedo bomber. By late 1943 the designs under study, such as the **Douglas SB2D**, had grown so much that the Navy launched a smaller dive bomber intended for escort carriers. To avoid overloading the big manufacturers, it gave the design to **Fleetwings**, at Bristol, Pennsylvania, which **Henry J. Kaiser** had bought in 1943. The XBK programme began in February 1944 with an order for two prototypes.\n\n## Design\nTo keep the aircraft small, all stores were carried externally, with a radar that could be added under the left wing. The dive brakes took the form of upper and lower picket-fence panels near the wing root, and the horizontal tail was mounted high on the fin to avoid tail buffet when they were open. The engine exhausts were placed almost behind the cockpit, in the hope of significantly reducing drag. In early 1945 the Navy asked that the aircraft be able to carry a torpedo under the fuselage: it became the **XBTK**, powered by a 2,100 hp **Pratt & Whitney R-2800**.\n\n## Testing\nThe first XBTK-1 flew on 12 April 1945. Testing revealed inadequate cooling and severe fuselage vibration; the R-2800-22W engine, already out of production, also had to be replaced by the -34, and flights resumed in July 1945. Delivered in August to the Navy''s test centre at Patuxent River, the aircraft showed diving qualities superior to any dive bomber in service or under development, but the new exhaust overheated the cockpit and made getting out very difficult after the engine stopped, and its stall behaviour was poor, especially with power off. The second aircraft, fitted with leading-edge slots, improved this greatly, but spin problems then appeared.\n\n## Place in history\nAfter the war the Navy cut its order from 20 to 10 aircraft, then decided in May 1946 to complete only the five airframes already being built. The role was already filled by the **Douglas AD Skyraider** and the **Martin AM Mauler**, and the contract was terminated on 3 September 1946. The five prototypes, numbered BuNo 44313 and 44314, then 90484 to 90486, were scrapped. No example survives.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1944-02-01',
    '1945-04-12',
    NULL,
    600,
    2300,
    (SELECT id FROM manufacturer WHERE code = 'KFW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Kaiser-Fleetwings XBTK'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Kaiser-Fleetwings XBTK'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Kaiser-Fleetwings XBTK'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.86,
  wingspan          = 14.83,
  height            = 4.78,
  wing_area         = 35,
  empty_weight      = 4517,
  mtow              = 7159,
  service_ceiling   = 10200,
  climb_rate        = 18.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-2800-34W (2 100 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 5,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XBK** : projet de bombardier en piqué de février 1944, commande de deux prototypes\n- **XBTK-1** : version bombardier-torpilleur avec point d''emport central, cinq exemplaires construits\n- **Second avion de série** : bords d''attaque à becs intégrés, premier vol en 1946',
  variants_en       = E'- **XBK**: dive bomber project of February 1944, order for two prototypes\n- **XBTK-1**: dive and torpedo bomber version with a centreline station, five built\n- **Second production aircraft**: built-in leading-edge slots, first flown in 1946',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Kaiser-Fleetwings_XBTK',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Kaiser-Fleetwings_XBTK',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Kaiser-Fleetwings XBTK';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Kaiser-Fleetwings XBTK';
