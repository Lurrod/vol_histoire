-- Supermarine Type 381 Seagull
--
-- Photo : Supermarine Seagull.jpg
--   licence Public domain — British official photographer
--   https://commons.wikimedia.org/wiki/File:Supermarine_Seagull.jpg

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
    'Supermarine Seagull',
    'Supermarine Seagull',
    'Supermarine Type 381 Seagull',
    'Supermarine Type 381 Seagull',
    'Dernier hydravion de Supermarine, amphibie de sauvetage à aile pivotante jamais mis en service',
    'Supermarine''s last flying boat, a rescue amphibian with a pivoting wing that never entered service',
    '/assets/airplanes/supermarine-seagull.jpg',
    E'## Genèse\nEn octobre 1940, l''Air Ministry publie la spécification S.12/40 : **Supermarine** et Fairey doivent proposer un amphibie lancé par catapulte, pour la reconnaissance et le réglage de tir, destiné à remplacer le **Walrus** et le **Sea Otter**. Trois prototypes sont commandés en mars 1943, mais les retards s''accumulent : déménagement du bureau d''études après le bombardement de Woolston, longs essais en soufflerie, passage du Merlin au **Griffon**, plus puissant. En 1944, le besoin change : la spécification S.14/44 en fait un appareil de sauvetage en mer basé à terre, ce qui supprime la tourelle quadruple prévue.\n\n## Conception\nLe **Seagull** est un monoplan tout métal à aile parasol, fixée sur un pylône qui abrite aussi les radiateurs et, à l''arrière, un poste d''observateur. Son Griffon unique entraîne deux hélices contrarotatives. L''aile, dotée de becs sur toute l''envergure et de volets à fente, peut se replier pour le stockage à bord et surtout **pivoter autour de son longeron avant** : l''incidence variable réduit la vitesse de décrochage et permet une voilure plus petite. Le train, amovible, fait gagner 180 kg quand l''appareil sert d''hydravion pur ; une crosse d''appontage et des points d''attache pour fusées de décollage complètent l''ensemble. L''équipage compte trois personnes, plus sept rescapés au maximum.\n\n## Essais\nLe premier prototype, **PA143**, décolle de Southampton Water le 14 juillet 1948 aux mains de Mike Lithgow ; un essai révèle une instabilité en lacet, d''où une troisième dérive centrale. Le second, **PA147**, vole en septembre 1949 et sert aux essais d''appontage sur le **HMS Ark Royal**, où il transporte cinq passagers. Lithgow le fait voler à 56 km/h seulement ; en juillet 1950, Les Colquhoun établit avec un Seagull le record de vitesse des amphibies sur 100 km, à 389,3 km/h.\n\n## Place dans l''histoire\nAu début des années 1950, les hélicoptères prennent la relève du sauvetage en mer. En 1952, les deux prototypes et le troisième appareil, inachevé, sont mis à la ferraille sans que la Royal Navy ait adopté le type. Le Seagull est le dernier hydravion construit par Supermarine.',
    E'## Genesis\nIn October 1940 the Air Ministry issued Specification S.12/40: **Supermarine** and Fairey were to propose a catapult-launched amphibian for reconnaissance and gunnery spotting, to replace the **Walrus** and the **Sea Otter**. Three prototypes were ordered in March 1943, but delays piled up: the design office had to move after the bombing of Woolston, wind-tunnel testing was extensive, and the Merlin gave way to the more powerful **Griffon**. In 1944 the requirement changed: Specification S.14/44 made it a land-based air-sea rescue aircraft, which removed the planned four-gun turret.\n\n## Design\nThe **Seagull** is an all-metal parasol-wing monoplane, carried on a pylon that also houses the radiators and, at the rear, an observer''s position. Its single Griffon drives contra-rotating propellers. The wing, fitted with full-span slats and slotted flaps, can fold for shipboard stowage and, above all, **pivot about its front spar**: the variable incidence lowers the stalling speed and allows a smaller wing. The removable undercarriage saves 180 kg when the aircraft serves as a pure flying boat; an arrester hook and mounting points for take-off rockets complete the package. The crew numbers three, plus up to seven survivors.\n\n## Testing\nThe first prototype, **PA143**, took off from Southampton Water on 14 July 1948 with Mike Lithgow at the controls; testing revealed a yaw instability, hence a third, central fin. The second, **PA147**, flew in September 1949 and was used for carrier trials aboard **HMS Ark Royal**, where it carried five passengers. Lithgow flew it at only 56 km/h; in July 1950 Les Colquhoun set the amphibian speed record over 100 km in a Seagull, at 389.3 km/h.\n\n## Place in history\nIn the early 1950s helicopters took over sea rescue. In 1952 the two prototypes and the third, uncompleted airframe were scrapped without the Royal Navy having adopted the type. The Seagull was the last flying boat built by Supermarine.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1940-10-01',
    '1948-07-14',
    NULL,
    420,
    1408,
    (SELECT id FROM manufacturer WHERE code = 'SUP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Seagull'), (SELECT id FROM tech WHERE name = 'Aile à incidence variable'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Supermarine Seagull'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.45,
  wingspan          = 16.0,
  height            = 4.84,
  wing_area         = 40.1,
  empty_weight      = 4767,
  mtow              = 6577,
  service_ceiling   = 7224,
  climb_rate        = 7.3,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Griffon 29 (1 815 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Seagull ASR.1 PA143** : premier prototype, vol du 14 juillet 1948\n- **Seagull ASR.1 PA147** : second prototype, vol de septembre 1949, doté d''une troisième dérive dès sa construction\n- **PA152** : troisième exemplaire, resté inachevé',
  variants_en       = E'- **Seagull ASR.1 PA143**: first prototype, flown on 14 July 1948\n- **Seagull ASR.1 PA147**: second prototype, flown in September 1949, built with a third fin from the start\n- **PA152**: third airframe, left uncompleted',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Supermarine_Seagull_(1948)',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Supermarine_Seagull_(1948)',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'British official photographer, Imperial War Museums',
  image_licence     = 'Public domain'
WHERE name = 'Supermarine Seagull';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Supermarine Seagull';
