-- F+W C-3605 Schlepp
--
-- Photo : C-3605 Swiss Alps.jpg
--   licence CC BY-SA 4.0 — 46aviation
--   https://commons.wikimedia.org/wiki/File:C-3605_Swiss_Alps.jpg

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
    'F+W C-3605',
    'F+W C-3605',
    'F+W C-3605 Schlepp',
    'F+W C-3605 Schlepp',
    'Un avion d''attaque des années 1940 remotorisé en turbopropulseur pour remorquer les cibles suisses',
    'A 1940s ground-attack aircraft re-engined with a turboprop to tow Swiss air force targets',
    '/assets/airplanes/fw-c3605.jpg',
    E'## Genèse\nDans la seconde moitié des années 1960, les Forces aériennes suisses constatent que leurs remorqueurs de cibles **C-3603-1**, dérivés d''un avion d''attaque de la Seconde Guerre mondiale inspiré du Messerschmitt Bf 109, ont encore une dizaine d''années de vie structurelle, mais que leurs moteurs Hispano-Suiza s''usent et que les rechanges se raréfient. Après l''étude de plusieurs avions étrangers, on conclut que la solution la plus économique est de remotoriser l''appareil existant avec un turbopropulseur moderne.\n\n## Conception\nSous la direction de Jean-Pierre Weibel, le 102e C-3603 devient le prototype du **C-3605**. Le moteur retenu, un **Lycoming T53** de 1 100 ch, est bien plus léger que le moteur à pistons : le nez est allongé de 1,82 m pour conserver le centre de gravité, le reste de l''avion étant à peine modifié. Les essais en vol commencent le 19 août 1968 et montrent qu''une troisième dérive est nécessaire. L''appareil emporte un treuil de remorquage SZW 52 avec 2 000 m de câble et deux points d''emport pour conteneurs ou générateurs de fumée.\n\n## Carrière opérationnelle\nLe prototype donne satisfaction et 23 C-3603 sont convertis, livrés par les Ateliers fédéraux, devenus F+W en 1972, entre 1971 et janvier 1973, dans une livrée jaune et noire très visible. Le « Schlepp » remorque des cibles bien au-delà des dix ans de vie prévus, mais au milieu des années 1980 la fatigue de la cellule apparaît : le type est retiré du service en 1987 et remplacé par des **Pilatus PC-9** convertis.\n\n## Place dans l''histoire\nLe C-3605 prolonge pendant plus de quinze ans un dessin des années 1940. Des exemplaires sont exposés, notamment à Dübendorf et au musée Planes of Fame de Chino, et deux appareils de collection volent encore en mains privées. En 2021, on a découvert que leurs moteurs sont légèrement radioactifs, à cause du thorium utilisé dans certaines pièces.',
    E'## Genesis\nIn the latter half of the 1960s the Swiss Air Force found that its **C-3603-1** target tugs, derived from a Second World War ground-attack design inspired by the Messerschmitt Bf 109, still had about ten years of structural life, but that their Hispano-Suiza engines were wearing out and spares were becoming scarce. After evaluating several foreign aircraft, it was concluded that the most economical solution was to re-engine the existing aircraft with a modern turboprop.\n\n## Design\nUnder Jean-Pierre Weibel, the 102nd C-3603 became the prototype **C-3605**. The chosen engine, a 1,100 shp **Lycoming T53**, was much lighter than the piston engine: the nose was extended by 1.82 m to keep the centre of gravity, the rest of the aircraft being barely changed. Flight testing began on 19 August 1968 and showed that a third fin was needed. The aircraft carried an SZW 52 towing winch with 2,000 m of cable and two hardpoints for supply containers or smoke generators.\n\n## Operational career\nThe prototype proved satisfactory and 23 C-3603s were converted, delivered by the Federal Construction Works, renamed F+W in 1972, between 1971 and January 1973, in a conspicuous yellow-and-black scheme. The "Schlepp" towed targets well beyond its expected ten-year life, but by the mid-1980s airframe fatigue was showing: the type was retired in 1987 and replaced by converted **Pilatus PC-9s**.\n\n## Place in history\nThe C-3605 extended a 1940s design by more than fifteen years. Examples are on display, notably at Dübendorf and at the Planes of Fame Museum in Chino, and two privately owned warbirds still fly. In 2021 their engines were found to be slightly radioactive, because of thorium used in some parts.',
    (SELECT id FROM countries WHERE code = 'CHE'),
    '1965-01-01',
    '1968-08-19',
    '1971-01-01',
    432,
    980,
    (SELECT id FROM manufacturer WHERE code = 'EFW'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F+W C-3605'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F+W C-3605'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.03,
  wingspan          = 13.74,
  height            = 4.05,
  wing_area         = 28.7,
  empty_weight      = 2634,
  mtow              = 3716,
  service_ceiling   = 10000,
  climb_rate        = 12.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming T53-L-7 (1 100 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1971,
  production_end    = 1973,
  units_built       = 23,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **C-3603-1** : remorqueur de cibles à moteur à pistons Hispano-Suiza, base de la conversion\n- **C-3605 (prototype)** : 102e C-3603 remotorisé, premier vol le 19 août 1968\n- **C-3605** : 23 appareils convertis entre 1971 et 1973, nez allongé de 1,82 m et troisième dérive',
  variants_en       = E'- **C-3603-1**: Hispano-Suiza piston-engined target tug, the basis of the conversion\n- **C-3605 (prototype)**: the 102nd C-3603 re-engined, first flown on 19 August 1968\n- **C-3605**: 23 aircraft converted between 1971 and 1973, with a 1.82 m longer nose and a third fin',

  -- Strate 4 : qualitatif
  nickname          = 'Schlepp',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/EFW_C-3605',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/F+W_C-3605',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = '46aviation',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'F+W C-3605';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F+W C-3605';
