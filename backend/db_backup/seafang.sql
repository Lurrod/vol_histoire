-- Supermarine Seafang F Mk.32
--
-- Photo : Supermarine Seafang.jpg
--   licence Public domain — British official photographer
--   https://commons.wikimedia.org/wiki/File:Supermarine_Seafang.jpg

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
    'Supermarine Seafang',
    'Supermarine Seafang',
    'Supermarine Seafang F Mk.32',
    'Supermarine Seafang F Mk.32',
    'Ultime descendant du Spitfire, navalisé et doté d''hélices contrarotatives, rattrapé par le réacteur',
    'The Spitfire''s last descendant, navalised with contra-rotating propellers and overtaken by the jet',
    '/assets/airplanes/supermarine-seafang.jpg',
    E'## Genèse\nLe Seafang est la version navale du **Supermarine Spiteful**, lui-même dérivé du Spitfire à moteur **Rolls-Royce Griffon**, conçue pour la spécification N.5/45 de l''Air Ministry. Deux prototypes de la version définitive, le Mark 32, sont commandés le 12 mars 1945, puis 150 Mark 31 le 7 mai. Le Mark 31, simple Spiteful doté d''une crosse d''appontage, doit servir de solution d''attente pour hâter l''entrée en service pendant la mise au point du Mark 32. Mais la formule du Spitfire a alors dix ans, une éternité dans une aviation qui progresse à toute vitesse.\n\n## Conception\nLe Mark 32 reçoit une crosse, des ailes extérieures repliables à commande motorisée et surtout deux **hélices tripales contrarotatives**, qui suppriment le couple du moteur. Celui-ci est un Griffon 89 de 2 350 ch ; le Mark 31 se contente d''un Griffon 61 de 2 375 ch et d''une hélice à cinq pales. L''aile à profil laminaire héritée du Spiteful abrite quatre canons de 20 mm, et l''avion peut emporter deux bombes de 454 kg et quatre roquettes. Le pilote dispose d''une verrière en goutte d''eau à large champ de vision.\n\n## Essais\nLe premier Seafang, un Mark 31 de série, vole en 1946 ; le premier Mark 32, VB895, prend l''air en juin 1946 et est présenté en août à la marine néerlandaise, à Valkenburg. En mai 1947, le pilote d''essai **Mike Lithgow** l''apponte sur le HMS **Illustrious**. Mais son avantage sur le **Seafire F.47** ne justifie pas de perturber la production des chasseurs à réaction navalisés **Meteor** et **Vampire**, son comportement à basse vitesse déçoit, et la flotte lui préfère le **Hawker Sea Fury**. La fin de la guerre ayant supprimé l''urgence, la commande de Mark 31 est annulée après neuf exemplaires.\n\n## Place dans l''histoire\nLes sources divergent sur le nombre d''appareils : 18 construits selon les unes, onze achevés et six autres livrés comme réserve de pièces selon d''autres. Certaines évoquent aussi un bref service dans la Fleet Air Arm entre 1949 et 1954, que d''autres ignorent, l''avion n''ayant guère quitté la terre ferme en dehors des essais sur l''Illustrious. Le Seafang n''a pas été inutile pour autant : le Mark 31 VG474, doté d''ailerons assistés et d''hélices contrarotatives, a servi à la mise au point du **Supermarine Attacker**, un chasseur à réaction qui reprend l''aile laminaire et le train du Spiteful. Avec lui s''achève la lignée du Spitfire.',
    E'## Genesis\nThe Seafang was the naval version of the **Supermarine Spiteful**, itself derived from the **Rolls-Royce Griffon**-engined Spitfire, designed to Air Ministry specification N.5/45. Two prototypes of the definitive Mark 32 were ordered on 12 March 1945, followed by 150 Mark 31s on 7 May. The Mark 31, simply a Spiteful with an arrester hook, was an interim type meant to speed entry into service while the Mark 32 was developed. But by then the Spitfire''s design was ten years old, an age in a period of rapid progress in aviation.\n\n## Design\nThe Mark 32 received a hook, power-folding outer wings and above all two **contra-rotating three-bladed propellers**, which eliminated engine torque. The engine was a 2,350 hp Griffon 89; the Mark 31 made do with a 2,375 hp Griffon 61 and a five-bladed propeller. The laminar-flow wing inherited from the Spiteful housed four 20 mm cannon, and the aircraft could carry two 454 kg bombs and four rockets. The pilot sat under a teardrop canopy with a wide field of view.\n\n## Testing\nThe first Seafang, a production Mark 31, flew in 1946; the first Mark 32, VB895, took to the air in June 1946 and was demonstrated to the Royal Netherlands Navy at Valkenburg in August. In May 1947 test pilot **Mike Lithgow** flew it in deck landing trials aboard HMS **Illustrious**. But its advantage over the **Seafire F.47** did not justify disrupting production of the navalised **Meteor** and **Vampire** jet fighters, its low-speed handling disappointed, and the fleet preferred the **Hawker Sea Fury**. With the end of the war removing the urgency, the Mark 31 order was cancelled after nine aircraft.\n\n## Place in history\nSources differ on numbers: 18 built according to some, eleven completed and six more delivered as spares according to others. Some also describe brief Fleet Air Arm service between 1949 and 1954, which others ignore, the aircraft having barely left dry land apart from the Illustrious trials. The Seafang was not wasted, though: Mark 31 VG474, fitted with power-operated ailerons and contra-rotating propellers, served in developing the **Supermarine Attacker**, a jet fighter that took over the Spiteful''s laminar-flow wing and landing gear. With it, the Spitfire line came to an end.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1945-03-12',
    '1946-01-01',
    NULL,
    764,
    632,
    (SELECT id FROM manufacturer WHERE code = 'SUP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Seafang'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Seafang'), (SELECT id FROM armement WHERE name = 'Hispano-Suiza HS.404'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Seafang'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Supermarine Seafang'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.39,
  wingspan          = 10.67,
  height            = 3.82,
  wing_area         = 19.5,
  empty_weight      = 3629,
  mtow              = 4740,
  service_ceiling   = 12500,
  climb_rate        = 23.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Griffon 89 (2 350 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en V',
  engine_type_en    = 'V engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 18,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Type 382 Seafang F Mk.31** : version d''attente à Griffon 61 et hélice à cinq pales, 150 commandés, 9 construits\n- **Type 396 Seafang F Mk.32** : deux prototypes à Griffon 89, ailes repliables et hélices contrarotatives\n- **VG474** : Mark 31 à ailerons assistés et hélices contrarotatives, banc d''essai pour le Supermarine Attacker',
  variants_en       = E'- **Type 382 Seafang F Mk.31**: interim version with Griffon 61 and five-bladed propeller, 150 ordered, 9 built\n- **Type 396 Seafang F Mk.32**: two prototypes with Griffon 89, folding wings and contra-rotating propellers\n- **VG474**: Mark 31 with power-operated ailerons and contra-rotating propellers, testbed for the Supermarine Attacker',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Supermarine_Seafang',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Supermarine_Seafang',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'British official photographer',
  image_licence     = 'Public domain'
WHERE name = 'Supermarine Seafang';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Supermarine Seafang';
