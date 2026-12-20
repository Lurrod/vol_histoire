-- Avro 706 Ashton
--
-- Photo : Avro Ashton Mk 3.jpg
--   licence Public domain — Avro photographer for Ministry of Aircraft Production
--   https://commons.wikimedia.org/wiki/File:Avro_Ashton_Mk_3.jpg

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
    'Avro Ashton',
    'Avro Ashton',
    'Avro 706 Ashton',
    'Avro 706 Ashton',
    'Quadriréacteur d''essais bâti sur une cellule de Tudor, banc d''essai volant de moteurs britanniques',
    'Four-jet research aircraft built on a Tudor airframe, flying test bed for British engines',
    '/assets/airplanes/avro-ashton.jpg',
    E'## Genèse\nAprès le **Tudor 8**, un Tudor à piston équipé de turboréacteurs **Rolls-Royce Nene**, qui vole le 6 septembre 1948, Avro prolonge l''expérience avec le **Tudor 9**, rebaptisé **Ashton**. Ce n''est pas un avion de ligne : c''est un programme de recherche sur le vol à réaction des gros appareils, la navigation et l''emploi des turboréacteurs en transport.\n\n## Conception\nSix exemplaires sont construits à Woodford à partir de cellules de Tudor, dont la première, un Tudor I, reçoit d''abord des Nene 5. Les suivants adoptent des **Nene 6**, une dérive agrandie aux formes carrées et un train tricycle à la place du train classique. Les quatre moteurs sont regroupés par paires dans deux nacelles faisant corps avec l''aile et prolongées en dessous par des pods effilés. Ce montage compense la faible poussée des premiers réacteurs et réduit fortement l''effet d''une panne moteur. L''équipage de cinq hommes se tient dans le poste de pilotage et le compartiment avant.\n\n## Essais\nLes vols commencent en 1950, le premier le 1er septembre, et portent sur la conduite des réacteurs et la navigation. L''unique **Ashton 4** emporte une nacelle de visée pressurisée et des bombes d''exercice dans deux conteneurs sous l''aile. Le **WB491** reçoit un montage sous le fuselage pour essayer des turboréacteurs, dont les Conway et Avon de Rolls-Royce. Le **WB493** devient le banc d''essai de l''Olympus de Bristol Siddeley, avec deux moteurs sous les ailes, à l''extérieur des Nene, puis de l''Orpheus. Il tient aussi le rôle de l''« Atlas Phoenix » dans le film britannique *Cone of Silence* (1960).\n\n## Place dans l''histoire\nL''Ashton est l''un des premiers transports à réaction, mais il reste un appareil expérimental, vite éclipsé par le **Comet**, le premier avion de ligne à réaction produit à grande échelle. Son héritage tient à ses essais de moteurs. L''avant du fuselage du WB491 est conservé au Newark Air Museum, à Winthorpe.',
    E'## Genesis\nAfter the **Tudor 8**, a piston-engined Tudor fitted with **Rolls-Royce Nene** turbojets that flew on 6 September 1948, Avro extended the experiment with the **Tudor 9**, later renamed **Ashton**. It was not an airliner: it was a research programme on jet flight for large aircraft, on navigation and on the use of turbojets in transport.\n\n## Design\nSix were built at Woodford from Tudor airframes, the first being a Tudor I initially fitted with Nene 5 engines. The later aircraft took **Nene 6** engines, an enlarged square-shaped fin and a tricycle undercarriage in place of the tailwheel arrangement. The four engines were grouped in pairs in two nacelles faired into the wing and extended below by streamlined pods. This layout made up for the low thrust of early jets and greatly reduced the effect of an engine failure. The crew of five sat together in the cockpit and forward compartment.\n\n## Testing\nFlying began in 1950, the first flight taking place on 1 September, and covered jet handling and navigation. The single **Ashton 4** carried a pressurised bomb-aimer''s gondola and practice bombs in two underwing containers. **WB491** received a mounting under the fuselage to test turbine engines, including Rolls-Royce''s Conway and Avon. **WB493** became the Bristol Siddeley Olympus test bed, with two engines under the wings outboard of the Nenes, and later tested the Orpheus. It also played the "Atlas Phoenix" in the 1960 British film *Cone of Silence*.\n\n## Place in history\nThe Ashton was one of the first jet-engined air transports, but it remained an experimental aircraft, soon eclipsed by the **Comet**, the first full-scale production jet airliner. Its legacy lies in its engine trials. The forward fuselage of WB491 is preserved at the Newark Air Museum, Winthorpe.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    NULL,
    '1950-09-01',
    NULL,
    707,
    2776,
    (SELECT id FROM manufacturer WHERE code = 'AVR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Avro Ashton'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 27.3,
  wingspan          = 36.6,
  height            = 9.53,
  wing_area         = 132,
  empty_weight      = NULL,
  mtow              = 37195,
  service_ceiling   = 12300,
  climb_rate        = 14.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 5,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Nene 6',
  engine_count      = 4,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 22,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1950,
  production_end    = NULL,
  units_built       = 6,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Ashton 1 (WB490)** : conversion d''un Tudor I, d''abord équipé de Nene 5\n- **Ashton 2 (WB491)** : banc d''essai de turboréacteurs sous le fuselage (Conway, Avon)\n- **Ashton 3 (WB492, WB493, WE670)** : trois exemplaires, dont le WB493 aux Olympus puis Orpheus\n- **Ashton 4 (WB494)** : nacelle de visée pressurisée et conteneurs de bombes d''exercice\n- **Tudor 8** : précurseur à turboréacteurs, premier vol le 6 septembre 1948',
  variants_en       = E'- **Ashton 1 (WB490)**: conversion of a Tudor I, initially fitted with Nene 5 engines\n- **Ashton 2 (WB491)**: turbine engine test bed with a mounting under the fuselage (Conway, Avon)\n- **Ashton 3 (WB492, WB493, WE670)**: three aircraft, including WB493 with Olympus then Orpheus engines\n- **Ashton 4 (WB494)**: pressurised bomb-aimer''s gondola and practice bomb containers\n- **Tudor 8**: jet-engined precursor, first flown on 6 September 1948',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Avro_706_Ashton',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Avro_Ashton',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Avro, Ministry of Aircraft Production',
  image_licence     = 'Public domain'
WHERE name = 'Avro Ashton';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Avro Ashton';
