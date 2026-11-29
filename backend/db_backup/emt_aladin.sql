-- EMT Aladin
--
-- Photo : Knowing what's out there, German recon flies the unfriendly skies 150610-A-FJ979-002.jpg
--   licence Public domain — Sgt. James Avery
--   https://commons.wikimedia.org/wiki/File:Knowing_what%27s_out_there,_German_recon_flies_the_unfriendly_skies_150610-A-FJ979-002.jpg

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
    'EMT Aladin',
    'EMT Aladin',
    'EMT Aladin',
    'EMT Aladin',
    'Mini-drone allemand de 3,2 kg qui tient dans deux valises, engagé en Afghanistan',
    'A 3.2 kg German mini-drone that packs into two suitcases, used in Afghanistan',
    '/assets/airplanes/emt-aladin.jpg',
    E'## Genèse\nL''**Aladin**, pour *Abbildende Luftgestützte Aufklärungsdrohne im Nächstbereich* (« drone aérien de reconnaissance par imagerie à courte distance »), est un mini-drone de reconnaissance portable conçu par **EMT Penzberg** et employé par l''armée de terre allemande. Il donne aux petites unités un moyen d''observer au-delà de leur vue directe, de jour comme de nuit. Les véhicules de reconnaissance **Fennek** de l''armée de terre en sont également dotés.\n\n## Conception\nDémonté, l''Aladin tient dans deux valises, et sa station de contrôle dans un sac à dos ; il s''assemble et se démonte sur le terrain en cinq minutes, sans outils. Il est lancé à la main ou par une catapulte à sandow. L''opérateur le pilote par radio depuis une station portable, ou le laisse suivre des points GPS programmés à l''avance. Long de 1,53 m pour 1,46 m d''envergure, il pèse 3,2 kg ; un moteur électrique sans balais alimenté par une batterie lithium-polymère l''emmène à 45 à 90 km/h pendant 30 à 60 minutes, jusqu''à plus de 15 km. Il vole d''ordinaire entre 100 et 300 m au-dessus du sol et retransmet en direct les images de sa caméra de jour et de nuit.\n\n## Carrière opérationnelle\nL''armée de terre allemande engage l''Aladin dans le nord de l''**Afghanistan**, où il sert à la reconnaissance rapprochée de ses unités. En mai 2006, les Pays-Bas en achètent dix pour leurs troupes déployées dans le sud du pays, dans la province d''Uruzgan. Dès 2008, le programme néerlandais se tourne toutefois vers 24 systèmes **AeroVironment RQ-11 Raven** B.\n\n## Place dans l''histoire\nL''Aladin appartient à la génération des mini-drones qui ont mis la reconnaissance aérienne entre les mains du fantassin et de l''équipage d''un véhicule blindé léger. Sa logistique réduite à deux valises et un sac à dos, son lancement à la main et sa mise en œuvre sans outils répondent à un besoin simple : savoir ce qui se cache derrière la colline suivante sans attendre un avion.',
    E'## Genesis\nThe **Aladin**, short for *Abbildende Luftgestützte Aufklärungsdrohne im Nächstbereich* (airborne reconnaissance drone for close-area imaging), is a man-portable reconnaissance mini-drone designed by **EMT Penzberg** and used by the German Army. It gives small units a way to see beyond their direct line of sight, by day and by night. The German Army''s **Fennek** reconnaissance vehicles are also equipped with it.\n\n## Design\nTaken apart, the Aladin fits into two suitcases, with its control station in a backpack; it can be assembled and dismantled in the field in five minutes, without tools. It is launched by hand or with a bungee catapult. The operator flies it by radio from a portable station, or lets it follow GPS waypoints set in advance. At 1.53 m long with a 1.46 m span, it weighs 3.2 kg; a brushless electric motor fed by a lithium-polymer battery drives it at 45 to 90 km/h for 30 to 60 minutes, out to more than 15 km. It usually flies 100 to 300 m above the ground and relays live images from its day and night camera.\n\n## Operational career\nThe German Army committed the Aladin to northern **Afghanistan**, where it provided close-range reconnaissance for its units. In May 2006 the Netherlands bought ten for its troops deployed in the south of the country, in Uruzgan province. As early as 2008, however, the Dutch programme turned to 24 **AeroVironment RQ-11 Raven** B systems.\n\n## Place in history\nThe Aladin belongs to the generation of mini-drones that put aerial reconnaissance in the hands of the infantryman and the crew of a light armoured vehicle. Its logistics reduced to two suitcases and a backpack, its hand launch and its tool-free set-up answer a simple need: knowing what lies behind the next hill without waiting for an aircraft.',
    (SELECT id FROM countries WHERE code = 'DEU'),
    NULL,
    NULL,
    NULL,
    90,
    15,
    (SELECT id FROM manufacturer WHERE code = 'EMT'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'EMT Aladin'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'EMT Aladin'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'EMT Aladin'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 1.53,
  wingspan          = 1.46,
  height            = 0.36,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 3.2,
  service_ceiling   = 4500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Moteur électrique sans balais (12 V)',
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
  operators_count   = 2,
  variants          = E'- **Aladin** : mini-drone de reconnaissance de l''armée de terre allemande, 3,2 kg, lancé à la main ou par catapulte à sandow\n- **Version Fennek** : drones Aladin embarqués sur les véhicules de reconnaissance Fennek\n- **Pays-Bas** : dix exemplaires achetés en mai 2006 pour la province afghane d''Uruzgan',
  variants_en       = E'- **Aladin**: German Army reconnaissance mini-drone, 3.2 kg, launched by hand or bungee catapult\n- **Fennek version**: Aladin drones carried on Fennek reconnaissance vehicles\n- **Netherlands**: ten bought in May 2006 for Afghanistan''s Uruzgan province',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/EMT_Aladin',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Sgt. James Avery, U.S. Army',
  image_licence     = 'Public domain'
WHERE name = 'EMT Aladin';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'EMT Aladin';
