-- Pilatus P-2
--
-- Photo : Pilatus P-2-06 (c-n 64, HB-RAM) 2024-09-15 Andre Gerwing Collection ID 023027.jpg
--   licence CC BY-SA 4.0 — André Gerwing
--   https://commons.wikimedia.org/wiki/File:Pilatus_P-2-06_(c-n_64,_HB-RAM)_2024-09-15_Andre_Gerwing_Collection_ID_023027.jpg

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
    'Pilatus P-2',
    'Pilatus P-2',
    'Pilatus P-2',
    'Pilatus P-2',
    'Avion-école suisse à moteur Argus, devenu au cinéma l''avion allemand de service',
    'Argus-engined Swiss trainer that became cinema''s stand-in German aircraft',
    '/assets/airplanes/pilatus-p2.jpg',
    E'## Genèse\nDans les premières années de la Seconde Guerre mondiale, **Pilatus** tente à plusieurs reprises d''obtenir une licence pour produire des avions d''entraînement italiens ou allemands, sans succès. L''entreprise décide alors de concevoir, à titre privé, son propre avion-école militaire, en s''appuyant sur le **Pilatus P-1**, monoplace étudié mais jamais produit. La construction du premier prototype commence fin 1943 et le **P-2** effectue son premier vol le 27 avril 1945. Un second prototype est ensuite soumis à l''évaluation officielle des Troupes d''aviation suisses.\n\n## Conception\nLe P-2 est un monoplan à aile basse de construction mixte, métal, bois et toile, à train classique entièrement escamotable et double commande en tandem. Par économie, plusieurs éléments proviennent d''avions déjà en service dans l''aviation suisse, dont des pièces du train, les vérins et la roulette de queue du **Messerschmitt Bf 109**. Il est propulsé par un douze-cylindres en V inversé **Argus As 410A-2** de 465 ch au décollage, importé d''Allemagne et réputé capricieux : bielles et pistons y cèdent facilement, et il exige un pilotage délicat et des changements de régime progressifs. Apte à la voltige, l''avion atteint 340 km/h.\n\n## Carrière opérationnelle\nEn 1946, après les essais du second prototype, la Suisse commande 26 **P-2-05** non armés. Une seconde série de 25 **P-2-06**, livrée entre décembre 1949 et septembre 1950, sert à l''entraînement au tir avec une mitrailleuse au-dessus du moteur et des supports d''aile pour bombes légères et roquettes. Deux prototypes à moteur Hispano-Suiza HS-12Mb, les P-2-03 et P-2-04, peu probants, finissent en avions de liaison. Le P-2 reste en service de 1946 à 1981, avant de céder la place au **Pilatus P-3** et au **Pilatus PC-7** ; Haïti compte aussi parmi ses utilisateurs.\n\n## Place dans l''histoire\nUne fois retirés, environ 48 appareils sont vendus à des particuliers ; en 2008, au moins 23 figurent sur les registres de Suisse, d''Allemagne, de France, du Royaume-Uni et des États-Unis. Très apprécié des pilotes privés, le P-2 doit une seconde carrière au cinéma : repeint aux couleurs de la Luftwaffe, il incarne l''avion allemand « ennemi » de nombreux films, de *L''As des as* à *Indiana Jones et la Dernière Croisade*. Il ouvre aussi la lignée des avions d''entraînement militaires de Pilatus, que poursuivront le P-3 puis le PC-7.',
    E'## Genesis\nIn the early years of the Second World War **Pilatus** repeatedly tried to obtain a licence to build Italian or German trainers, without success. The company therefore decided to design its own military trainer as a private venture, drawing on the **Pilatus P-1**, a single-seater designed but never produced. Construction of the first prototype began in late 1943 and the **P-2** made its first flight on 27 April 1945. A second prototype was then submitted to a formal evaluation by the Swiss Air Force.\n\n## Design\nThe P-2 was a low-wing monoplane of mixed metal, wood and fabric construction, with fully retractable tailwheel landing gear and dual-control tandem seating. As an economy measure, several components came from aircraft already in Swiss service, including landing gear parts, the retraction jacks and the tailwheel of the **Messerschmitt Bf 109**. It was powered by a 465 hp (take-off) **Argus As 410A-2** inverted V-12, imported from Germany and known to be temperamental: connecting rods and pistons failed easily, and it demanded delicate handling and smooth power changes. Fully aerobatic, the aircraft reached 340 km/h.\n\n## Operational career\nIn 1946, after trials of the second prototype, Switzerland ordered 26 unarmed **P-2-05**s. A second batch of 25 **P-2-06**s, delivered between December 1949 and September 1950, was used for weapons training, with a machine gun above the engine and wing racks for light bombs and rockets. Two prototypes with Hispano-Suiza HS-12Mb engines, the P-2-03 and P-2-04, proved unconvincing and ended up as liaison aircraft. The P-2 remained in service from 1946 to 1981 before giving way to the **Pilatus P-3** and the **Pilatus PC-7**; Haiti was also among its users.\n\n## Place in history\nAfter withdrawal some 48 aircraft were sold to private owners; in 2008 at least 23 appeared on the registers of Switzerland, Germany, France, the United Kingdom and the United States. Popular with private pilots, the P-2 found a second career in the cinema: painted in Luftwaffe markings, it played the German ''enemy'' aircraft in many films, from *L''As des as* to *Indiana Jones and the Last Crusade*. It also opened the line of Pilatus military trainers continued by the P-3 and then the PC-7.',
    (SELECT id FROM countries WHERE code = 'CHE'),
    NULL,
    '1945-04-27',
    '1946-01-01',
    340,
    865,
    (SELECT id FROM manufacturer WHERE code = 'PIL'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Pilatus P-2'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.07,
  wingspan          = 11.0,
  height            = 2.7,
  wing_area         = 17.0,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = 6.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Argus As 410A-2 (465 ch au décollage)',
  engine_count      = 1,
  engine_type       = 'Moteur en V',
  engine_type_en    = 'V engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = 1950,
  units_built       = 55,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **P-2-01** : premier prototype (HB-GAB/A-101/U-101), moteur Argus, premier vol le 27 avril 1945\n- **P-2-02** : cellule d''essais statiques, non volante\n- **P-2-03 / P-2-04** : prototypes à moteur Hispano-Suiza HS-12Mb, le second armé, reconvertis en avions de liaison\n- **P-2-05** : série non armée, 26 exemplaires commandés en 1946\n- **P-2-06** : série d''entraînement au tir, mitrailleuse et supports de bombes et de roquettes, livrée de décembre 1949 à septembre 1950',
  variants_en       = E'- **P-2-01**: first prototype (HB-GAB/A-101/U-101), Argus engine, first flight on 27 April 1945\n- **P-2-02**: non-flying static test airframe\n- **P-2-03 / P-2-04**: Hispano-Suiza HS-12Mb-engined prototypes, the second armed, converted to liaison aircraft\n- **P-2-05**: unarmed batch, 26 ordered in 1946\n- **P-2-06**: weapons-training batch, machine gun and bomb and rocket racks, delivered from December 1949 to September 1950',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Pilatus_P-2',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Pilatus_P-2',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'André Gerwing',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Pilatus P-2';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Pilatus P-2';
