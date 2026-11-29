-- North American FJ-1 Fury
--
-- Photo : Oakland Naval Air Reserve FJ-1 in flight 1951.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Oakland_Naval_Air_Reserve_FJ-1_in_flight_1951.jpg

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
    'North American FJ-1 Fury',
    'North American FJ-1 Fury',
    'North American FJ-1 Fury',
    'North American FJ-1 Fury',
    'Premier chasseur à réaction de l''US Navy à servir en mer, avec une aile droite héritée du Mustang',
    'The first US Navy jet fighter to serve at sea, with a straight wing inherited from the Mustang',
    '/assets/airplanes/fj1-fury.jpg',
    E'## Genèse\nFin 1944, l''US Navy cherche un appareil pour épauler son premier chasseur à réaction, le **McDonnell FH Phantom**, et retient trois propositions. Celle de **North American Aviation**, le projet NA-134, est commandée le 1er janvier 1945 sous la désignation **XFJ-1**, en parallèle du **Vought F6U Pirate**. La Marine commande 100 avions de série, mais l''arrivée de projets plus prometteurs ramène la commande à 30 avant même la première livraison. Dessiné avant que les travaux allemands sur l''aile en flèche soient connus, le FJ-1 sera un avion de transition.\n\n## Conception\nLe XFJ-1 est un chasseur à aile droite et train tricycle, propulsé par un seul turboréacteur **General Electric J35** que nourrit une entrée d''air frontale traversant le fuselage. Pour ne pas couper ce conduit en deux, le poste de pilotage est posé tout entier au-dessus, d''où son allure trapue. L''aile, l''empennage et la verrière rappellent ceux du **P-51D Mustang**, avec un cockpit avancé pour bien voir le pont. Ses ailes, qui logent des aérofreins, ne se replient pas : un train avant « agenouillable » permet de ranger les FJ-1 queue haute, serrés les uns contre les autres. Ses six mitrailleuses de 12,7 mm en font le dernier avion commandé par l''US Navy avec cette arme pour armement principal.\n\n## Carrière opérationnelle\nLe prototype vole le 27 novembre 1946 et les FJ-1 de série, à réacteur Allison J35-A-2, sont livrés à partir de mars 1948. Le 10 mars 1948, un FJ-1 de l''escadron VF-5A réalise à bord de l''USS **Boxer** le premier appontage opérationnel d''un chasseur à réaction de l''US Navy en mer. Les campagnes embarquées tournent mal : le train se révèle fragile et, sur l''USS **Princeton**, un appareil passe par-dessus bord après un appontage brutal, si bien que les opérations sont arrêtées au bout de deux jours. Après une dernière sortie sur le Boxer en mai 1949, le VF-51, ex-VF-5A, troque ses FJ-1 contre des **F9F Panther** ; l''avion finit sa carrière dans la réserve navale en 1953. Son seul coup d''éclat reste le trophée Bendix de septembre 1948, où les FJ-1 du VF-51 prennent les quatre premières places entre Long Beach et Cleveland.\n\n## Place dans l''histoire\nConstruit à 33 exemplaires, prototypes compris, le FJ-1 démontre que l''avion à réaction peut opérer en mer et souligne le besoin de porte-avions à catapultes : décoller sans catapulte l''obligeait à une montée lente, jugée trop risquée. Surtout, sa cellule sert de point de départ au **XP-86** qui, doté d''une aile en flèche, devient le **F-86 Sabre** de l''US Air Force. Le Sabre donne à son tour naissance aux **FJ-2/-3 Fury** embarqués.',
    E'## Genesis\nIn late 1944 the US Navy sought an aircraft to supplement its first jet fighter, the **McDonnell FH Phantom**, and selected three proposals. **North American Aviation**''s NA-134 was ordered on 1 January 1945 as the **XFJ-1**, developed in parallel with the **Vought F6U Pirate**. The Navy ordered 100 production aircraft, but more promising designs cut the order to 30 before the first one was even delivered. The FJ-1 was to be a transitional aircraft, drawn up before German research on swept wings became available.\n\n## Design\nThe XFJ-1 was a straight-wing, tricycle-gear fighter powered by a single **General Electric J35** turbojet fed by a nose intake running through the fuselage. To avoid splitting that duct in two, the cockpit sat entirely above it, which gave the aircraft its squat look. The wing, tail and canopy closely resembled those of the **P-51D Mustang**, with the cockpit moved forward for a good view of the deck. Its wings, which housed dive brakes, did not fold: a kneeling nose gear let FJ-1s be parked tail-high, tightly packed together. Its six 12.7 mm machine guns made it the last aircraft ordered by the US Navy with that weapon as its primary armament.\n\n## Operational career\nThe prototype flew on 27 November 1946 and production FJ-1s, with the Allison J35-A-2, were delivered from March 1948. On 10 March 1948 an FJ-1 of squadron VF-5A made the US Navy''s first operational carrier landing at sea with a jet fighter, aboard USS **Boxer**. Carrier deployments went badly, however: the landing gear proved weak and, aboard USS **Princeton**, one aircraft went over the side after a hard landing, so operations were halted after only two days. After a last cruise on Boxer in May 1949, VF-51, formerly VF-5A, traded its FJ-1s for **F9F Panthers**; the type ended its career with the Naval Reserve in 1953. Its one highlight was the Bendix Trophy of September 1948, when VF-51''s FJ-1s took the first four places from Long Beach to Cleveland.\n\n## Place in history\nBuilt in 33 examples including prototypes, the FJ-1 showed that jets could operate at sea and underlined the need for catapult-equipped carriers: taking off without a catapult meant a slow climb judged too risky. Above all, its airframe was the starting point of the **XP-86** which, given a swept wing, became the US Air Force''s **F-86 Sabre**. The Sabre in turn gave rise to the carrier-based **FJ-2/-3 Fury**.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1945-01-01',
    '1946-11-27',
    '1948-03-01',
    880,
    2400,
    (SELECT id FROM manufacturer WHERE code = 'NAA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'North American FJ-1 Fury'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'North American FJ-1 Fury'), (SELECT id FROM armement WHERE name = 'M3 Browning 12,7 mm'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'North American FJ-1 Fury'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.49,
  wingspan          = 11.63,
  height            = 4.52,
  wing_area         = 20.5,
  empty_weight      = 4011,
  mtow              = 7076,
  service_ceiling   = 9800,
  climb_rate        = 17,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 980,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Allison J35-A-2',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 17.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 33,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **XFJ-1** : trois prototypes à turboréacteur General Electric J35-GE-2 de 17 kN, premier vol le 27 novembre 1946\n- **FJ-1 Fury** : version de série à Allison J35-A-2 de 17,8 kN, 30 exemplaires, 70 autres annulés\n- **Train avant agenouillable** : rangement queue haute à bord, faute d''ailes repliables\n- **XP-86** : dérivé terrestre à aile en flèche, prototype du F-86 Sabre',
  variants_en       = E'- **XFJ-1**: three prototypes with the 17 kN General Electric J35-GE-2 turbojet, first flight on 27 November 1946\n- **FJ-1 Fury**: production version with the 17.8 kN Allison J35-A-2, 30 built, 70 more cancelled\n- **Kneeling nose gear**: tail-high stowage aboard ship, in the absence of folding wings\n- **XP-86**: land-based swept-wing derivative, prototype of the F-86 Sabre',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/North_American_FJ-1_Fury',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/North_American_FJ-1_Fury',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'North American FJ-1 Fury';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'North American FJ-1 Fury';
