-- ZALA Kub-BLA
--
-- Photo : KUB-E loitering munition at IDEX 2023.jpg
--   licence CC BY-SA 4.0 — Mztourist
--   https://commons.wikimedia.org/wiki/File:KUB-E_loitering_munition_at_IDEX_2023.jpg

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
    'ZALA Kub-BLA',
    'ZALA Kub-BLA',
    'ZALA Kub-BLA',
    'ZALA Kub-BLA',
    'Munition rôdeuse russe en aile volante, lancée à la catapulte et transportable dans un sac à dos',
    'Russian flying-wing loitering munition, catapult-launched and carried in a backpack',
    '/assets/airplanes/zala-kub-bla.jpg',
    E'## Genèse\nLe **Kub-BLA** (en russe, *kub* signifie « cube » et BLA « véhicule aérien sans pilote ») est une munition rôdeuse développée par **ZALA Aero**, société du groupe **Kalachnikov**. Kalachnikov la présente pour la première fois au salon IDEX 2019, à Abou Dabi. Sa conception aurait été inspirée par la guerre civile syrienne, où l''État islamique avait employé des drones artisanaux contre la base aérienne russe de Hmeimim.\n\n## Conception\nLe Kub-BLA est une aile volante propulsée par une hélice bipale et un moteur électrique, lancée à la catapulte. Il se guide sur des coordonnées saisies à la main ou sur l''image d''une caméra placée dans le nez, qui sert aussi pour la phase finale. Après le lancement, il peut rôder, repérer une cible puis plonger dessus, ce qui permet de frapper le toit de la tourelle ou le haut du châssis d''un char, là où le blindage est le plus mince. Il mesure 1,21 m d''envergure pour 0,95 m de long, emporte 3 kg de charge utile, vole à 80-130 km/h pendant 30 minutes environ et se transporte dans une mallette ou un sac à dos. Le fabricant annonce un emploi en essaim, jamais démontré en public.\n\n## Carrière opérationnelle\nLe Kub-BLA aurait été employé contre des cibles du gouvernorat d''Idlib pendant la guerre civile syrienne ; il l''est ensuite lors de l''invasion russe de l''Ukraine : son premier emploi y est signalé le 12 mars 2022 à Kiev, et en mai 2022 le ministère russe de la Défense diffuse la vidéo d''une attaque contre un obusier américain M777. Un décompte indépendant (*Lostarmour*) recense au moins 44 emplois documentés à la fin de décembre 2023, date à laquelle une version à charge militaire plus puissante commence à être livrée. L''autorisation d''exportation est délivrée en janvier 2022 ; l''Érythrée annonce recevoir ses premiers exemplaires en mai 2022.\n\n## Place dans l''histoire\nLa famille s''élargit ensuite. Le **Kub-2E**, présenté à l''IDEX 2025, abandonne l''aile volante pour une formule voisine de celle du Switchblade américain, en deux versions : une très légère contre les personnes et véhicules non protégés, une plus grosse contre des cibles plus variées. Le **Kub-10ME**, présenté en février 2026, est donné comme la première munition guidée tactique russe de plus de 100 km de portée. En décembre 2025, ZALA affirme avoir obtenu des licences d''exportation pour les Kub-2 et Kub-10 et conclu de gros contrats, exécutés en mars 2026.',
    E'## Genesis\nThe **Kub-BLA** (in Russian, *kub* means ''cube'' and BLA ''unmanned aerial vehicle'') is a loitering munition developed by **ZALA Aero**, a company of the **Kalashnikov** group. Kalashnikov first showed it at the IDEX 2019 exhibition in Abu Dhabi. Its design is said to have been inspired by the Syrian civil war, in which the Islamic State had used improvised drones against the Russian Hmeimim air base.\n\n## Design\nThe Kub-BLA is a flying wing driven by a two-bladed propeller and an electric motor, launched by catapult. It is guided on coordinates entered by hand or on the image from a camera in the nose, which is also used for the final phase. After launch it can loiter, spot a target and then dive on it, which lets it hit the roof of a tank turret or the top of its hull, where the armour is thinnest. It measures 1.21 m in span and 0.95 m in length, carries a 3 kg payload, flies at 80-130 km/h for about 30 minutes and can be carried in a case or a backpack. The maker advertises use in swarms, never demonstrated in public.\n\n## Operational career\nThe Kub-BLA was reportedly used against targets in Idlib Governorate during the Syrian civil war, then in the Russian invasion of Ukraine: its first use there is reported on 12 March 2022 in Kyiv, and in May 2022 the Russian Ministry of Defence released footage of an attack on an American M777 howitzer. An independent count (*Lostarmour*) lists at least 44 documented uses by the end of December 2023, when a version with a more powerful warhead began to be delivered. The export licence was granted in January 2022; Eritrea announced it was receiving its first examples in May 2022.\n\n## Place in history\nThe family then widened. The **Kub-2E**, shown at IDEX 2025, drops the flying wing for a layout close to that of the American Switchblade, in two versions: a very light one against people and unprotected vehicles, and a larger one against a wider range of targets. The **Kub-10ME**, shown in February 2026, is described as the first Russian tactical guided munition with a range of over 100 km. In December 2025 ZALA said it had obtained export licences for the Kub-2 and Kub-10 and concluded large contracts, executed in March 2026.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    NULL,
    NULL,
    130,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ZALA'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA Kub-BLA'), (SELECT id FROM tech WHERE name = 'Aile volante'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA Kub-BLA'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'ZALA Kub-BLA'), (SELECT id FROM wars WHERE name = 'Guerre civile syrienne')),
((SELECT id FROM airplanes WHERE name = 'ZALA Kub-BLA'), (SELECT id FROM wars WHERE name = 'Invasion russe de l''Ukraine'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 0.95,
  wingspan          = 1.21,
  height            = 0.165,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 40,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique à hélice bipale',
  engine_count      = 1,
  engine_type       = 'Moteur électrique',
  engine_type_en    = 'Electric motor',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Kub-BLA (Kub-E à l''export)** : aile volante lancée à la catapulte, 3 kg de charge utile\n- **Version à charge plus puissante** : livrée à partir de la fin de décembre 2023\n- **Kub-2E** : présenté à l''IDEX 2025, formule différente de l''aile volante, en deux versions\n- **Kub-10ME** : présenté en février 2026, portée annoncée de plus de 100 km',
  variants_en       = E'- **Kub-BLA (Kub-E for export)**: catapult-launched flying wing, 3 kg payload\n- **More powerful warhead version**: delivered from the end of December 2023\n- **Kub-2E**: shown at IDEX 2025, a layout different from the flying wing, in two versions\n- **Kub-10ME**: shown in February 2026, range announced at over 100 km',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/ZALA_Koub-BLA',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/ZALA_Kub-BLA',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Mztourist',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'ZALA Kub-BLA';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'ZALA Kub-BLA';
