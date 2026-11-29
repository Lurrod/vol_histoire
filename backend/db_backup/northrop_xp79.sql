-- Northrop XP-79B
--
-- Photo : Northrop XP-79.jpg
--   licence Public domain — U.S. Air Force photo; The original uploader was Jep2000316 at English Wikipedia., 27 November 2005 (original upload date).
--   https://commons.wikimedia.org/wiki/File:Northrop_XP-79.jpg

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
    'Northrop XP-79',
    'Northrop XP-79',
    'Northrop XP-79B',
    'Northrop XP-79B',
    'Aile volante de chasse en magnésium soudé, pilotée à plat ventre, perdue à son premier vol',
    'Welded-magnesium flying wing fighter flown lying prone, lost on its first flight',
    '/assets/airplanes/northrop-xp79.jpg',
    E'## Genèse\nEn 1942, **Jack Northrop** imagine un chasseur à grande vitesse en aile volante, propulsé par un moteur-fusée. En janvier 1943, l''**USAAF** commande deux prototypes sous la désignation XP-79 (projet MX-365). Pour éprouver la formule, Northrop construit trois planeurs **MX-334**, lancés à partir de septembre 1943 ; l''un d''eux, doté d''un moteur-fusée Aerojet sous la désignation **MX-324**, décolle en remorque derrière un **P-38** le 5 juillet 1944 et devient le premier avion à moteur-fusée construit aux États-Unis à voler. Mais le moteur prévu pour le XP-79, le « rotojet » Aerojet XCALR-2000A-1 de 8,9 kN, déçoit : l''appareil reçoit deux turboréacteurs et devient le **XP-79B**.\n\n## Conception\nLe XP-79B est une aile volante de 11,58 m d''envergure pour 4,26 m de long, dont le pilote est allongé à plat ventre, position qui lui permet d''encaisser des accélérations bien plus fortes en tangage. Sa structure monocoque n''est pas en aluminium riveté mais en alliage de magnésium soudé, épais de 19 mm au bord d''attaque et de 3,2 mm au bord de fuite. Deux turboréacteurs axiaux **Westinghouse 19B** de 5,1 kN doivent l''emmener à 880 km/h, et quatre mitrailleuses de 12,7 mm sont prévues. Il n''a pas de gouvernes de direction : des entrées d''air en bout d''aile alimentent des élevons fendus, assistés par soufflets, qui s''ouvrent de façon différentielle pour freiner une aile et faire tourner l''avion, avec l''aide d''aérofreins.\n\n## Essais\nRetardé par des pneus éclatés et des problèmes de freins pendant les essais de roulage sur le lac asséché de Muroc, le XP-79B prend l''air le 12 septembre 1945. Au bout de quinze minutes, pendant un tonneau lent, le pilote d''essai **Harry Crosby** perd le contrôle pour une raison inconnue : le nez s''abaisse, le roulis se poursuit et l''appareil percute le sol en vrille. Crosby, qui avait déjà perdu le contrôle d''un planeur MX-334 en novembre 1943, tente de sauter en parachute, mais il est heurté par l''avion et tué. Le projet est annulé peu après, avec les travaux sur le second prototype.\n\n## Place dans l''histoire\nLe XP-79 réunissait plusieurs audaces à la fois : aile volante sans queue, pilote couché, structure en magnésium soudé et, au départ, propulsion par fusée. Il n''a volé qu''un quart d''heure et n''a jamais pu faire ses preuves. Il appartient à une génération d''expériences menées à la même époque des deux côtés de l''Atlantique, de l''aile volante **Horten Ho 229** au **Gloster Meteor F8** à pilote couché, en passant par le **de Havilland DH 108** et l''**Armstrong Whitworth A.W.52**.',
    E'## Genesis\nIn 1942 **Jack Northrop** conceived a high-speed flying wing fighter powered by a rocket engine. In January 1943 the **USAAF** ordered two prototypes under the XP-79 designation (project MX-365). To test the layout, Northrop built three **MX-334** gliders, launched from September 1943; one of them, fitted with an Aerojet rocket engine under the **MX-324** designation, was towed aloft behind a **P-38** on 5 July 1944 and became the first US-built rocket-powered aircraft to fly. But the engine planned for the XP-79, Aerojet''s 8.9 kN XCALR-2000A-1 ''rotojet'', proved unsatisfactory: the aircraft received two turbojets instead and became the **XP-79B**.\n\n## Design\nThe XP-79B is a flying wing with an 11.58 m span and a length of 4.26 m, whose pilot lay prone, a position allowing him to withstand much higher g-forces in pitch. Its monocoque structure was not riveted aluminium but welded magnesium alloy, 19 mm thick at the leading edge and 3.2 mm at the trailing edge. Two **Westinghouse 19B** axial-flow turbojets of 5.1 kN were to take it to 880 km/h, and four 12.7 mm machine guns were planned. It had no rudders: wingtip intakes fed bellows-boosted split elevons that opened differentially to brake one wing and turn the aircraft, helped by airbrakes.\n\n## Testing\nDelayed by burst tyres and brake problems during taxi trials on the Muroc dry lake, the XP-79B took to the air on 12 September 1945. Fifteen minutes into the flight, during a slow roll, test pilot **Harry Crosby** lost control for unknown reasons: the nose dropped, the roll continued and the aircraft struck the ground in a spin. Crosby, who had already lost control of an MX-334 glider in November 1943, tried to bail out but was struck by the aircraft and killed. The project was cancelled shortly afterwards, along with work on the second prototype.\n\n## Place in history\nThe XP-79 combined several bold ideas at once: a tailless flying wing, a prone pilot, a welded magnesium structure and, at first, rocket propulsion. It flew for only a quarter of an hour and never had a chance to prove itself. It belongs to a generation of experiments pursued at the same time on both sides of the Atlantic, from the **Horten Ho 229** flying wing to the prone-pilot **Gloster Meteor F8**, by way of the **de Havilland DH 108** and the **Armstrong Whitworth A.W.52**.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1942-01-01',
    '1945-09-12',
    NULL,
    880,
    1598,
    (SELECT id FROM manufacturer WHERE code = 'NOR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop XP-79'), (SELECT id FROM tech WHERE name = 'Aile volante')),
