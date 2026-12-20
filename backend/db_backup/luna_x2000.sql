-- EMT Luna X-2000
--
-- Photo : 91+02 German Army EMT LUNA UAV ILA Berlin 2016 05.jpg
--   licence CC BY 4.0 — Julian Herzog
--   https://commons.wikimedia.org/wiki/File:91%2B02_German_Army_EMT_LUNA_UAV_ILA_Berlin_2016_05.jpg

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
    'EMT Luna X-2000',
    'EMT Luna X-2000',
    'EMT Luna X-2000',
    'EMT Luna X-2000',
    'Le drone de reconnaissance de l''armée de terre allemande, lancé à l''élastique et employé du Kosovo à l''Afghanistan',
    'The German Army''s reconnaissance drone, bungee-launched and flown from Kosovo to Afghanistan',
    '/assets/airplanes/emt-luna-x2000.jpg',
    E'## Genèse\nLe **Luna X-2000** (*Luftgestützte Unbemannte Nahaufklärungs-Ausstattung*) est un drone tactique allemand de reconnaissance et de guerre électronique, fabriqué par **EMT** à Penzberg. Il entre en service dans la Bundeswehr en mars 2000 et devient l''un des drones de proximité de l''armée de terre allemande.\n\n## Conception\nSa cellule dérive d''un planeur en fibre de verre, ce qui lui permet de planer moteur coupé pour réduire sa signature sonore. Un bicylindre à deux temps entraîne une hélice propulsive. Une catapulte à élastique le lance ; il suit un itinéraire préprogrammé, modifiable en vol, puis se pose seul sous parachute avec des amortisseurs, ou dans un filet. Il transmet en temps réel des images de jour ou infrarouges, ou celles d''un petit radar à synthèse d''ouverture, prend des photographies à haute résolution, prélève des particules dans l''atmosphère ou brouille radios et radars selon la charge emportée. Il couvre des objectifs au-delà de la colline, jusqu''à 65 km.\n\n## Carrière opérationnelle\nDes Luna volent avec les forces allemandes de la KFOR dès 2000. Depuis 2003, la Bundeswehr les déploie en **Afghanistan** : ils y cumulent plus de 6 000 vols opérationnels en juin 2010. Un Luna se pose en catastrophe après une défaillance mécanique le 28 juillet 2010 et doit être abandonné à cause des engins explosifs et des insurgés. À la mi-2009, quatre systèmes de plus portent la commande à quarante drones. Le Pakistan commande des systèmes pour sa marine en 2012.\n\n## Place dans l''histoire\nÀ partir de 2019, le Luna NG commence à remplacer les Luna X-2000 et le **Rheinmetall KZO**. En 2023, Rheinmetall annonce la livraison de drones Luna à l''Ukraine.',
    E'## Genesis\nThe **Luna X-2000** (*Luftgestützte Unbemannte Nahaufklärungs-Ausstattung*) is a German tactical reconnaissance and electronic warfare drone made by **EMT** of Penzberg. It entered Bundeswehr service in March 2000 and became one of the German Army''s close-range drones.\n\n## Design\nIts airframe derives from a glass-fibre glider, so it can glide with the engine off to cut its noise signature. A two-stroke twin-cylinder engine drives a pusher propeller. A bungee catapult launches it; it follows a pre-programmed course, which can be changed in flight, then lands by itself under a parachute with impact dampers, or in a net. It transmits live daylight or infrared images, or those of a small synthetic aperture radar, takes high-resolution photographs, samples particles from the atmosphere or jams radios and radars, depending on its payload. It covers targets beyond the next hill, up to 65 km away.\n\n## Operational career\nLuna drones have flown with German KFOR forces since 2000. Since 2003 the Bundeswehr has deployed them to **Afghanistan**, where they logged more than 6,000 operational flights by June 2010. One Luna came down after a mechanical failure on 28 July 2010 and had to be abandoned because of improvised explosive devices and insurgents. In mid-2009 four more systems brought the order to forty drones. Pakistan ordered systems for its navy in 2012.\n\n## Place in history\nFrom 2019 the Luna NG began to replace the Luna X-2000 and the **Rheinmetall KZO**. In 2023 Rheinmetall announced it would deliver Luna drones to Ukraine.',
    (SELECT id FROM countries WHERE code = 'DEU'),
    NULL,
    NULL,
    '2000-03-01',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'EMT'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique')),
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM tech WHERE name = 'Radar à synthèse d''ouverture')),
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM tech WHERE name = 'Système de prélèvement atmosphérique')),
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique')),
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM missions WHERE name = 'Guerre électronique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'EMT Luna X-2000'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.36,
  wingspan          = 4.17,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 40,
  service_ceiling   = 3500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur bicylindre à deux temps',
  engine_count      = 1,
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
  operators_count   = 3,
  variants          = E'- **Luna X-2000** : version de la Bundeswehr, en service depuis mars 2000\n- **Luna sous licence saoudienne** : exemplaires construits sous licence en Arabie saoudite\n- **Luna NG** : successeur aux capacités accrues, mis en place à partir de 2019',
  variants_en       = E'- **Luna X-2000**: Bundeswehr version, in service since March 2000\n- **Saudi licence-built Luna**: examples built under licence in Saudi Arabia\n- **Luna NG**: successor with greater capabilities, introduced from 2019',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Luna_(drone)',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/EMT_Luna_X-2000',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Julian Herzog',
  image_licence     = 'CC BY 4.0'
WHERE name = 'EMT Luna X-2000';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'EMT Luna X-2000';
