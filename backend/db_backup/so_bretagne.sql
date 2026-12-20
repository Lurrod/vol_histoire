-- SNCASO SO.30P Bretagne
--
-- Photo : SO.30P Bretagne No.40 Aeronavale Palas jets BLA 09.55.jpg
--   licence CC BY 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:SO.30P_Bretagne_No.40_Aeronavale_Palas_jets_BLA_09.55.jpg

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
    'Sud-Ouest Bretagne',
    'Sud-Ouest Bretagne',
    'SNCASO SO.30P Bretagne',
    'SNCASO SO.30P Bretagne',
    'Un bimoteur de transport pressurisé conçu sous l''Occupation, employé surtout par les forces françaises',
    'A pressurised twin-engined transport designed under the Occupation, used mainly by French forces',
    '/assets/airplanes/sncaso-bretagne.jpg',
    E'## Genèse\nLe **S.O.30 Bretagne** naît pendant l''Occupation. À partir de mai 1941, une équipe d''ingénieurs de la **SNCASO**, repliée à Cannes, dessine un bimoteur de transport de capacité moyenne : un monoplan cantilever tout métal à aile médiane. Le prototype, le **S.O.30N**, est construit après l''armistice de 1940 et conservé à l''abri jusqu''à la Libération. Il vole le 26 février 1945.\n\n## Conception\nLa cabine pressurisée est une caractéristique encore très rare à l''époque. Les deux prototypes suivants, les **S.O.30R Bellatrix**, adoptent un train tricycle, qui garde la cabine horizontale au sol. Ils volent avec des moteurs en étoile Gnome-Rhône, mais les avions de série reçoivent des **Pratt & Whitney R-2800 Double Wasp** : le **S.O.30P** emporte 30 à 43 passagers avec un équipage de quatre ou cinq personnes. Une version cargo, le **S.O.30C**, reçoit un plancher renforcé et une grande porte de soute.\n\n## Carrière opérationnelle\nLe Bretagne ne rencontre pas de succès commercial : Air France lui préfère des DC-3 plus économiques, mais Air Algérie, Aigle Azur et COSARA, en Indochine, l''adoptent. Ce sont surtout les forces militaires françaises qui l''utilisent : l''armée de l''air et l''aéronavale en font un avion de transport et de liaison, en remplacement de C-47 dépassés. Certains appareils de la Marine reçoivent deux turboréacteurs d''appoint **Turbomeca Palas** sous les ailes, utilisés pour raccourcir le décollage ou augmenter la masse, puis coupés en croisière. Environ quarante exemplaires sortent de l''usine de Saint-Nazaire.\n\n## Place dans l''histoire\nLe Bretagne a surtout servi de banc d''essai. Un des deux prototypes Bellatrix, converti en **S.O.30 Nene** avec des Rolls-Royce Nene construits sous licence par Hispano-Suiza, vole à partir de mars 1951 : c''est le premier avion civil français à réaction, sans projet de série. D''autres appareils ont essayé des Snecma Atar 101. Un exemplaire est aujourd''hui préservé à Saint-Nazaire, sur le site d''Airbus.',
    E'## Genesis\nThe **S.O.30 Bretagne** was born during the Occupation. From May 1941 a group of **SNCASO** designers and engineers, based at Cannes, drew up a medium-capacity twin-engined transport: a mid-wing, all-metal cantilever monoplane. The prototype, the **S.O.30N**, was built after the 1940 armistice and stored until after the war. It first flew on 26 February 1945.\n\n## Design\nThe pressurised cabin was still a very rare feature at the time. The next two prototypes, the **S.O.30R Bellatrix**, adopted a nosewheel undercarriage, which kept the cabin level on the ground. They flew with Gnome-Rhône radial engines, but the production aircraft received **Pratt & Whitney R-2800 Double Wasp** engines: the **S.O.30P** carried 30 to 43 passengers with a crew of four or five. A freighter version, the **S.O.30C**, had a strengthened floor and a large cargo door.\n\n## Operational career\nThe Bretagne was no commercial success: Air France preferred the more economical DC-3, but Air Algérie, Aigle Azur and COSARA in Indo-China took it up. It was mainly the French military that used it: the air force and the naval air arm made it a transport and liaison aircraft, replacing outdated C-47s. Some Navy aircraft were fitted with two auxiliary **Turbomeca Palas** turbojets under the wings, used to shorten the take-off run or raise the take-off weight and shut down in cruise. About forty were built at the Saint-Nazaire plant.\n\n## Place in history\nThe Bretagne served above all as a test bed. One of the two Bellatrix prototypes, converted into the **S.O.30 Nene** with Rolls-Royce Nene engines built under licence by Hispano-Suiza, flew from March 1951: it was the first French jet airliner, with no series production planned. Other aircraft tried the Snecma Atar 101. One example is preserved today at Saint-Nazaire, on the Airbus site.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1941-05-01',
    '1945-02-26',
    NULL,
    575,
    2175,
    (SELECT id FROM manufacturer WHERE code = 'SNCASO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Sud-Ouest Bretagne'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Sud-Ouest Bretagne'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 18.95,
  wingspan          = 26.9,
  height            = 5.9,
  wing_area         = 86.2,
  empty_weight      = 14000,
  mtow              = 20250,
  service_ceiling   = 8000,
  climb_rate        = 6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 4,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-2800-CA18 (2 434 ch avec injection d''eau)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 40,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **S.O.30N** : prototype à train classique, construit après l''armistice de 1940 et volé en 1945\n- **S.O.30R Bellatrix** : deux prototypes à train tricycle\n- **S.O.30P-1 et P-2** : versions de série, moteurs Pratt & Whitney R-2800-B43 puis R-2800-CA13\n- **S.O.30C** : version cargo à plancher renforcé et grande porte de soute\n- **S.O.30 Nene** : banc d''essai à deux Rolls-Royce Nene, converti à partir du deuxième Bellatrix',
  variants_en       = E'- **S.O.30N**: tailwheel prototype, built after the 1940 armistice and flown in 1945\n- **S.O.30R Bellatrix**: two nosewheel prototypes\n- **S.O.30P-1 and P-2**: production versions, Pratt & Whitney R-2800-B43 then R-2800-CA13 engines\n- **S.O.30C**: freighter version with a strengthened floor and a large cargo door\n- **S.O.30 Nene**: test bed with two Rolls-Royce Nenes, converted from the second Bellatrix',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/SNCASO_SO.30_Bretagne',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sud-Ouest_Bretagne',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Sud-Ouest Bretagne';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Sud-Ouest Bretagne';
