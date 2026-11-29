-- Lockheed Martin Stalker (XE, VXE)
--
-- Photo : 22nd MEU (SOC) - XVE30 Stalker Takes Flight (9106174).jpg
--   licence Public domain — U.S. Marine Corps photo by Lance Cpl. Kyle Baskin
--   https://commons.wikimedia.org/wiki/File:22nd_MEU_(SOC)_-_XVE30_Stalker_Takes_Flight_(9106174).jpg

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
    'Lockheed Martin Stalker',
    'Lockheed Martin Stalker',
    'Lockheed Martin Stalker (XE, VXE)',
    'Lockheed Martin Stalker (XE, VXE)',
    'Mini-drone silencieux des forces spéciales, prolongé par la pile à combustible et rechargé par laser',
    'Silent special forces mini-drone, stretched by a fuel cell and recharged by laser',
    '/assets/airplanes/lm-stalker.jpg',
    E'## Genèse\nLe Stalker est créé en 2006 par l''équipe des **Skunk Works** de **Lockheed Martin** qui avait déjà conçu le Desert Hawk. Ce petit drone de renseignement, de surveillance et d''acquisition d''objectifs, conçu et construit par Edge Autonomy, est vendu à un client jamais nommé, vraisemblablement le commandement des opérations spéciales américain, le **SOCOM**. Ses utilisateurs ne demandent pas de changer la cellule, seulement de voler plus longtemps : toute son histoire est celle de cette endurance.\n\n## Conception\nLancé à la main et posé sur le ventre, le Stalker pèse moins de 8 kg pour 3 m d''envergure. Son moteur électrique silencieux entraîne une hélice bipale ; sa caméra amovible existe en modules jour, bas niveau de lumière et infrarouge, et peut céder la place à des charges largables. Sur batterie, il tient deux heures. Le laboratoire de recherche de l''US Army (ARL) lui fournit une **pile à combustible** tubulaire à oxyde solide de 245 W alimentée au propane, conçue pour supporter écarts de température, vibrations et chocs : l''endurance passe à huit heures, puis à 13 heures en août 2013 avec le **Stalker XE** et son réservoir de 3,2 litres au lieu de 2,2.\n\n## Carrière opérationnelle\nEn **Afghanistan**, les forces spéciales de l''Army et des Marines l''emploient pour détecter les engins explosifs improvisés, en le lançant deux à trois fois par jour ; la version à pile à combustible y effectue plus de 80 missions. En juillet 2012, un Stalker vole plus de 48 heures en soufflerie, alimenté par un laser au sol ; le mois suivant, Lockheed et LaserMotive le rechargent en vol, en plein air, jusqu''à 600 m de distance. Le 18 février 2022, un **Stalker VXE** établit un record du monde de durée dans sa catégorie : 39 heures, 17 minutes et 7 secondes au-dessus du Santa Margarita Ranch, en Californie.\n\n## Place dans l''histoire\nLe Stalker a servi de banc d''essai à l''énergie embarquée des petits drones : en 2018, l''ARL fait développer une pile de 350 W, 40 % plus puissante dans le même volume, qui aboutit à un produit commercial. Sa version VXE30, exposée au Royal International Air Tattoo en 2023, vole encore en juin 2025 à Camp Lejeune avec la 22e unité expéditionnaire des Marines.',
    E'## Genesis\nThe Stalker was created in 2006 by the **Lockheed Martin** **Skunk Works** team that had already designed the Desert Hawk. This small intelligence, surveillance and target acquisition drone, designed and built by Edge Autonomy, was sold to a customer never named, presumably US Special Operations Command, **SOCOM**. Its users asked for no changes to the airframe, only for longer flights: its whole history is one of endurance.\n\n## Design\nHand-launched and belly-landed, the Stalker weighs under 8 kg with a 3 m span. Its quiet electric motor drives a two-bladed propeller; its detachable camera comes in daylight, low-light and infrared modules and can be swapped for droppable payloads. On battery it flies for two hours. The US Army Research Laboratory (ARL) gave it a 245 W propane-fuelled tubular solid oxide **fuel cell**, built to cope with temperature extremes, vibration and impacts: endurance rose to eight hours, then to 13 hours in August 2013 with the **Stalker XE** and its 3.2-litre tank instead of 2.2.\n\n## Operational career\nIn **Afghanistan** Army and Marine special forces used it to detect improvised explosive devices, launching it two or three times a day; the fuel-cell version flew more than 80 missions there. In July 2012 a Stalker flew for more than 48 hours in a wind tunnel, powered by a ground-based laser; the following month Lockheed and LaserMotive recharged it in flight outdoors at ranges up to 600 m. On 18 February 2022 a **Stalker VXE** set a world endurance record for its class: 39 hours, 17 minutes and 7 seconds over Santa Margarita Ranch, California.\n\n## Place in history\nThe Stalker served as a test bed for on-board power in small drones: in 2018 ARL had a 350 W fuel cell developed, 40% more powerful in the same package, which led to a commercial product. Its VXE30 version, displayed at the Royal International Air Tattoo in 2023, was still flying in June 2025 at Camp Lejeune with the 22nd Marine Expeditionary Unit.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2006-01-01',
    '2006-01-01',
    80,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'LM'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin Stalker'), (SELECT id FROM tech WHERE name = 'Pile à combustible'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin Stalker'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed Martin Stalker'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 3.0,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 6.6,
  mtow              = 7.9,
  service_ceiling   = 4600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique Hush Drive',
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
  variants          = E'- **Stalker** : version d''origine de 2006, sur batterie, deux heures d''endurance\n- **Stalker à pile à combustible** : pile à oxyde solide de 245 W au propane, huit heures d''endurance, plus de 80 missions en Afghanistan\n- **Stalker XE** : réservoir de propane porté à 3,2 litres, 13 heures d''endurance (août 2013)\n- **Stalker VXE** : record du monde de durée de sa catégorie, 39 h 17 min le 18 février 2022\n- **Stalker VXE30** : version exposée au Royal International Air Tattoo en 2023',
  variants_en       = E'- **Stalker**: original 2006 version, battery-powered, two hours'' endurance\n- **Fuel-cell Stalker**: 245 W propane solid oxide fuel cell, eight hours'' endurance, over 80 missions in Afghanistan\n- **Stalker XE**: propane tank enlarged to 3.2 litres, 13 hours'' endurance (August 2013)\n- **Stalker VXE**: class world endurance record, 39 h 17 min on 18 February 2022\n- **Stalker VXE30**: version displayed at the Royal International Air Tattoo in 2023',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_Martin_Stalker',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_Martin_Stalker',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Lance Cpl. Kyle Baskin, U.S. Marine Corps',
  image_licence     = 'Public domain'
WHERE name = 'Lockheed Martin Stalker';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed Martin Stalker';
