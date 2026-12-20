-- Hughes XF-11
--
-- Photo : Hughes XF-11A-HU 44-70156.png
--   licence CC BY-SA 3.0 — Umeyou
--   https://commons.wikimedia.org/wiki/File:Hughes_XF-11A-HU_44-70156.png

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
    'Hughes XF-11',
    'Hughes XF-11',
    'Hughes XF-11',
    'Hughes XF-11',
    'L''avion de reconnaissance bimoteur d''Howard Hughes, qui s''écrase à son premier vol sur Beverly Hills',
    'Howard Hughes''s twin-boom reconnaissance aircraft, which crashed into Beverly Hills on its first flight',
    '/assets/airplanes/hughes-xf11.jpg',
    E'## Genèse\nLe F-11 devait répondre au même besoin que le **Republic XF-12 Rainbow** : un avion de reconnaissance photographique rapide, à long rayon d''action et haute altitude. Il dérive, très modifié, du D-2, appareil privé de **Howard Hughes** qui ressemble au **Lockheed P-38 Lightning** mais en bien plus grand. Hughes mène campagne à Washington et, après le rapport du colonel Elliott Roosevelt, le général Arnold commande 100 F-11 pour une livraison à partir de 1944, contre l''avis de son état-major. Le contrat préliminaire du 11 octobre 1943 est contesté par Hughes, et l''accord final n''est signé que le 1er août 1944, après l''abandon de la construction en bois Duramold.\n\n## Conception\nLe XF-11 est un monoplan tout métal à deux poutres, train tricycle et nacelle d''équipage centrale pressurisée, à l''envergure et à l''allongement bien supérieurs à ceux du P-38. L''équipage de deux hommes, pilote et navigateur-photographe, est assis en tandem décalé ; les caméras Fairchild K-17 et K-22 se trouvent dans le nez et la poutre gauche. Deux moteurs **Pratt & Whitney R-4360-31** de 3 000 ch entraînent, sur le premier prototype, des hélices contrarotatives Hamilton Standard qui se révèlent capricieuses : elles ont tendance à inverser leur pas sans raison.\n\n## Essais\nLe premier prototype (44-70155) vole officiellement le 7 juillet 1946 à Culver City, aux mains de Hughes lui-même. Une fuite de fluide hydraulique fait perdre le contrôle de l''hélice arrière droite, qui inverse son pas ; au lieu de rentrer, Hughes choisit de s''éloigner pour chercher la panne, puis tente un atterrissage forcé sur un golf de Los Angeles. L''avion heurte trois maisons de Beverly Hills et brûle, et Hughes est grièvement blessé. Les enquêteurs retiennent une erreur de pilotage, mais Hughes obtient gain de cause en justice contre Hamilton Standard. Le second prototype (44-70156), à hélices classiques, vole le 5 avril 1947 : stable à grande vitesse, il manque de stabilité à basse vitesse, et reste plus difficile à piloter et à entretenir que le XF-12.\n\n## Place dans l''histoire\nRéduite à trois exemplaires après la fin de la guerre en Europe, la commande de 100 F-11 n''a jamais été honorée, et le second prototype est ferraillé en 1949. Le programme, qui a coûté plus de 14 millions de dollars à l''État, fait aussi l''objet d''une enquête du Sénat en 1946-1947, en même temps que le projet du **Hughes H-4 Hercules** : les audiences Hughes-Roosevelt d''août 1947 portent sur les faveurs accordées à Elliott Roosevelt.',
    E'## Genesis\nThe F-11 was meant to meet the same need as the **Republic XF-12 Rainbow**: a fast, long-range, high-altitude photographic reconnaissance aircraft. It was a heavily modified version of the D-2, **Howard Hughes**''s private venture, which resembled the **Lockheed P-38 Lightning** but was much larger. Hughes lobbied in Washington and, after a report by Colonel Elliott Roosevelt, General Arnold ordered 100 F-11s for delivery from 1944, against the advice of his staff. Hughes contested the preliminary contract of 11 October 1943, and the final agreement was not signed until 1 August 1944, after the wooden Duramold construction had been dropped.\n\n## Design\nThe XF-11 was an all-metal twin-boom monoplane with tricycle landing gear and a pressurised central crew nacelle, with a much larger span and aspect ratio than the P-38. The crew of two, pilot and navigator/photographer, sat in staggered tandem; Fairchild K-17 and K-22 cameras were housed in the nose and the left boom. Two 3,000 hp **Pratt & Whitney R-4360-31** engines drove, on the first prototype, Hamilton Standard contra-rotating propellers that proved troublesome: they tended to reverse pitch for no apparent reason.\n\n## Testing\nThe first prototype (44-70155) made its official first flight on 7 July 1946 at Culver City, flown by Hughes himself. A hydraulic fluid leak caused the right rear propeller to lose control and reverse pitch; instead of returning, Hughes chose to fly away to look for the fault, then tried a forced landing on a Los Angeles golf course. The aircraft hit three houses in Beverly Hills and burned, and Hughes was critically injured. Investigators blamed pilot error, but Hughes successfully sued Hamilton Standard. The second prototype (44-70156), with conventional propellers, flew on 5 April 1947: stable at high speed, it lacked low-speed stability, and proved harder to fly and maintain than the XF-12.\n\n## Place in history\nCut to three aircraft after the war in Europe ended, the order for 100 F-11s was never fulfilled, and the second prototype was scrapped in 1949. The programme, which cost the government more than $14 million, was also the subject of a Senate investigation in 1946-1947, together with the **Hughes H-4 Hercules** project: the Hughes-Roosevelt hearings of August 1947 looked at the favours given to Elliott Roosevelt.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1943-10-11',
    '1946-07-07',
    NULL,
    720,
    8000,
    (SELECT id FROM manufacturer WHERE code = 'HUG'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Hughes XF-11'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Hughes XF-11'), (SELECT id FROM tech WHERE name = 'Hélices contrarotatives')),
((SELECT id FROM airplanes WHERE name = 'Hughes XF-11'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Hughes XF-11'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 19.9,
  wingspan          = 30.9,
  height            = NULL,
  wing_area         = 91.3,
  empty_weight      = 16828,
  mtow              = 26451,
  service_ceiling   = 13000,
  climb_rate        = 5.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-4360-31 Wasp Major (3 000 ch)',
  engine_count      = 2,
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
  variants          = E'- **XF-11 n° 1** : 44-70155, hélices contrarotatives, détruit le 7 juillet 1946 à Beverly Hills\n- **XF-11 n° 2** : 44-70156, hélices à quatre pales classiques, premier vol le 5 avril 1947\n- **XR-11** : nouvelle désignation des deux appareils en juillet 1948\n- **F-11 de série** : 100 exemplaires commandés en 1943, commande réduite à trois (une cellule d''essais statiques et les deux prototypes)',
  variants_en       = E'- **XF-11 No. 1**: 44-70155, contra-rotating propellers, destroyed on 7 July 1946 in Beverly Hills\n- **XF-11 No. 2**: 44-70156, conventional four-bladed propellers, first flew on 5 April 1947\n- **XR-11**: new designation of the aircraft in July 1948\n- **Production F-11**: 100 ordered in 1943, reduced to three (a static test airframe and the two prototypes)',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Hughes_XF-11',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Hughes_XF-11',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Umeyou',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Hughes XF-11';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Hughes XF-11';
