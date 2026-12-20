-- I.Ae. 24 Calquin
--
-- Photo : I.Ae.24 "Calquin".jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:I.Ae.24_%22Calquin%22.jpg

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
    'I.Ae. 24 Calquin',
    'I.Ae. 24 Calquin',
    'I.Ae. 24 Calquin',
    'I.Ae. 24 Calquin',
    'Premier bimoteur de combat argentin, un sosie du Mosquito en bois que ses pilotes jugeaient instable',
    'Argentina''s first twin-engined combat aircraft, a wooden Mosquito look-alike its pilots found unstable',
    '/assets/airplanes/iae24-calquin.jpg',
    E'## Genèse\nDans l''Argentine de l''après-guerre, l''**Instituto Aerotécnico** de Córdoba veut fabriquer ses propres avions de combat. Sous la direction de **Juan San Martín**, il dessine un bombardier d''attaque bimoteur, l''**I.Ae. 24 Calquin**, dont le nom vient d''un mot mapuche signifiant « aigle royal ». C''est le premier bimoteur conçu et construit dans le pays, et il doit remplacer le **Northrop A-17** dans l''armée de l''air argentine.\n\n## Conception\nLe Calquin ressemble au **de Havilland Mosquito** : même structure en bois, ici en essences locales, gouvernes entoilées, équipage de deux hommes assis côte à côte sous une large verrière. Faute de moteurs **Rolls-Royce Merlin** en nombre suffisant, on monte deux **Pratt & Whitney R-1830 Twin Wasp** de 1 050 ch, et le prototype ne dépasse pas 440 km/h. L''armement se compose de quatre mitrailleuses de 12,7 mm dans le nez, remplacées sur les derniers exemplaires par quatre canons de 20 mm, avec 800 kg de bombes en soute et douze roquettes de 75 mm sous les ailes.\n\n## Carrière opérationnelle\nCent appareils sont commandés (cent un seront finalement construits) ; le premier exemplaire de série vole le 4 juillet 1946 et la production s''achève en 1950. Les pilotes d''essai jugent l''avion instable « sur les trois axes » et exigeant à piloter : cinquante aviateurs trouvent la mort dans des accidents liés aux essais et à l''emploi du Calquin. Il remplit des missions d''attaque et de bombardement léger jusqu''en 1957, quelques exemplaires restant dans les escadrons jusqu''en 1960.\n\n## Place dans l''histoire\nLe Calquin n''a pas tenu les performances espérées, mais il a ouvert la voie aux bimoteurs argentins. Une version à moteurs Merlin, l''**I.Ae. 28 Super Calquin**, n''existe qu''en maquette de bois ; elle cède la place à l''**I.Ae. 30 Ñancú**. Le dernier Calquin, le A-72, servit de cellule d''instruction jusque dans les années 1960 ; préparé pour un musée, il fut détruit vers 1966.',
    E'## Genesis\nIn post-war Argentina, the **Instituto Aerotécnico** in Córdoba wanted to build its own combat aircraft. Under **Juan San Martín** it drew up a twin-engined attack bomber, the **I.Ae. 24 Calquin**, whose name comes from a Mapuche word meaning "royal eagle". It was the first twin-engined aircraft designed and built in the country, and it was meant to replace the **Northrop A-17** in the Argentine Air Force.\n\n## Design\nThe Calquin looked like the **de Havilland Mosquito**: the same wooden structure, here in local timbers, fabric-covered control surfaces, and a crew of two seated side by side under a large canopy. With too few **Rolls-Royce Merlin** engines available, two **Pratt & Whitney R-1830 Twin Wasp** radials of 1,050 hp were fitted instead, and the prototype could only reach 440 km/h. Armament was four 12.7 mm machine guns in the nose, replaced on the last aircraft by four 20 mm cannon, with 800 kg of bombs in the bay and twelve 75 mm rockets under the wings.\n\n## Operational career\nOne hundred aircraft were ordered (one hundred and one were eventually built); the first production example flew on 4 July 1946 and production ended in 1950. Test pilots judged the aeroplane unstable "on all three axes" and demanding to fly: fifty airmen were killed in accidents linked to trials and service use of the Calquin. It flew attack and light bombing missions until 1957, with a few examples remaining in squadrons until 1960.\n\n## Place in history\nThe Calquin never reached the performance hoped for, but it opened the way for Argentine twin-engined aircraft. A Merlin-powered version, the **I.Ae. 28 Super Calquin**, only ever existed as a wooden mock-up; it gave way to the **I.Ae. 30 Ñancú**. The last Calquin, A-72, served as an instructional airframe into the 1960s; prepared for museum display, it was destroyed around 1966.',
    (SELECT id FROM countries WHERE code = 'ARG'),
    NULL,
    '1946-07-04',
    NULL,
    480,
    1040,
    (SELECT id FROM manufacturer WHERE code = 'FMA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'I.Ae. 24 Calquin'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'I.Ae. 24 Calquin'), (SELECT id FROM armement WHERE name = 'Hispano-Suiza HS.404'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'I.Ae. 24 Calquin'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'I.Ae. 24 Calquin'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12,
  wingspan          = 16.3,
  height            = 3.4,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 7200,
  service_ceiling   = 10900,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-1830-SC-G Twin Wasp (1 050 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1946,
  production_end    = 1950,
  units_built       = 101,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **I.Ae. 24 « early »** : quatre mitrailleuses Browning de 12,7 mm de fabrication nationale et bombes\n- **I.Ae. 24 « late »** : quatre canons Hispano-Suiza 804 de 20 mm, bombes et douze roquettes de 75 mm\n- **I.Ae. 28 Super Calquin** : version évoluée à moteurs Rolls-Royce Merlin, avec un mitrailleur et quatre à six canons de 20 mm ; maquette en bois seulement',
  variants_en       = E'- **I.Ae. 24 "early"**: four locally made 12.7 mm Browning machine guns and bombs\n- **I.Ae. 24 "late"**: four 20 mm Hispano-Suiza 804 cannon, bombs and twelve 75 mm rockets\n- **I.Ae. 28 Super Calquin**: evolved version with Rolls-Royce Merlin engines, a gunner and four to six 20 mm cannon; wooden mock-up only',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/I.Ae._24_Calquin',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'I.Ae. 24 Calquin';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'I.Ae. 24 Calquin';
