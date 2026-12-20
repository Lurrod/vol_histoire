-- OKB-1 140 (EF 140)
--
-- Photo : Ef140-01.jpg
--   licence CC0 — Unknown author
--   https://commons.wikimedia.org/wiki/File:Ef140-01.jpg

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
    'OKB-1 140',
    'OKB-1 140',
    'OKB-1 140 (EF 140)',
    'OKB-1 140 (EF 140)',
    'Bombardier à ailes en flèche inversée, dérivé de l''EF 131 par des ingénieurs allemands en URSS',
    'Forward-swept-wing bomber derived from the EF 131 by German engineers in the USSR',
    '/assets/airplanes/okb1-140.jpg',
    E'## Genèse\nAprès la guerre, les ingénieurs allemands de Junkers emmenés en Union soviétique poursuivent leurs travaux au sein de l''**OKB-1**, dirigé par **Brunolf Baade**. Leur premier bombardier à réaction, l''**EF 131**, descend du **Junkers Ju 287** à ailes en flèche inversée, mais ses six petits Jumo 004 le rendent vite obsolète face aux moteurs soviétiques plus performants. En 1947, Baade lance l''**EF 140**, aussi appelé « 140 » ou « 001 » : un bombardier tactique à réaction avec un rôle secondaire de reconnaissance.\n\n## Conception\nL''appareil réutilise la cellule du deuxième prototype de l''EF 131 et en garde la silhouette : poste d''équipage vitré dans le nez, à la manière de Junkers, et ailes en flèche inversée de 19°50'' avec un fort dièdre. Les six Jumo cèdent la place à deux turboréacteurs **Mikulin AM-TKRD-01** de 32,4 kN, logés dans de grandes nacelles sous la voilure. La construction est en alliage d''aluminium à peau travaillante, avec de l''acier à haute résistance pour les pièces les plus sollicitées. La défense repose sur deux tourelles télécommandées, **VDB-6** dorsale et **NDB-1M** ventrale, pilotées par un mitrailleur assis à l''arrière du poste d''équipage et qui vise par des périscopes.\n\n## Essais\nDémonté puis transporté à l''aérodrome de Tioply Stan, près de Moscou, le prototype est prêt fin septembre 1948 et vole le 30 septembre 1948. Les régulateurs de carburant des AM-TKRD-01 posent de graves problèmes ; un nouveau jeu est monté et les essais du constructeur s''achèvent le 24 mai 1949. Les sources divergent sur ce premier vol : l''une le date du 15 mars 1949, avec des Rolls-Royce Nene faute de moteurs Mikulin au point. Le **140-R**, version de reconnaissance tactique à deux **Klimov VK-1**, avec réservoirs en bout d''aile et tourelles à deux canons de 23 mm, effectue quatre vols à partir du 20 octobre, tous marqués par de fortes vibrations des ailes. Un **140-B/R**, bombardier de reconnaissance plus lourd, est terminé mais n''a pas volé.\n\n## Place dans l''histoire\nLe 18 juin 1950, une directive du Conseil des ministres arrête les 140-R et 140-B/R. Un seul appareil a volé, et le projet est abandonné avant l''achèvement du second prototype, devancé par les progrès des avions à réaction de conception classique. En 1948, le bureau avait déjà entrepris un bombardier entièrement nouveau, le « 150 ». Le 140 clôt la lignée de l''EF 131, héritière du Ju 287 et de sa voilure en flèche inversée.',
    E'## Genesis\nAfter the war, the Junkers engineers taken to the Soviet Union carried on their work within **OKB-1**, headed by **Brunolf Baade**. Their first jet bomber, the **EF 131**, descended from the forward-swept-wing **Junkers Ju 287**, but its six small Jumo 004 engines soon made it obsolete beside more capable Soviet powerplants. In 1947 Baade launched the **EF 140**, also called the ''140'' or ''001'': a tactical jet bomber with a secondary reconnaissance role.\n\n## Design\nThe aircraft reused the airframe of the second EF 131 prototype and kept its look: a glazed crew compartment in the nose, Junkers style, and wings swept forward at 19°50'' with pronounced dihedral. The six Jumo engines gave way to two **Mikulin AM-TKRD-01** turbojets of 32.4 kN, housed in large nacelles under the wing. Construction was aluminium alloy stressed skin, with high-strength steel for the most heavily loaded parts. Defence relied on two remotely controlled turrets, the dorsal **VDB-6** and the ventral **NDB-1M**, operated by a gunner seated at the rear of the crew compartment who aimed through periscopes.\n\n## Testing\nDismantled and moved to Tyoply Stan airfield near Moscow, the prototype was ready in late September 1948 and flew on 30 September 1948. The AM-TKRD-01 fuel control units caused serious trouble; a new set was fitted and the manufacturer''s trials ended on 24 May 1949. Sources differ on this first flight: one dates it to 15 March 1949, with Rolls-Royce Nene engines because the Mikulin engines were not yet ready. The **140-R**, a tactical reconnaissance version with two **Klimov VK-1** engines, wingtip tanks and turrets with two 23 mm cannon each, made four flights from 20 October, all marked by severe wing vibration. A **140-B/R**, a heavier reconnaissance bomber, was completed but never flew.\n\n## Place in history\nOn 18 June 1950 a Council of Ministers directive stopped the 140-R and 140-B/R. Only one aircraft flew, and the project was dropped before the second prototype was finished, overtaken by the progress of conventionally designed jet aircraft. In 1948 the bureau had already started on an entirely new bomber, the ''150''. The 140 closes the line of the EF 131, heir to the Ju 287 and its forward-swept wing.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1947-01-01',
    '1948-09-30',
    NULL,
    837,
    3600,
    (SELECT id FROM manufacturer WHERE code = 'OKB1'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'OKB-1 140'), (SELECT id FROM tech WHERE name = 'Aile en flèche inversée'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'OKB-1 140'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 19.25,
  wingspan          = 21.87,
  height            = 5.65,
  wing_area         = 61,
  empty_weight      = 14676,
  mtow              = 25543,
  service_ceiling   = 14100,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 4,

  -- Strate 2 : motorisation
  engine_name       = 'Mikulin AM-TKRD-01',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 32.372,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **140** : prototype de bombardier tactique à deux Mikulin AM-TKRD-01, sur la cellule du deuxième EF 131\n- **140-R** : version de reconnaissance tactique à deux Klimov VK-1, avec réservoirs en bout d''aile et tourelles à deux canons de 23 mm\n- **140-B/R** : bombardier de reconnaissance plus lourd, terminé mais jamais volé',
  variants_en       = E'- **140**: tactical bomber prototype with two Mikulin AM-TKRD-01 engines, built on the airframe of the second EF 131\n- **140-R**: tactical reconnaissance version with two Klimov VK-1 engines, wingtip tanks and turrets with two 23 mm cannon each\n- **140-B/R**: heavier reconnaissance bomber, completed but never flown',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/OKB-1_EF_140',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/OKB-1_140',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'CC0'
WHERE name = 'OKB-1 140';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'OKB-1 140';
