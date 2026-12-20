-- Avro 701 Athena
--
-- Photo : Avro Athena.jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:Avro_Athena.jpg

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
    'Avro Athena',
    'Avro Athena',
    'Avro 701 Athena',
    'Avro 701 Athena',
    'L''entraîneur à Merlin d''Avro, battu par le Balliol : quinze exemplaires de série seulement',
    'Avro''s Merlin-engined trainer, beaten by the Balliol: just fifteen production aircraft',
    '/assets/airplanes/avro-athena.jpg',
    E'## Genèse\nL''**Avro 701 Athena** répond à la spécification T.7/45 du ministère de l''Air britannique : un entraîneur avancé à trois places, propulsé par un turbopropulseur, destiné à remplacer le **North American Harvard** de la Royal Air Force. En 1947, le ministère revoit ses besoins. La spécification T.14/47 remplace la précédente et impose un moteur à pistons **Rolls-Royce Merlin 35**, dont de gros stocks attendent en réserve.\n\n## Conception\nL''Athena est un monoplan à aile basse entièrement métallique, avec un poste de pilotage côte à côte. Malgré le changement de cahier des charges, les trois premiers prototypes sont des **Athena T.1** à turbopropulseur : le premier, à moteur Armstrong Siddeley Mamba, vole le 12 juin 1948 à Woodford. Le **T.2**, à Merlin 35 de 1 280 ch, vole pour la première fois le 1er août 1948 et est évalué face au **Boulton Paul Balliol**, un appareil comparable. Son armement se limite à une mitrailleuse Browning de 0,303 pouce, avec la possibilité d''emporter deux roquettes RP-3 de 27 kg.\n\n## Carrière opérationnelle\nQuinze appareils de série sont commandés pour la RAF, mais c''est le Balliol qui est préféré et aucun autre Athena n''est commandé. À partir de 1950, les avions servent à l''entraînement à l''armement, dix d''entre eux au collège de la RAF de Manby de 1950 à 1955. Un exemplaire, prêté à Avro et immatriculé G-ALWA, effectue une tournée de démonstration en Inde, sans aucune vente. Deux des 22 appareils sont perdus : un T.2 s''écrase avant sa livraison le 20 mars 1950, et un autre se disloque en vrille dans un nuage près de Wilby, dans le Suffolk, le 27 juin 1951, tuant ses deux occupants.\n\n## Place dans l''histoire\nL''Athena n''a équipé la RAF qu''en petit nombre. Il reste l''un des deux candidats à la succession du Harvard, celui que le ministère n''a pas retenu, et un exemple des changements de spécification de l''après-guerre : un entraîneur conçu pour le turbopropulseur, finalement bâti autour d''un vieux moteur à pistons.',
    E'## Genesis\nThe **Avro 701 Athena** was designed to Air Ministry Specification T.7/45: a three-seat advanced trainer powered by a turboprop, intended to replace the Royal Air Force''s **North American Harvard**. In 1947 the ministry rethought its requirements. Specification T.14/47 replaced the original and called for a **Rolls-Royce Merlin 35** piston engine, large stocks of which were held in store.\n\n## Design\nThe Athena was an all-metal low-wing monoplane with a side-by-side cockpit. Despite the change of specification, the first three prototypes were turboprop **Athena T.1**s: the first, powered by an Armstrong Siddeley Mamba, flew on 12 June 1948 at Woodford. The **T.2**, with a 1,280 hp Merlin 35, first flew on 1 August 1948 and was evaluated against the similar **Boulton Paul Balliol**. Its armament was limited to one 0.303 in Browning machine-gun, with provision for two 60 lb RP-3 rockets.\n\n## Operational career\nFifteen production aircraft were ordered for the RAF, but the Balliol was preferred and no further Athenas were ordered. From 1950 the aircraft were used for armament training, ten of them at the RAF College at Manby from 1950 to 1955. One aircraft, loaned back to Avro and registered G-ALWA, made a demonstration tour of India with no sales resulting. Two of the 22 aircraft were lost: a T.2 crashed before delivery on 20 March 1950, and another broke up in a spiral dive in cloud at Wilby, Suffolk, on 27 June 1951, killing both occupants.\n\n## Place in history\nThe Athena served the RAF only in small numbers. It remains one of the two candidates to succeed the Harvard, the one the ministry did not choose, and an example of the specification changes of the post-war years: a trainer designed for the turboprop, finally built around an old piston engine.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1945-01-01',
    '1948-06-12',
    '1950-01-01',
    472,
    890,
    (SELECT id FROM manufacturer WHERE code = 'AVR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Avro Athena'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.37,
  wingspan          = 12.2,
  height            = 3.93,
  wing_area         = 25,
  empty_weight      = 2896,
  mtow              = 3688,
  service_ceiling   = 8800,
  climb_rate        = 10.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Merlin 35 (1 280 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 22,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Athena T.1** : prototype à turbopropulseur Armstrong Siddeley Mamba (1 010 ch), deux construits\n- **Athena T.1A** : prototype unique à turbopropulseur Rolls-Royce Dart (1 400 ch), deuxième prototype à voler\n- **Athena T.2** : version conforme à la spécification T.14/47, moteur Merlin 35 ; quatre prototypes et quinze appareils de série',
  variants_en       = E'- **Athena T.1**: prototype with an Armstrong Siddeley Mamba turboprop (1,010 hp), two built\n- **Athena T.1A**: single prototype with a Rolls-Royce Dart turboprop (1,400 hp), second prototype to fly\n- **Athena T.2**: version to Specification T.14/47, Merlin 35 engine; four prototypes and fifteen production aircraft',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Avro_Athena',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Avro Athena';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Avro Athena';
