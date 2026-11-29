-- Bell V-280 Valor
--
-- Photo : Bell V-280 Valor takeoff demo, 2019 Alliance Air Show, Fort Worth, TX.jpg
--   licence CC BY-SA 4.0 — Danazar
--   https://commons.wikimedia.org/wiki/File:Bell_V-280_Valor_takeoff_demo,_2019_Alliance_Air_Show,_Fort_Worth,_TX.jpg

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
    'Bell V-280 Valor',
    'Bell V-280 Valor',
    'Bell V-280 Valor',
    'Bell V-280 Valor',
    'Convertible aux moteurs fixes et aux rotors basculants, choisi pour succéder au Black Hawk',
    'Tiltrotor with fixed engines and tilting rotors, chosen to succeed the Black Hawk',
    '/assets/airplanes/bell-v280.jpg',
    E'## Genèse\n**Bell Helicopter** dévoile le V-280 Valor en 2013, au salon de l''Army Aviation Association of America à Fort Worth, au Texas. En octobre, l''**US Army** lui accorde un accord d''investissement technologique dans le programme **Joint Multi-Role**, précurseur technologique du **Future Vertical Lift** ; Bell s''est associé à **Lockheed Martin**, chargé de l''avionique, des capteurs et de l''armement. En août 2014, l''armée retient le V-280 et le **SB-1 Defiant** de Sikorsky et Boeing pour construire des démonstrateurs. L''ambition est claire : un appareil de la taille d''un hélicoptère de transport moyen, mais qui vole deux fois plus vite et deux fois plus loin.\n\n## Conception\nLe V-280 doit son nom à sa vitesse de croisière visée, 280 nœuds, soit 520 km/h. Contrairement au **V-22 Osprey**, ses moteurs restent fixes en bout d''aile : seuls les rotors et les arbres de transmission basculent. Un arbre de transmission court dans l''aile, dépourvue de flèche, si bien qu''un seul moteur peut entraîner les deux rotors en cas de panne. Commandes de vol électriques à triple redondance, empennage en V, aile d''un seul tenant en composite de fibre de carbone, train rentrant : l''appareil doit emporter quatre membres d''équipage et 14 soldats, qui débarquent par deux portes latérales de 1,8 m de large sous une aile placée haut.\n\n## Essais\nLe démonstrateur, immatriculé N280BH et motorisé par deux **General Electric T64**, effectue son premier vol le 18 décembre 2017 à Amarillo. Il vole en mode avion fin avril 2018, atteint sa vitesse de croisière cible de 280 nœuds en janvier 2019, puis 305 nœuds (565 km/h) en décembre 2020. Il est retiré en juin 2021 après 214 heures de vol et démonté pour l''inspection de ses organes internes. En décembre 2022, l''US Army le préfère au Defiant X de Sikorsky dans le programme **Future Long-Range Assault Aircraft**, destiné à remplacer l''UH-60 Black Hawk ; le Government Accountability Office rejette la réclamation de Sikorsky.\n\n## Place dans l''histoire\nLe V-280 prolonge la lignée des convertibles de Bell, du **XV-15** au V-22. Désigné YMV-75A en novembre 2024, puis MV-75 en mai 2025, l''appareil de série reçoit en avril 2026 le nom de **Cheyenne II**, en hommage à l''AH-56 Cheyenne et au peuple cheyenne. Annoncé en octobre 2021, le Rolls-Royce AE 1107F, dérivé du moteur de l''Osprey, remplace le T64 du démonstrateur et fait passer la puissance de 5 000 à 7 000 ch. En avril 2024, des essais par un nombre limité d''utilisateurs étaient prévus en 2027 et 2028, pour un déploiement attendu en 2031.',
    E'## Genesis\n**Bell Helicopter** unveiled the V-280 Valor in 2013, at the Army Aviation Association of America show in Fort Worth, Texas. In October the **US Army** gave it a technology investment agreement under the **Joint Multi-Role** programme, the technology precursor to **Future Vertical Lift**; Bell had teamed with **Lockheed Martin**, responsible for avionics, sensors and weapons. In August 2014 the Army chose the V-280 and the Sikorsky-Boeing **SB-1 Defiant** to build demonstrators. The ambition was clear: an aircraft the size of a medium-lift helicopter, but flying twice as fast and twice as far.\n\n## Design\nThe V-280 takes its name from its target cruising speed, 280 knots or 520 km/h. Unlike the **V-22 Osprey**, its engines stay fixed at the wingtips: only the rotors and driveshafts tilt. A driveshaft runs through the straight wing, so that a single engine can drive both rotors if one fails. Triple-redundant fly-by-wire controls, a V-tail, a one-piece carbon-fibre composite wing and retractable landing gear: the aircraft was to carry a crew of four and 14 troops, who step out through two 1.8 m wide side doors under a high-set wing.\n\n## Testing\nThe demonstrator, registered N280BH and powered by two **General Electric T64** engines, made its first flight on 18 December 2017 at Amarillo. It flew in aeroplane mode at the end of April 2018, reached its 280-knot target cruising speed in January 2019, then 305 knots (565 km/h) in December 2020. It was decommissioned in June 2021 after 214 flight hours and dismantled so its internal components could be inspected. In December 2022 the US Army chose it over Sikorsky''s Defiant X in the **Future Long-Range Assault Aircraft** programme, intended to replace the UH-60 Black Hawk; the Government Accountability Office rejected Sikorsky''s protest.\n\n## Place in history\nThe V-280 extends Bell''s line of tiltrotors, from the **XV-15** to the V-22. Designated YMV-75A in November 2024, then MV-75 in May 2025, the production aircraft was named **Cheyenne II** in April 2026, honouring both the AH-56 Cheyenne and the Cheyenne people. Announced in October 2021, the Rolls-Royce AE 1107F, a derivative of the Osprey''s engine, replaces the demonstrator''s T64 and raises power from 5,000 to 7,000 hp. As of April 2024, limited user tests were planned for 2027 and 2028, with deployment expected in 2031.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '2013-01-01',
    '2017-12-18',
    NULL,
    565,
    3900,
    (SELECT id FROM manufacturer WHERE code = 'BEL'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Transport'),
    'En développement',
    'In development'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Bell V-280 Valor'), (SELECT id FROM tech WHERE name = 'Rotors basculants')),
((SELECT id FROM airplanes WHERE name = 'Bell V-280 Valor'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Bell V-280 Valor'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Bell V-280 Valor'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Bell V-280 Valor'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 15.4,
  wingspan          = NULL,
  height            = 7,
  wing_area         = NULL,
  empty_weight      = 8200,
  mtow              = 13608,
  service_ceiling   = 6000,
  climb_rate        = 23,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 4,

  -- Strate 2 : motorisation
  engine_name       = 'General Electric T64-GE-419 (6 000 ch)',
  engine_count      = 2,
  engine_type       = 'Turbomoteur à rotors basculants',
  engine_type_en    = 'Tiltrotor turboshaft',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **V-280 Valor** : démonstrateur unique N280BH, deux GE T64, premier vol le 18 décembre 2017, retiré en juin 2021 après 214 heures de vol\n- **AV-280** : variante d''attaque proposée par Bell et Lockheed Martin, capable de tirer roquettes, missiles et petits drones\n- **YMV-75A** : désignation attribuée par le département de la Défense en novembre 2024\n- **MV-75 Cheyenne II** : version de série, désignée en mai 2025 et baptisée en avril 2026, motorisée par le Rolls-Royce AE 1107F',
  variants_en       = E'- **V-280 Valor**: single demonstrator N280BH, two GE T64s, first flight on 18 December 2017, decommissioned in June 2021 after 214 flight hours\n- **AV-280**: attack variant proposed by Bell and Lockheed Martin, able to launch rockets, missiles and small drones\n- **YMV-75A**: designation given by the Department of Defense in November 2024\n- **MV-75 Cheyenne II**: production version, designated in May 2025 and named in April 2026, powered by the Rolls-Royce AE 1107F',

  -- Strate 4 : qualitatif
  nickname          = 'Valor',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Bell_V-280_Valor',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Bell_MV-75_Cheyenne_II',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Danazar',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Bell V-280 Valor';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Bell V-280 Valor';
