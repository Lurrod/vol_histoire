-- SpektreWorks LUCAS
--
-- Photo : LUCAS the American reverse-engineered version of the Shahed-136 one-way attack drone.jpg
--   licence Public domain — Cpl. Kayla Mc Guire
--   https://commons.wikimedia.org/wiki/File:LUCAS_the_American_reverse-engineered_version_of_the_Shahed-136_one-way_attack_drone.jpg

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
    'SpektreWorks LUCAS',
    'SpektreWorks LUCAS',
    'SpektreWorks LUCAS',
    'SpektreWorks LUCAS',
    'Drone d''attaque à sens unique américain à bas coût, copie du Shahed 136 iranien',
    'Low-cost American one-way attack drone, reverse-engineered from the Iranian Shahed 136',
    '/assets/airplanes/spektreworks-lucas.jpg',
    E'## Genèse\nLe **LUCAS** (*Low-cost Uncrewed Combat Attack System*, système d''attaque sans équipage à bas coût) est un drone d''attaque à sens unique, parfois appelé drone kamikaze, mis au point pour les forces armées des États-Unis par l''entreprise **SpektreWorks**. Il découle d''une série de décisions : les leçons tirées des conflits où les drones de type **Shahed** ont servi en masse, dont l''emploi par la Russie en Ukraine, ont poussé Washington à accélérer ses armes autonomes, avec le programme **Replicator** en 2023, puis une initiative de « domination par les drones » en juillet 2025. Cette initiative visait à doter les unités de drones d''attaque à sens unique d''ici la fin de 2026.\n\n## Conception\nSa conception repose sur la rétro-ingénierie d''un **Shahed 136** iranien, capturé « quelques années » avant 2025. SpektreWorks, société d''Arizona fondée en 2018, avait déjà produit le FLM-136, une cible d''entraînement inspirée du Shahed ; le LUCAS en est l''évolution, dévoilé en juillet 2025 lors d''un point de presse au Pentagone et essayé au champ de tir de Yuma. Il ressemble au drone iranien, mais en un peu plus petit : environ 3,0 m de long pour 2,4 m d''envergure. Il navigue de façon autonome, avec un rayon d''environ 800 km, et des analystes pensent qu''il pourrait s''appuyer sur Starshield, version militaire de Starlink. Son prix, d''environ 35 000 dollars l''unité d''après le commandement central américain (CENTCOM), s''oppose aux 2,5 millions d''un missile de croisière Tomahawk.\n\n## Carrière opérationnelle\nLe CENTCOM annonce le 3 décembre 2025 le déploiement d''un premier escadron au Moyen-Orient, au sein de la **Task Force Scorpion Strike**, rattachée au commandement des opérations spéciales de la zone. Le 16 décembre 2025, le navire de combat littoral **USS Santa Barbara** (LCS 32) lance un LUCAS en mer pour la première fois, dans le golfe Persique. Selon des chercheurs en sources ouvertes, le drone aurait servi pour la première fois le 3 janvier 2026, lors de l''opération Absolute Resolve contre les forces vénézuéliennes, en essaim avec des missiles pour saturer les défenses aériennes. Son premier emploi officiellement confirmé date du 28 février 2026 contre des cibles iraniennes ; le 5 mars, l''amiral Brad Cooper, chef du CENTCOM, le qualifie d''« indispensable » sans préciser ses cibles. L''Iran affirme en avoir abattu un à la mi-juillet 2026 près de Bandar Abbas.\n\n## Place dans l''histoire\nLe LUCAS marque le moment où les États-Unis adoptent, pour une fraction du prix d''un missile, la logique de masse que l''Iran avait popularisée avec le Shahed 136. Il reste récent : le texte disponible ne donne ni sa motorisation, ni ses masses, ni son nombre d''exemplaires, et la date de son premier vol n''est pas connue.',
    E'## Genesis\nThe **LUCAS** (Low-cost Uncrewed Combat Attack System) is a one-way attack drone, also called a kamikaze drone, developed for the United States Armed Forces by the contractor **SpektreWorks**. It follows from lessons drawn from conflicts where **Shahed**-type drones were used in numbers, including their extensive use by Russia in Ukraine. These pushed Washington to speed up its autonomous weapons, with the **Replicator** programme in 2023 and then a "drone dominance" initiative in July 2025, which aimed to equip units with one-way attack drones by the end of 2026.\n\n## Design\nIts design rests on the reverse engineering of an Iranian **Shahed 136**, captured "a few years" before 2025. SpektreWorks, an Arizona company founded in 2018, had already built the FLM-136, a Shahed-inspired training target; the LUCAS evolved from it, was unveiled at a Pentagon briefing in July 2025 and tested at Yuma Proving Ground. It resembles the Iranian drone but is slightly smaller, about 3.0 m long with a wingspan of about 2.4 m. It navigates autonomously with a range of about 800 km, and analysts think it may rely on Starshield, the military version of Starlink. Its cost of about $35,000 a unit, according to US Central Command (CENTCOM), contrasts with the $2.5 million of a Tomahawk cruise missile.\n\n## Operational career\nCENTCOM announced on 3 December 2025 the deployment of a first squadron to the Middle East within **Task Force Scorpion Strike**, part of Special Operations Command Central. On 16 December 2025 the littoral combat ship **USS Santa Barbara** (LCS 32) launched a LUCAS at sea for the first time, in the Persian Gulf. According to open-source researchers, the drone was first used on 3 January 2026 during Operation Absolute Resolve against Venezuelan forces, swarming alongside missiles to overwhelm air defences. Its first officially confirmed use was on 28 February 2026 against Iranian targets; on 5 March the CENTCOM commander, Admiral Brad Cooper, called it "indispensable" without saying what it was targeting. Iran claims to have shot one down in mid-July 2026 near Bandar Abbas.\n\n## Place in history\nThe LUCAS marks the point at which the United States adopted, for a fraction of the price of a missile, the mass-production logic that Iran had popularised with the Shahed 136. It remains recent: the available text gives neither its engine nor its weights nor the number built, and the date of its first flight is not known.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    '2025-12-01',
    NULL,
    800,
    (SELECT id FROM manufacturer WHERE code = 'SPKW'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En service',
    'In service'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SpektreWorks LUCAS'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.0,
  wingspan          = 2.4,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = NULL,
  engine_count      = NULL,
  engine_type       = NULL,
  engine_type_en    = NULL,
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = 35000,
  unit_cost_year    = 2025,
  operators_count   = NULL,
  variants          = NULL,
  variants_en       = NULL,

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Low-cost_Uncrewed_Combat_Attack_System',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Cpl. Kayla Mc Guire',
  image_licence     = 'Public domain'
WHERE name = 'SpektreWorks LUCAS';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SpektreWorks LUCAS';
