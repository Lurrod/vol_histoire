-- Valmet Vihuri
--
-- Photo : Valmet Vihuri (VH-18) Keski-Suomen ilmailumuseo 5.JPG
--   licence Public domain — MKFI
--   https://commons.wikimedia.org/wiki/File:Valmet_Vihuri_(VH-18)_Keski-Suomen_ilmailumuseo_5.JPG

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
    'Valmet Vihuri',
    'Valmet Vihuri',
    'Valmet Vihuri',
    'Valmet Vihuri',
    'Avion-école finlandais cloué au sol en 1959, trahi par des moteurs de Blenheim recyclés et usés',
    'Finnish trainer grounded in 1959, let down by worn-out engines recycled from Blenheims',
    '/assets/airplanes/valmet-vihuri.jpg',
    E'## Genèse\nMalgré ses difficultés économiques, **Valmet** entreprend l''étude d''un nouvel avion pour remplacer le **VL Pyry**, vieillissant, de l''armée de l''Air finlandaise. **Martti Vainio** dirige le projet, mais l''essentiel des études est mené en 1948-1949 par les ingénieurs L. Hämäläinen et T. Mäntysalo. Le moteur retenu est le **Bristol Mercury**, alors fabriqué sous licence en Finlande pour le bombardier **Bristol Blenheim** et donc disponible. Le prototype VH-1 vole le 6 février 1951 à Tampere, piloté par le capitaine **Esko Halme**.\n\n## Conception\nLe Vihuri (« bourrasque ») est un biplace d''entraînement avancé destiné à préparer les pilotes de chasse. Son Mercury VIII à neuf cylindres en étoile de 820 ch le porte à 432 km/h à 3 700 m, avec une vitesse ascensionnelle de 11,5 m/s et un plafond de 8 900 m. Il est armé de deux mitrailleuses Browning de 7,7 mm et peut emporter quatre bombes de 25 kg.\n\n## Carrière opérationnelle\nDès le 27 février 1951, après des essais réussis, l''armée de l''Air commande 30 exemplaires de série, les **Vihuri II**, puis 20 **Vihuri III** améliorés à l''automne 1954 ; les derniers sont livrés le 15 janvier 1957. Au total, Valmet en construit 51 à Kuorevesi et à Tampere, immatriculés VH-1 à VH-51. En service de 1953 à 1959, le Vihuri devient au milieu des années 1950 l''avion le plus utilisé de l''armée de l''Air finlandaise. Mais les accidents se multiplient, la presse s''en émeut et la question remonte jusqu''au gouvernement : en mai 1959, la flotte est définitivement clouée au sol, et une tentative de vente à la Tunisie échoue.\n\n## Place dans l''histoire\nL''inspection montre ensuite que la conception était saine. La plupart des accidents tenaient à de graves infractions des pilotes aux règles de vol et à des cellules toutes usées à la fin des années 1950, et surtout aux moteurs : des Mercury fabriqués par Tampella, récupérés sur des Blenheim du temps de guerre et déjà à bout de souffle. Les avions sont vendus à la ferraille ; leurs verrières servent toujours de fenêtres de toit à une usine de recyclage d''Espoo. Seul le VH-18, qui totalise 802 heures de vol, est conservé au musée de l''aviation de Finlande centrale, tandis que l''avant du fuselage du VH-25 est en restauration.',
    E'## Genesis\nDespite its economic difficulties, **Valmet** began designing a new aircraft to replace the Finnish Air Force''s ageing **VL Pyry**. **Martti Vainio** led the project, but most of the design work was done in 1948-49 by the engineers L. Hämäläinen and T. Mäntysalo. The engine chosen was the **Bristol Mercury**, then licence-built in Finland for the **Bristol Blenheim** bomber and therefore readily available. The VH-1 prototype flew on 6 February 1951 at Tampere, piloted by Captain **Esko Halme**.\n\n## Design\nThe Vihuri (''Gale'') was an advanced two-seat trainer intended to prepare fighter pilots. Its 820 hp nine-cylinder Mercury VIII radial took it to 432 km/h at 3,700 m, with a rate of climb of 11.5 m/s and a ceiling of 8,900 m. It was armed with two 7.7 mm Browning machine guns and could carry four 25 kg bombs.\n\n## Operational career\nOn 27 February 1951, after successful test flights, the Air Force ordered 30 production aircraft, the **Vihuri II**, followed in autumn 1954 by 20 improved **Vihuri III**; the last were handed over on 15 January 1957. In all Valmet built 51 at Kuorevesi and Tampere, registered VH-1 to VH-51. In service from 1953 to 1959, the Vihuri became the most-used aircraft in the Finnish Air Force by the mid-1950s. But accidents mounted, the press raised concerns and the matter reached the government: in May 1959 the fleet was permanently grounded, and an attempt to sell the aircraft to Tunisia failed.\n\n## Place in history\nInspection later showed that the design was sound. Most accidents were due to pilots'' often grave violations of flight regulations and to airframes all worn out by the end of the 1950s, and above all to the engines: Tampella-built Mercurys recycled from wartime Blenheims and already worn out. The aircraft were sold for scrap; their canopies still serve as roof windows at a metal-recycling plant in Espoo. Only VH-18, with 802 flying hours, survives at the Central Finland Aviation Museum, while the forward fuselage of VH-25 is being restored.',
    (SELECT id FROM countries WHERE code = 'FIN'),
    '1948-01-01',
    '1951-02-06',
    '1953-01-01',
    432,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'VAL'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Valmet Vihuri'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.8,
  wingspan          = 10.4,
  height            = 3.86,
  wing_area         = 18.86,
  empty_weight      = NULL,
  mtow              = 2884,
  service_ceiling   = 8900,
  climb_rate        = 11.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Bristol Mercury VIII (820 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = 1957,
  units_built       = 51,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **VH-1** : prototype, premier vol le 6 février 1951 à Tampere\n- **Vihuri II** : première série de 30 avions, commandée le 27 février 1951\n- **Vihuri III** : version améliorée, 20 exemplaires commandés à l''automne 1954, livrés au 15 janvier 1957\n- **VH-18** : seul exemplaire conservé, 802 heures de vol, au musée de l''aviation de Finlande centrale',
  variants_en       = E'- **VH-1**: prototype, first flight on 6 February 1951 at Tampere\n- **Vihuri II**: first batch of 30, ordered on 27 February 1951\n- **Vihuri III**: improved version, 20 ordered in autumn 1954, all delivered by 15 January 1957\n- **VH-18**: sole surviving aircraft, 802 flying hours, at the Central Finland Aviation Museum',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Valmet_Vihuri',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Valmet_Vihuri',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'MKFI',
  image_licence     = 'Public domain'
WHERE name = 'Valmet Vihuri';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Valmet Vihuri';
