-- Rheinmetall KZO (Kleinflugzeug für Zielortung)
--
-- Photo : KZO at Saber Strike 15 -2015 03.jpg
--   licence Public domain — U.S. Army Europe
--   https://commons.wikimedia.org/wiki/File:KZO_at_Saber_Strike_15_-2015_03.jpg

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
    'Rheinmetall KZO',
    'Rheinmetall KZO',
    'Rheinmetall KZO (Kleinflugzeug für Zielortung)',
    'Rheinmetall KZO (Kleinflugzeug für Zielortung)',
    'Drone discret de l''artillerie allemande, lancé de son conteneur par fusée et récupéré sous parachute',
    'Low-signature German artillery drone, rocket-launched from its container and recovered by parachute',
    '/assets/airplanes/rheinmetall-kzo.jpg',
    E'## Genèse\nLe **KZO**, pour *Kleinflugzeug für Zielortung* (« petit aéronef de localisation d''objectifs »), est un drone de reconnaissance de l''armée de terre allemande, retiré en novembre 2026. Sa mission principale : repérer les menaces mobiles et fournir leur position à l''artillerie. Il est fabriqué par Airbus Defence and Space Airborne Solutions, une coentreprise d''**Airbus Defence and Space** et de **Rheinmetall**. Il remplace la **Drohne CL 289**, jusque-là l''autre grand drone de l''armée de terre.\n\n## Conception\nUn système KZO réunit dix drones et deux ensembles au sol : une station de contrôle, un véhicule radio, un lanceur, un véhicule de maintenance doté d''une installation de ravitaillement et un véhicule de récupération. Le drone quitte directement son conteneur, propulsé par une fusée d''appoint, et revient au sol sous parachute. Long de 2,28 m pour 3,42 m d''envergure, il est mû par un moteur deux temps à bruit réduit entraînant une hélice bipale, croise à 220 km/h et tient l''air quatre heures. Ses signatures visuelle, acoustique, radar et infrarouge sont réduites. Il emporte une caméra infrarouge frontale stabilisée, un enregistreur numérique de dix minutes de vidéo et une liaison de données en temps réel ; sa navigation inertielle, recalée par la liaison, peut se passer du GPS.\n\n## Carrière opérationnelle\nLa Bundeswehr commande six systèmes en décembre 2001 et reçoit le premier à Brême le 28 novembre 2005. À partir de juillet 2009, le KZO surveille la région de Kunduz, en Afghanistan. Le bataillon de reconnaissance 6 le fait voler une dernière fois à Munster, et l''armée le retire en novembre 2026 ; le **HUSAR**, tiré du LUNA NG de Rheinmetall, doit lui succéder.\n\nPlusieurs dérivés en ont été tirés. Le **Taifun** devait en faire un drone d''attaque, doté d''un autodirecteur radar à ondes millimétriques pour chercher et détruire seul ses cibles avec une charge creuse ; l''armée de terre allemande a écarté ce concept au profit de l''**IAI Harop**. Deux versions de guerre électronique ont aussi été développées, le **Mücke** (« moustique ») et le **Fledermaus** (« chauve-souris »).\n\n## Place dans l''histoire\nLe KZO illustre la place prise par le drone dans la chaîne de l''artillerie : repérer une cible mobile, la localiser et transmettre ses coordonnées sans exposer d''équipage. Sa discrétion, recherchée sur tous les plans, et sa mise en œuvre autonome depuis des véhicules en font un système complet.',
    E'## Genesis\nThe **KZO**, short for *Kleinflugzeug für Zielortung* (small aircraft for target acquisition), is a German Army reconnaissance drone, retired in November 2026. Its main task was to locate mobile threats and provide their positions to the artillery. It is manufactured by Airbus Defence and Space Airborne Solutions, a joint venture of **Airbus Defence and Space** and **Rheinmetall**. It replaced the **Drohne CL 289**, until then the German Army''s other main drone.\n\n## Design\nA KZO system comprises ten drones and two ground units: a control station, a radio vehicle, a launcher, a maintenance vehicle with a refuelling facility and a recovery vehicle. The drone is launched straight out of its container by a booster rocket and lands by parachute. At 2.28 m long with a 3.42 m span, it is powered by a noise-reduced two-stroke engine driving a two-bladed propeller, cruises at 220 km/h and has an endurance of four hours. Its visual, acoustic, radar and infrared signatures are reduced. It carries a stabilised forward-looking infrared sensor, a digital recorder for ten minutes of video and a real-time data link; its inertial navigation, updated through the data link, can do without GPS.\n\n## Operational career\nThe Bundeswehr ordered six systems in December 2001 and took delivery of the first in Bremen on 28 November 2005. From July 2009 the KZO watched over the Kunduz area in Afghanistan. Reconnaissance Battalion 6 flew it for the last time at Munster, and the army retired it in November 2026; the **HUSAR**, based on Rheinmetall''s LUNA NG, is to succeed it.\n\nSeveral derivatives were developed from it. The **Taifun** was to turn it into an attack drone, with a millimetre-wave radar seeker to search for and destroy targets autonomously with a hollow-charge warhead; the German Army rejected the concept in favour of the **IAI Harop**. Two electronic warfare versions were also developed, the **Mücke** (mosquito) and the **Fledermaus** (bat).\n\n## Place in history\nThe KZO shows the place the drone has taken in the artillery''s chain: spotting a moving target, locating it and passing on its coordinates without exposing a crew. Its signature reduction in every field and its self-contained, vehicle-based operation make it a complete system.',
    (SELECT id FROM countries WHERE code = 'DEU'),
    NULL,
    NULL,
    '2005-11-28',
    NULL,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'RHM'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Rheinmetall KZO'), (SELECT id FROM tech WHERE name = 'Conception furtive')),
((SELECT id FROM airplanes WHERE name = 'Rheinmetall KZO'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique')),
((SELECT id FROM airplanes WHERE name = 'Rheinmetall KZO'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Rheinmetall KZO'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 2.28,
  wingspan          = 3.42,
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
  engine_name       = 'Moteur deux temps à bruit réduit',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 61,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **KZO** : drone de localisation d''objectifs pour l''artillerie, système de dix drones et deux ensembles au sol\n- **Taifun** : concept de drone d''attaque autonome à autodirecteur radar et charge creuse, écarté au profit de l''IAI Harop\n- **Mücke** : version de guerre électronique\n- **Fledermaus** : seconde version de guerre électronique',
  variants_en       = E'- **KZO**: target acquisition drone for the artillery, a system of ten drones and two ground units\n- **Taifun**: autonomous attack drone concept with a radar seeker and hollow-charge warhead, rejected in favour of the IAI Harop\n- **Mücke**: electronic warfare version\n- **Fledermaus**: second electronic warfare version',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Rheinmetall_KZO',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Army Europe',
  image_licence     = 'Public domain'
WHERE name = 'Rheinmetall KZO';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Rheinmetall KZO';
