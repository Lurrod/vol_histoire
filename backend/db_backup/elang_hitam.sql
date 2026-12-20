-- Indonesian Aerospace Elang Hitam (PUNA MALE)
--
-- Photo : Elang Hitam KX-0051TNI Fair 210925 (1).jpg
--   licence CC BY-SA 4.0 — Jauhsekali
--   https://commons.wikimedia.org/wiki/File:Elang_Hitam_KX-0051TNI_Fair_210925_(1).jpg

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
    'IAe Elang Hitam',
    'IAe Elang Hitam',
    'Indonesian Aerospace Elang Hitam (PUNA MALE)',
    'Indonesian Aerospace Elang Hitam (PUNA MALE)',
    'Le drone armé indonésien, abandonné en 2022 puis relancé, qui a enfin volé en juillet 2025',
    'Indonesia''s armed MALE drone, abandoned in 2022 then revived, which finally flew in July 2025',
    '/assets/airplanes/iae-elang-hitam.jpg',
    E'## Genèse\nEn 2015, la direction de la recherche et du développement du ministère indonésien de la Défense lance un drone armé de moyenne altitude et longue endurance, destiné à l''armée de l''air. Le programme porte d''abord le nom de **PUNA MALE**, avant de devenir **Elang Hitam** (« aigle noir »). Une première maquette de soufflerie est essayée en 2016, une seconde en 2018. Un consortium se forme en 2017 autour d''**Indonesian Aerospace** avec le BPPT, la direction générale du potentiel de défense, l''armée de l''air, l''Institut de technologie de Bandung et **PT LEN Industri** ; le LAPAN le rejoint en 2019.\n\n## Conception\nLe premier prototype est présenté le 30 décembre 2019 dans le hangar d''Indonesian Aerospace, à Bandung. Cinq prototypes sont prévus. L''appareil mesure 8,65 m de long pour 16 m d''envergure, pèse 1 300 kg au décollage et emporte 300 kg de charge ; il est propulsé par un Rotax 915 iS turbocompressé de 104 kW (139 ch). Les objectifs annoncés sont 30 heures d''autonomie et une performance comparable à celle du **CASC CH-4 Rainbow** chinois. Sont prévus au titre de l''armement une roquette de 70 mm et les bombes guidées turques **Roketsan MAM-L** et **MAM-C**.\n\n## Essais\nLe premier vol, prévu fin 2020, est repoussé à cause de la pandémie de Covid-19, puis tenté en décembre 2021 : il échoue. En septembre 2021, le BPPT et le LAPAN ont été absorbés par l''agence nationale BRIN. Le 15 septembre 2022, son président annonce l''abandon du développement militaire, faute d''accès à des technologies étrangères clés, et la réorientation vers un usage civil. En octobre 2024, le comité de politique de l''industrie de défense (KKIP) rétablit la vocation de drone de combat. Le vol inaugural a finalement lieu le 28 juillet 2025, à l''aéroport de Kertajati, dans l''ouest de Java.\n\n## Place dans l''histoire\nL''Elang Hitam reste un prototype : aucune commande de série n''est connue. Son parcours, entre abandon, relance et premier vol tardif, montre la difficulté, pour l''Indonésie, de développer seule un drone armé et d''en obtenir les composants critiques.',
    E'## Genesis\nIn 2015 the research and development department of Indonesia''s Ministry of Defence launched an armed medium-altitude long-endurance drone for the air force. The programme was first called **PUNA MALE**, before becoming **Elang Hitam** ("black eagle"). A first wind-tunnel model was tested in 2016 and a second in 2018. A consortium formed in 2017 around **Indonesian Aerospace** with BPPT, the Directorate General of Defence Potential, the air force, the Bandung Institute of Technology and **PT LEN Industri**; LAPAN joined it in 2019.\n\n## Design\nThe first prototype was rolled out on 30 December 2019 in Indonesian Aerospace''s hangar in Bandung. Five prototypes were planned. The aircraft is 8.65 m long with a 16 m wingspan, weighs 1,300 kg at take-off and carries a 300 kg payload; it is powered by a 104 kW (139 hp) turbocharged Rotax 915 iS. The announced goals are 30 hours of endurance and performance comparable to the Chinese **CASC CH-4 Rainbow**. Planned armament comprises a 70 mm rocket and the Turkish **Roketsan MAM-L** and **MAM-C** guided bombs.\n\n## Testing\nThe first flight, planned for late 2020, was delayed by the Covid-19 pandemic, then attempted in December 2021: it failed. In September 2021 BPPT and LAPAN were merged into the national agency BRIN. On 15 September 2022 its chairman announced that military development was discontinued, for lack of access to key foreign technologies, and that the aircraft would be repurposed for civilian use. In October 2024 the Defence Industry Policy Committee (KKIP) restored its role as a combat drone. The maiden flight finally took place on 28 July 2025 at Kertajati Airport, in western Java.\n\n## Place in history\nThe Elang Hitam remains a prototype: no series order is known. Its path, from cancellation to revival and a late first flight, shows how hard it is for Indonesia to develop an armed drone on its own and to obtain its critical components.',
    (SELECT id FROM countries WHERE code = 'IDN'),
    '2015-01-01',
    '2025-07-28',
    NULL,
    235,
    250,
    (SELECT id FROM manufacturer WHERE code = 'IPTN'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Drone de combat'),
    'En développement',
    'In development'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'IAe Elang Hitam'), (SELECT id FROM armement WHERE name = 'MAM-L'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAe Elang Hitam'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.65,
  wingspan          = 16,
  height            = 2.6,
  wing_area         = NULL,
  empty_weight      = 575,
  mtow              = 1300,
  service_ceiling   = 9144,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Rotax 915 iS turbocompressé (139 ch)',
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
  operators_count   = NULL,
  variants          = E'- **PUNA MALE** : nom du programme avant le baptême Elang Hitam.\n- **Elang Hitam militaire** : version de drone de combat, avec roquette de 70 mm et bombes guidées MAM-L et MAM-C prévues.\n- **Elang Hitam civil** : réorientation annoncée en septembre 2022, puis abandonnée en octobre 2024 au profit de la vocation militaire.',
  variants_en       = E'- **PUNA MALE**: programme name before the Elang Hitam designation.\n- **Military Elang Hitam**: combat drone version, with a 70 mm rocket and MAM-L and MAM-C guided bombs planned.\n- **Civil Elang Hitam**: repurposing announced in September 2022, then dropped in October 2024 in favour of the military role.',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Indonesian_Aerospace_Elang_Hitam',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Jauhsekali',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'IAe Elang Hitam';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAe Elang Hitam';
