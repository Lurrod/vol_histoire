-- Republic XF-12 Rainbow
--
-- Photo : XF-12.jpg
--   licence CC BY-SA 4.0 — METOPower
--   https://commons.wikimedia.org/wiki/File:XF-12.jpg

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
    'Republic XF-12 Rainbow',
    'Republic XF-12 Rainbow',
    'Republic XF-12 Rainbow',
    'Republic XF-12 Rainbow',
    'Le quadrimoteur à pistons le plus rapide de son temps, né pour photographier le Japon et arrivé après la guerre',
    'The fastest four-engined piston aircraft of its day, built to photograph Japan and finished after the war',
    '/assets/airplanes/republic-xf12.jpg',
    E'## Genèse\nFin 1943, le commandement technique de l''armée de l''air américaine demande un avion de reconnaissance à 640 km/h, volant à 12 000 m et franchissant 7 400 km. Il doit survoler à grande vitesse l''archipel japonais et ses installations clés, tâche mal remplie par les chasseurs et bombardiers modifiés alors en service. Après un rapport du colonel Elliott Roosevelt en août 1943, **Republic Aviation** propose le XF-12, en concurrence avec le **Hughes XF-11**, tous deux animés par le nouveau **Pratt & Whitney R-4360**. Les Américains résument son concept par « voler sur quatre » : quatre moteurs, 400 mph, 4 000 milles de portée, 40 000 pieds.\n\n## Conception\nLa traînée est la préoccupation constante des ingénieurs, qui ne font aucun compromis sur la forme du fuselage, un cigare cylindrique au nez effilé. Les moteurs sont carénés au plus près, avec un anneau coulissant à la place des volets de capot, et l''air de refroidissement, pris au bord d''attaque de l''aile, est évacué à l''arrière de la nacelle pour produire de la poussée. Trois compartiments photographiques sont installés derrière l''aile, avec 18 bombes éclairantes pour la nuit et une chambre noire complète pour développer les films en vol. L''avion mesure 28,59 m de long pour 39,36 m d''envergure.\n\n## Essais\nLe XF-12 vole le 4 février 1946 ; en essais, il atteint 14 000 m à 760 km/h et démontre 7 200 km de portée, au-delà du cahier des charges. Le 1er septembre 1948, l''opération **Birds Eye** est montée pour en faire la démonstration : le second prototype décolle de Muroc, en Californie, et photographie son trajet à travers les États-Unis jusqu''à Mitchel Field, à New York, en 6 h 55 à 581 km/h de moyenne, soit 390 clichés assemblés en une bande continue de 99 m. Mais le programme est déjà annulé, et le 7 novembre 1948 ce second prototype s''écrase après l''explosion d''un moteur : deux des sept membres d''équipage sont tués. Le premier, retiré en juin 1952 après 117 heures de vol, sert finalement de cible à Aberdeen.\n\n## Place dans l''histoire\nL''avion était très novateur, mais coûteux à produire et à exploiter, et le réacteur menaçait de le rendre vite obsolète ; l''armée de l''air lui préfère des appareils dérivés de bombardiers stratégiques, les RB-29 et RB-50 **Superfortress**, en attendant le RB-47 à réaction. Une version de ligne, le RC-2, pour 46 passagers, intéresse American Airlines et Pan Am mais, sans commande militaire pour amortir les coûts, elle reste sur le papier. Le XF-12 reste le plus rapide des quadrimoteurs à pistons de son époque et le seul à dépasser 720 km/h en palier.',
    E'## Genesis\nIn late 1943 the technical command of the US Army Air Forces asked for a reconnaissance aircraft cruising at 640 km/h, flying at 12,000 m and covering 7,400 km. It was to overfly the Japanese home islands and key installations at high speed, a task poorly served by the modified fighters and bombers then in use. After a report by Colonel Elliott Roosevelt in August 1943, **Republic Aviation** submitted the XF-12, competing against the **Hughes XF-11**, both powered by the new **Pratt & Whitney R-4360**. Americans summed up its concept as "flying on all fours": four engines, 400 mph, 4,000 miles of range, 40,000 feet.\n\n## Design\nDrag was the designers'' constant concern, and they made no compromise on the shape of the fuselage, a cylindrical cigar with a sharp nose. The engines were tightly cowled, with a sliding cowl ring in place of cowl flaps, and the cooling air, taken from the wing leading edge, was ducted out of the rear of the nacelle to add thrust. Three photographic compartments sat aft of the wing, with 18 photo-flash bombs for night work and a complete darkroom for developing film in flight. The aircraft is 28.59 m long with a 39.36 m wingspan.\n\n## Testing\nThe XF-12 flew on 4 February 1946; in tests it reached 14,000 m at 760 km/h and demonstrated 7,200 km of range, beyond the specification. On 1 September 1948, Operation **Birds Eye** was conceived to show it off: the second prototype took off from Muroc, California, and photographed its path across the United States to Mitchel Field, New York, in 6 hours 55 minutes at an average of 581 km/h, 390 photographs joined into a continuous 99 m print. But the programme had already been cancelled, and on 7 November 1948 this second prototype crashed after an engine exploded: two of the seven crew were killed. The first, retired in June 1952 after 117 flying hours, was finally expended as a target at Aberdeen.\n\n## Place in history\nThe aircraft was highly innovative but costly to produce and operate, and the jet threatened to make it quickly obsolete; the Air Force preferred aircraft derived from strategic bombers, the RB-29 and RB-50 **Superfortress**, until the jet-powered RB-47 arrived. An airliner version, the RC-2, for 46 passengers, drew tentative orders from American Airlines and Pan Am but, with no military orders to share the costs, it stayed on paper. The XF-12 remains the fastest four-engined piston aircraft of its day and the only one to exceed 720 km/h in level flight.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1943-12-01',
    '1946-02-04',
    NULL,
    760,
    7200,
    (SELECT id FROM manufacturer WHERE code = 'REP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Republic XF-12 Rainbow'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Republic XF-12 Rainbow'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Republic XF-12 Rainbow'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 28.59,
  wingspan          = 39.36,
  height            = 8.63,
  wing_area         = 152,
  empty_weight      = 29484,
  mtow              = 45994,
  service_ceiling   = 13400,
  climb_rate        = 25,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 7,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-4360-31 Wasp Major (3 250 ch)',
  engine_count      = 4,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XF-12** : deux prototypes, le second équipé de l''ensemble complet de reconnaissance et de branchies de refroidissement sur les capots\n- **XR-12** : nouvelle désignation des deux appareils en 1947\n- **RC-2** : projet d''avion de ligne de 46 passagers, fuselage allongé à 30,10 m, jamais construit',
  variants_en       = E'- **XF-12**: two prototypes, the second fitted with the full reconnaissance suite and cooling gills on the cowlings\n- **XR-12**: new designation of both aircraft in 1947\n- **RC-2**: 46-passenger airliner project, fuselage lengthened to 30.10 m, never built',

  -- Strate 4 : qualitatif
  nickname          = 'Rainbow',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Republic_XF-12_Rainbow',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Republic_XF-12_Rainbow',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'METOPower',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Republic XF-12 Rainbow';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Republic XF-12 Rainbow';
