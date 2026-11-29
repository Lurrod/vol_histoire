-- Yakovlev Yak-12
--
-- Photo : Busy weekend in Turbia (2) (4956636917) (2).jpg
--   licence CC BY 2.0 — Krzysztof Dobrzański from Stalowa Wola, Poland
--   https://commons.wikimedia.org/wiki/File:Busy_weekend_in_Turbia_(2)_(4956636917)_(2).jpg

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
    'Yak-12',
    'Yak-12',
    'Yakovlev Yak-12',
    'Yakovlev Yak-12',
    'Avion de liaison à aile haute conçu pour remplacer le Po-2, construit à près de 5 000 exemplaires',
    'High-wing liaison aircraft designed to replace the Po-2, built in nearly 5,000 examples',
    '/assets/airplanes/yakovlev-yak12.jpg',
    E'## Genèse\nEn 1944, l''armée de l''air soviétique réclame un nouvel avion de liaison et d''usage général pour remplacer le biplan **Po-2**, dépassé ; l''aviation civile attend de son côté un successeur à l''AIR-6 de 1934. L''équipe d''**Alexandre Yakovlev** répond d''abord avec le **Yak-10**, un quadriplace à aile haute construit en janvier 1945 et produit à 40 exemplaires avec un moteur en étoile M-11M de 145 ch. En 1947, Yakovlev le remplace par un appareil nouveau : moteur M-11FR de 160 ch, aile et train redessinés, fuselage retouché à la queue abaissée. C''est le Yak-12, qui vole pour la première fois la même année.\n\n## Conception\nLe Yak-12 est un monoplan à aile haute haubanée et train classique fixe, muni de volets et de becs de bord d''attaque, avec deux réservoirs de 225 litres dans l''aile. La première version, de construction mixte, n''emporte qu''un ou deux passagers ; 788 exemplaires en sont construits, dont des avions d''observation militaire, d''évacuation sanitaire, d''épandage agricole et des hydravions. Le Yak-12R de 1952 devient entièrement métallique et reçoit l''**Ivchenko AI-14R** de 260 ch : c''est la version la plus courte au décollage, 52 m de roulage. Le Yak-12M de 1955, allongé et doté d''une dérive plus longue et galbée, emporte un pilote et trois passagers et devient la version la plus nombreuse ; le Yak-12A de 1957 affine le fuselage et l''aile, munie de becs automatiques.\n\n## Carrière opérationnelle\nLe Yak-12 entre en service dans l''armée de l''air soviétique comme avion de liaison et d''observation d''artillerie, avant de gagner les aéroclubs du DOSAAF pour le transport, l''école de pilotage, le parachutisme et le remorquage de planeurs. L''URSS en construit 3 801. La Pologne le fabrique sous licence à Okęcie à partir de 1956, avec 1 054 Jak-12M et 137 Jak-12A destinés surtout à l''URSS, et la Chine en tire le Shenyang Type 5. L''armée de l''air polonaise en utilise environ 90 à partir de 1951 pour la liaison et la patrouille, jusqu''aux années 1980 ; la Bulgarie, la Hongrie, la Mongolie et la Yougoslavie en arment aussi leurs forces.\n\n## Place dans l''histoire\nBaptisé *Creek* par l''OTAN, le Yak-12 a été l''avion à tout faire du bloc de l''Est : près de 5 000 exemplaires hors de Chine, militaires puis civils, ambulanciers, agricoles ou remorqueurs. Il a aussi donné naissance au **PZL-101 Gawron** polonais, développé à partir du Jak-12M en 1958. En 2006, quelques Yak-12, surtout des Yak-12A, volaient encore dans l''aviation civile.',
    E'## Genesis\nIn 1944 the Soviet Air Force called for a new liaison and utility aircraft to replace the obsolete **Po-2** biplane; civil aviation, for its part, needed a successor to the AIR-6 of 1934. **Alexander Yakovlev**''s team first answered with the **Yak-10**, a four-seat high-wing aircraft built in January 1945 and produced in a series of 40 with a 145 hp M-11M radial. In 1947 Yakovlev replaced it with a new design: a 160 hp M-11FR engine, a new wing and undercarriage, and a revised fuselage with a lower tail. This was the Yak-12, which first flew the same year.\n\n## Design\nThe Yak-12 is a braced high-wing monoplane with fixed tailwheel landing gear, flaps and leading-edge slats, and two 225-litre tanks in the wing. The first version, of mixed construction, carried only one or two passengers; 788 were built, including military observation aircraft, air ambulances, agricultural aircraft and floatplanes. The Yak-12R of 1952 became all-metal and received the 260 hp **Ivchenko AI-14R**: it had the shortest take-off of the family, a 52 m run. The Yak-12M of 1955, lengthened and fitted with a longer, curved fin, carried a pilot and three passengers and became the most numerous version; the Yak-12A of 1957 refined the fuselage and the wing, now with automatic slats.\n\n## Operational career\nThe Yak-12 entered service with the Soviet Air Force as a liaison and artillery observation aircraft, before reaching the DOSAAF aero clubs for transport, pilot training, parachute training and glider towing. The Soviet Union built 3,801. Poland built it under licence at Okęcie from 1956, with 1,054 Jak-12Ms and 137 Jak-12As intended mostly for the Soviet Union, and China derived the Shenyang Type 5 from it. The Polish Air Force used about 90 from 1951 for liaison and patrol, until the 1980s; Bulgaria, Hungary, Mongolia and Yugoslavia also equipped their forces with it.\n\n## Place in history\nGiven the NATO name *Creek*, the Yak-12 was the Eastern bloc''s all-rounder: nearly 5,000 built outside China, military then civil, air ambulances, crop sprayers or glider tugs. It also gave rise to the Polish **PZL-101 Gawron**, developed from the Jak-12M in 1958. In 2006 a few Yak-12s, mostly Yak-12As, were still flying in civil aviation.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1944-01-01',
    '1947-01-01',
    '1947-01-01',
    182,
    765,
    (SELECT id FROM manufacturer WHERE code = 'YAK'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Yak-12'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Yak-12'), (SELECT id FROM tech WHERE name = 'Hypersustentation ADAC'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Yak-12'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'Yak-12'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.0,
  wingspan          = NULL,
  height            = 3.12,
  wing_area         = 23.8,
  empty_weight      = 1026,
  mtow              = 1450,
  service_ceiling   = 4160,
  climb_rate        = 4.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Ivchenko AI-14R (260 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1947,
  production_end    = NULL,
  units_built       = 4992,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 7,
  variants          = E'- **Yak-12** : version de base de construction mixte à moteur M-11FR, 788 exemplaires dont les Yak-12S sanitaires, Yak-12SKh agricoles et Yak-12GR sur flotteurs\n- **Yak-12R** : construction entièrement métallique et moteur AI-14R, produit à partir de 1952\n- **Yak-12M** : fuselage allongé, structure renforcée et dérive allongée et galbée, version la plus nombreuse à partir de 1955 ; 1 054 Jak-12M construits en Pologne\n- **Yak-12A** : fuselage affiné, ailes à extrémités trapézoïdales et becs automatiques, à partir de 1957 ; 137 construits en Pologne\n- **Shenyang Type 5** : production sous licence en Chine\n- **PZL-101 Gawron** : dérivé polonais du Jak-12M, développé à partir de 1958',
  variants_en       = E'- **Yak-12**: basic mixed-construction version with the M-11FR engine, 788 built including Yak-12S ambulances, Yak-12SKh crop sprayers and Yak-12GR floatplanes\n- **Yak-12R**: all-metal construction and AI-14R engine, built from 1952\n- **Yak-12M**: lengthened fuselage, strengthened structure and longer, curved fin, the most numerous version from 1955; 1,054 Jak-12Ms built in Poland\n- **Yak-12A**: slimmer fuselage, wings with trapezoidal tips and automatic slats, from 1957; 137 built in Poland\n- **Shenyang Type 5**: licence production in China\n- **PZL-101 Gawron**: Polish development of the Jak-12M, from 1958',

  -- Strate 4 : qualitatif
  nickname          = 'Creek',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Yakovlev_Yak-12',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Yakovlev_Yak-12',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Krzysztof Dobrzański',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Yak-12';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Yak-12';