((SELECT id FROM airplanes WHERE name = 'Northrop XP-79'), (SELECT id FROM tech WHERE name = 'Pilotage en position couchée'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop XP-79'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 4.26,
  wingspan          = 11.58,
  height            = 2.31,
  wing_area         = 25.8,
  empty_weight      = 2650,
  mtow              = 3932,
  service_ceiling   = 12192,
  climb_rate        = 20,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Westinghouse 19B',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 5.1,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **MX-334** : trois planeurs d''essai sans moteur, premier lancement le 4 septembre 1943\n- **MX-324** : planeur n° 2 doté d''un moteur-fusée Aerojet XCAL-200, premier vol propulsé le 5 juillet 1944\n- **XP-79** : projet initial de chasseur à moteurs-fusées Aerojet\n- **XP-79B** : version à deux turboréacteurs Westinghouse 19B ; un seul exemplaire achevé, perdu à son premier vol le 12 septembre 1945',
  variants_en       = E'- **MX-334**: three unpowered test gliders, first launch on 4 September 1943\n- **MX-324**: glider No. 2 fitted with an Aerojet XCAL-200 rocket engine, first powered flight on 5 July 1944\n- **XP-79**: initial rocket-powered fighter design with Aerojet engines\n- **XP-79B**: version with two Westinghouse 19B turbojets; only one completed, lost on its first flight on 12 September 1945',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Northrop_XP-79',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Northrop_XP-79',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Northrop XP-79';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Northrop XP-79';
