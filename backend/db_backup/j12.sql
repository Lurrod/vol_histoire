-- Nanchang J-12
--
-- Photo : Nanchang J-12.jpg
--   licence CC BY-SA 2.0 — allen watkin
--   https://commons.wikimedia.org/wiki/File:Nanchang_J-12.jpg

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
    'Nanchang J-12',
    'Nanchang J-12',
    'Nanchang J-12',
    'Nanchang J-12',
    'Un chasseur supersonique de 3,2 tonnes à vide, pensé pour décoller des routes de campagne',
    'A supersonic fighter weighing 3.2 tonnes empty, meant to take off from country roads',
    '/assets/airplanes/nanchang-j12.jpg',
    E'## Genèse\nEn 1969, l''armée de l''air chinoise commande un chasseur léger, bon marché et à décollage court pour remplacer le **MiG-19**. L''idée est celle d''une guérilla aérienne : un appareil simple à entretenir, produit vite et en grand nombre, capable de partir de pistes courtes, voire de routes de campagne. Deux projets répondent : un appareil de Shenyang alors désigné J-11 et le **Nanchang J-12**, dessiné par **Lu Xiaopeng** et construit par l''usine de Nanchang.\n\n## Conception\nLe J-12 est un petit monoplace à aile basse en flèche, fuselage tubulaire et entrée d''air frontale, au cône d''entrée réduit ou absent. Avec 3 172 kg à vide, c''est l''un des chasseurs à réaction les plus légers jamais construits. La première version vole avec un turboréacteur Wopen WP-6B sans postcombustion ; l''armement prévu se limite à deux canons de gros calibre dans les emplantures et trois points d''emport. Les performances décevantes conduisent à construire trois prototypes **J-12I**, aux gouvernes simplifiées, au fuselage allégé et profilé selon la loi des aires, à l''entrée d''air revue et au réacteur WP-6Z à postcombustion, avec la possibilité d''emporter deux missiles PL-2.\n\n## Essais\nLes essais en vol commencent le 26 décembre 1970. En 1977, les prototypes totalisent 61 heures de vol en 135 sorties lorsque le programme est abandonné : la puissance de feu et la poussée sont jugées insuffisantes, le **Chengdu J-7**, tiré du MiG-21F, offre de meilleures performances, et la doctrine de guérilla aérienne n''est plus jugée tenable. Les sources divergent sur le nombre d''exemplaires construits, entre cinq et huit, plus une cellule d''essais statiques.\n\n## Place dans l''histoire\nLe J-12 n''est jamais entré en service, pas plus que le Shenyang J-13 qui lui est apparenté. Dans les années 1990, Lu Xiaopeng propose encore de le rendre plus discret au radar et d''en tirer un chasseur embarqué pour la marine, sans être suivi. Il reste le témoin d''une doctrine propre à la Chine de la fin des années 1960 : opposer à l''adversaire la masse et la rusticité plutôt que la sophistication.',
    E'## Genesis\nIn 1969 the Chinese air force ordered a small, cheap fighter with short take-off capability to replace the **MiG-19**. The idea was aerial guerrilla warfare: an aircraft simple to maintain, quick to build in large numbers and able to fly from short strips or even country roads. Two designs were submitted, a Shenyang design then designated J-11 and the **Nanchang J-12**, designed by **Lu Xiaopeng** and built by the Nanchang factory.\n\n## Design\nThe J-12 was a small single-seater with low-set swept wings, a tubular fuselage and a nose intake with a small or absent shock cone. Weighing 3,172 kg empty, it is one of the lightest jet fighters ever built. The first version flew with a non-afterburning Wopen WP-6B turbojet; planned armament was limited to two large-calibre cannon in the wing roots and three hardpoints. Disappointing performance led to three **J-12I** prototypes, with simplified control surfaces, a lighter area-ruled fuselage, a revised intake and an afterburning WP-6Z, plus provision for two PL-2 missiles.\n\n## Testing\nFlight testing began on 26 December 1970. By 1977 the prototypes had logged 61 hours in 135 flights when the programme was abandoned: firepower and thrust were judged inadequate, the **Chengdu J-7**, derived from the MiG-21F, offered better performance, and the aerial guerrilla doctrine was no longer considered tenable. Sources differ on how many were built, between five and eight, plus a static test airframe.\n\n## Place in history\nThe J-12 never entered service, nor did the related Shenyang J-13. In the 1990s Lu Xiaopeng still proposed making it stealthier and turning it into a carrier fighter for the navy, without success. It remains a witness to a doctrine specific to late-1960s China: meeting the enemy with mass and ruggedness rather than sophistication.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    '1969-01-01',
    '1970-12-26',
    NULL,
    1472,
    1167,
    (SELECT id FROM manufacturer WHERE code = 'NAMC'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Nanchang J-12'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'Nanchang J-12'), (SELECT id FROM tech WHERE name = 'Réacteur WP-6'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Nanchang J-12'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.644,
  wingspan          = 7.192,
  height            = 3.706,
  wing_area         = 16.0,
  empty_weight      = 3172,
  mtow              = 5295,
  service_ceiling   = 16870,
  climb_rate        = 180,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Wopen WP-6B',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 24.52,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **J-12** : première version, réacteur WP-6B sans postcombustion, premier vol le 26 décembre 1970\n- **J-12I (J-12A)** : trois prototypes allégés, profilés selon la loi des aires, réacteur WP-6Z à postcombustion\n- **Shenyang J-13** : projet apparenté, lui non plus jamais entré en service\n- **Projets des années 1990** : version plus discrète au radar et chasseur embarqué, non retenus',
  variants_en       = E'- **J-12**: first version, non-afterburning WP-6B, first flight on 26 December 1970\n- **J-12I (J-12A)**: three lightened, area-ruled prototypes with an afterburning WP-6Z\n- **Shenyang J-13**: related project, which also never entered service\n- **1990s proposals**: stealthier version and carrier fighter, not adopted',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Nanchang_J-12',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'allen watkin',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Nanchang J-12';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Nanchang J-12';
