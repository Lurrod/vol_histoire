-- Martin RB-57D Canberra
--
-- Photo : WB-57D and B-57A in flight 1950s.jpg
--   licence Public domain — USAF
--   https://commons.wikimedia.org/wiki/File:WB-57D_and_B-57A_in_flight_1950s.jpg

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
    'Martin RB-57D Canberra',
    'Martin RB-57D Canberra',
    'Martin RB-57D Canberra',
    'Martin RB-57D Canberra',
    'Canberra à aile géante collée plutôt que rivetée, envoyé dans la stratosphère avant le U-2',
    'A Canberra with a giant glued rather than riveted wing, sent into the stratosphere before the U-2',
    '/assets/airplanes/rb57d-canberra.jpg',
    E'## Genèse\nEn décembre 1952, une étude de l''US Air Force réclame un avion de reconnaissance à réaction capable d''opérer à 20 000 m avec un rayon d''action de 3 700 km ; une vitesse subsonique suffit, et l''armement défensif est jugé inutile. Le projet, mené dans un grand secret sous le nom de code **Bald Eagle**, part du **B-57 Canberra**, le bombardier britannique que **Martin** produit sous licence. Le premier RB-57D vole en novembre 1955, et les livraisons commencent en avril 1956 au 4025th Strategic Reconnaissance Squadron du Strategic Air Command, opérationnel 120 jours plus tard.\n\n## Conception\nLa voilure est méconnaissable : l''envergure gagne 13 m pour atteindre 32 m, la corde s''élargit, et deux **Pratt & Whitney J57** remplacent les Wright J65. Tout est sacrifié au poids : réservoirs de fuselage, soute et armement disparaissent, et l''aile en nid d''abeilles, collée pour éviter le poids des rivets, devient un réservoir intégral à la peau si fine qu''un outil tombé peut l''endommager. L''avion décolle à mi-puissance, grimpe à 15 000 m en quinze minutes et tient environ sept heures, deux fois plus qu''un B-57, son pilote en scaphandre pressurisé. Les vingt exemplaires se répartissent entre monoplaces de photographie, avions ravitaillables en vol, un appareil à radar latéral et six biplaces d''écoute électronique.\n\n## Carrière opérationnelle\nDès la fin de 1956, des RB-57D opèrent depuis Yokota, au Japon, et Eielson, en Alaska, au-dessus de la Chine et autour du Kamtchatka ; le 15 décembre 1956, trois d''entre eux survolent Vladivostok. D''autres, basés à Rhein-Main à partir de 1957, longent la frontière est-allemande et la Baltique, tandis qu''une unité de Kirtland prélève de 1957 à 1963 les particules des essais nucléaires. En 1959, la CIA confie deux ou trois appareils à des pilotes nationalistes chinois à Taïwan : le 7 octobre, le RB-57D du capitaine **Wang Ying-chin** est abattu par un missile **SA-2**, la première victoire jamais obtenue par un missile sol-air.\n\n## Place dans l''histoire\nL''aile, prévue pour 500 heures de vol seulement, cède : après deux ruptures à l''atterrissage, puis la perte d''une aile à 15 000 m au-dessus de Dayton en 1964, tous les survivants sont cloués au sol. Martin renforce les ailes de ceux qui, devenus **EB-57D**, servent de cibles de contre-mesures électroniques pour l''Air Defense Command jusqu''en juillet 1979. Pionnier de la reconnaissance stratosphérique, le RB-57D est vite supplanté par le **U-2** de Lockheed, jugé plus capable, et son principe est repris par le **RB-57F**, à l''aile encore plus grande.',
    E'## Genesis\nIn December 1952 a US Air Force study called for a jet reconnaissance aircraft able to operate at 20,000 m with a radius of 3,700 km; subsonic speed was acceptable and defensive armament was judged unnecessary. The project, run in great secrecy under the code name **Bald Eagle**, started from the **B-57 Canberra**, the British bomber built under licence by **Martin**. The first RB-57D flew in November 1955, and deliveries began in April 1956 to the 4025th Strategic Reconnaissance Squadron of Strategic Air Command, operational 120 days later.\n\n## Design\nThe wing was unrecognisable: the span grew by 13 m to 32 m, the chord was widened, and two **Pratt & Whitney J57**s replaced the Wright J65s. Everything was sacrificed to weight: fuselage tanks, bomb bay and armament were removed, and the honeycomb wing, glued to avoid the weight of rivets, became an integral tank with a skin so thin that a dropped tool could damage it. The aircraft took off at half power, climbed to 15,000 m in fifteen minutes and stayed up for about seven hours, twice as long as a B-57, its pilot in a full pressure suit. The twenty aircraft were split between single-seat photo aircraft, in-flight refuelling aircraft, one side-looking radar aircraft and six two-seat electronic ferrets.\n\n## Operational career\nFrom late 1956 RB-57Ds operated from Yokota in Japan and Eielson in Alaska, over China and around Kamchatka; on 15 December 1956 three of them overflew Vladivostok. Others, based at Rhein-Main from 1957, flew along the East German border and over the Baltic, while a unit at Kirtland sampled nuclear test debris from 1957 to 1963. In 1959 the CIA handed two or three aircraft to Chinese Nationalist pilots on Taiwan: on 7 October the RB-57D of Captain **Wang Ying-chin** was shot down by an **SA-2** missile, the first successful shoot-down ever achieved by a surface-to-air missile.\n\n## Place in history\nThe wing, designed for only 500 flight hours, gave way: after two failures on landing, then the loss of a wing at 15,000 m over Dayton in 1964, all survivors were grounded. Martin strengthened the wings of those that, as **EB-57D**s, served as electronic countermeasures targets for Air Defense Command until July 1979. A pioneer of stratospheric reconnaissance, the RB-57D was soon overtaken by Lockheed''s **U-2**, judged more capable, and its concept was carried on by the **RB-57F**, with an even larger wing.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1952-12-01',
    '1955-11-03',
    '1956-04-01',
    966,
    3200,
    (SELECT id FROM manufacturer WHERE code = 'MAR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM tech WHERE name = 'Conception aérodynamique pour haute altitude')),
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM tech WHERE name = 'Système de ravitaillement en vol')),
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré')),
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM missions WHERE name = 'Guerre électronique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), (SELECT id FROM wars WHERE name = 'Guerre froide'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 20.1,
  wingspan          = 32.3,
  height            = 4.7,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 26760,
  service_ceiling   = 21300,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney J57-P-9',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 44.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 20,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **RB-57D (groupe A, modèle 294)** : six monoplaces de reconnaissance photographique à quatre caméras\n- **RB-57D (groupe B, modèle 744)** : sept monoplaces ravitaillables en vol\n- **RB-57D-1** : exemplaire unique de reconnaissance radar, à radar latéral AN/APQ-56 et sans caméras\n- **RB-57D-2 (modèle 796)** : six biplaces d''écoute électronique, pilote et officier de guerre électronique\n- **EB-57D** : douze avions convertis en cibles de contre-mesures pour l''Air Defense Command, derniers retirés en 1979',
  variants_en       = E'- **RB-57D (Group A, Model 294)**: six single-seat photo reconnaissance aircraft with four cameras\n- **RB-57D (Group B, Model 744)**: seven single-seaters with in-flight refuelling\n- **RB-57D-1**: single radar reconnaissance aircraft, with AN/APQ-56 side-looking radar and no cameras\n- **RB-57D-2 (Model 796)**: six two-seat electronic ferrets, pilot and electronic warfare officer\n- **EB-57D**: twelve aircraft converted into countermeasures targets for Air Defense Command, the last retired in 1979',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Martin_RB-57D_Canberra',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Martin RB-57D Canberra';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Martin RB-57D Canberra';
