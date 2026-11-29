-- Tengden TB-001 Twin-Tailed Scorpion
--
-- Photo : 2025-02-28 PLA TB-001.jpg
--   licence CC BY 4.0 — Japan Ministry of Defense / Japan Air Self Defense Force
--   https://commons.wikimedia.org/wiki/File:2025-02-28_PLA_TB-001.jpg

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
    'Tengden TB-001',
    'Tengden TB-001',
    'Tengden TB-001 Twin-Tailed Scorpion',
    'Tengden TB-001 Twin-Tailed Scorpion',
    'Le drone de combat bipoutre d''un nouveau venu chinois, capable de tenir 35 heures avec une tonne de charge',
    'The twin-boom combat drone from a Chinese newcomer, able to stay up 35 hours with a tonne of payload',
    '/assets/airplanes/tengden-tb001.jpg',
    E'## Genèse\nLe **TB-001** est un drone de combat à moyenne altitude et longue endurance conçu par **Sichuan Tengden**. Dévoilé pour la première fois en septembre 2017, il entre en service dans l''Armée populaire de libération. Surnommé « scorpion à double queue » (*Twin-Tailed Scorpion*), il associe la surveillance de longue durée à la frappe, comme les **Wing Loong** de Chengdu.\n\n## Conception\nLe TB-001 adopte une formule bipoutre, comparée à celle du **P-38 Lightning**, avec une aile haute droite de grand allongement de 20 m d''envergure. Deux moteurs à pistons turbocompressés, placés sous l''aile de part et d''autre du fuselage central, entraînent chacun une hélice tripale. Pour 2 800 kg au décollage, il emporte jusqu''à 1 200 kg de charge utile et tient 35 heures avec une tonne à bord ; son rayon d''action atteint 6 000 km et son plafond 8 000 m. Quatre points d''emport reçoivent bombes guidées laser de 250 kg, bombes planantes FT-7, bombes guidées FT-9 et missiles air-sol AR-4, FT-8D ou FT-10, voire un missile de croisière AR-3. La liaison en vue directe porte à 280 km du poste de commandement, la liaison par satellite à 3 000 km.\n\n## Carrière opérationnelle\nEn août 2021, la Force maritime d''autodéfense japonaise repère à deux reprises un TB-001 au-dessus de la mer de Chine orientale : la première fois seul, la seconde franchissant le détroit de Miyako aux côtés de deux avions **Shaanxi Y-9**. Les sources divergent sur ses utilisateurs : certaines ajoutent le Maroc à la Chine, d''autres ne citent que l''Armée populaire de libération.\n\n## Place dans l''histoire\nEn 2020, Tengden dévoile le **TB-001A**, doté d''un troisième moteur dans la queue et mis au point en moins de six mois : sa masse au décollage passe à 3 200 kg, sa charge utile à 1 500 kg, son plafond à 9 500 m, et il décolle en 500 m. Son endurance maximale reste de 35 heures, comme celle du modèle de base, mais l''ajout d''un troisième moteur, greffé en quelques mois, montre la souplesse de la cellule.',
    E'## Genesis\nThe **TB-001** is a medium-altitude, long-endurance combat drone designed by **Sichuan Tengden**. First unveiled in September 2017, it entered service with the People''s Liberation Army. Nicknamed the "Twin-Tailed Scorpion", it combines long-duration surveillance with strike, like Chengdu''s **Wing Loong** family.\n\n## Design\nThe TB-001 uses a twin-boom layout, compared with that of the **P-38 Lightning**, with a straight, high-mounted, high-aspect-ratio wing spanning 20 m. Two turbocharged piston engines, mounted under the wing on either side of the central fuselage, each drive a three-bladed propeller. For a take-off weight of 2,800 kg it carries up to 1,200 kg of payload and can stay aloft for 35 hours with a tonne on board; its range reaches 6,000 km and its ceiling 8,000 m. Four hardpoints take 250 kg laser-guided bombs, FT-7 glide bombs, FT-9 guided bombs and AR-4, FT-8D or FT-10 air-to-surface missiles, or even an AR-3 cruise missile. The line-of-sight link reaches 280 km from the ground station, the satellite link 3,000 km.\n\n## Operational career\nIn August 2021 the Japan Maritime Self-Defense Force spotted a TB-001 twice over the East China Sea: the first time alone, the second crossing the Miyako Strait alongside two **Shaanxi Y-9** aircraft. Sources differ on its users: some add Morocco to China, others list only the People''s Liberation Army.\n\n## Place in history\nIn 2020 Tengden unveiled the **TB-001A**, fitted with a third engine in the tail and developed in less than six months: take-off weight rose to 3,200 kg, payload to 1,500 kg and ceiling to 9,500 m, and it takes off in 500 m. Its maximum endurance remains 35 hours, as on the base model, but the third engine, grafted on within months, shows the flexibility of the airframe.',
    (SELECT id FROM countries WHERE code = 'CHN'),
    NULL,
    NULL,
    NULL,
    NULL,
    6000,
    (SELECT id FROM manufacturer WHERE code = 'TDN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Tengden TB-001'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Tengden TB-001'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'Tengden TB-001'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10,
  wingspan          = 20,
  height            = 3.3,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2800,
  service_ceiling   = 8000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = 2,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **TB-001** : version de base bimoteur, dévoilée en septembre 2017, 2 800 kg au décollage\n- **TB-001A** : troisième moteur dans la queue, 3 200 kg au décollage, 1 500 kg de charge utile, plafond de 9 500 m, dévoilée en 2020\n- **Armement** : quatre points d''emport pour bombes guidées FT-7 et FT-9, missiles AR-4, FT-8D, FT-10 et AR-3\n- **Liaisons** : 280 km en vue directe, 3 000 km par satellite',
  variants_en       = E'- **TB-001**: twin-engine base version, unveiled in September 2017, 2,800 kg take-off weight\n- **TB-001A**: third engine in the tail, 3,200 kg take-off weight, 1,500 kg payload, 9,500 m ceiling, unveiled in 2020\n- **Armament**: four hardpoints for FT-7 and FT-9 guided bombs and AR-4, FT-8D, FT-10 and AR-3 missiles\n- **Data links**: 280 km line of sight, 3,000 km via satellite',

  -- Strate 4 : qualitatif
  nickname          = 'Twin-Tailed Scorpion',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Tengden_TB-001',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Tengden_TB-001',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Japan Ministry of Defense / Japan Air Self-Defense Force',
  image_licence     = 'CC BY 4.0'
WHERE name = 'Tengden TB-001';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Tengden TB-001';
