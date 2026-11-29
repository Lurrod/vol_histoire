-- Short SB.5
--
-- Photo : Short SB5 ‘WG768’ (40077349053).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Short_SB5_%E2%80%98WG768%E2%80%99_(40077349053).jpg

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
    'Short SB.5',
    'Short SB.5',
    'Short SB.5',
    'Short SB.5',
    'Banc d''essai à flèche réglable au sol qui donna raison à English Electric sur la formule du Lightning',
    'Research aircraft with ground-adjustable sweep that proved English Electric right on the Lightning layout',
    '/assets/airplanes/short-sb5.jpg',
    E'## Genèse\nÀ la fin des années 1940, le **Royal Aircraft Establishment** et **English Electric** divergent sur la meilleure configuration du futur chasseur supersonique de la firme, le **P.1**, qui doit avoir une aile en flèche de 60° : personne n''a encore volé avec une telle flèche. Pour trancher, l''Air Ministry émet le besoin ER.100 et confie le 2 août 1950 à **Short Brothers and Harland**, à Belfast, la construction d''un avion de recherche capable d''essayer plusieurs configurations à basse vitesse. Conçu dès 1949, le SB.5 doit permettre une approche progressive de la formule, jusqu''à ressembler aérodynamiquement à une maquette du P.1 aux sept huitièmes.\n\n## Conception\nLe SB.5 est un monoplace à aile médiane, propulsé par un **Rolls-Royce Derwent 8** de 15,6 kN, au train fixe puisqu''il ne vole qu''à basse vitesse. Sa flèche peut être réglée au sol à 50°, 60° ou 69°, et son fuselage arrière est amovible : l''un porte l''empennage horizontal au sommet de la dérive, l''autre sous le fuselage, avec une incidence réglable en vol par commande électrique. Ses ailes en contreplaqué, à bords d''attaque et de fuite en alliage léger, le cantonnent aux basses vitesses : 500 km/h au maximum dans sa première configuration.\n\n## Essais\n**Tom Brooke-Smith**, chef pilote d''essai de Shorts, effectue le premier vol le 2 décembre 1952 à Boscombe Down avec une flèche de 50°. Les vols à 60° avec l''empennage en T commencent en juillet 1953, puis avec l''empennage bas en janvier 1954, afin de livrer des résultats avant le premier vol du P.1 : l''empennage en T se révèle insatisfaisant. Pour la dernière configuration, l''avion reçoit un siège éjectable Martin-Baker et un **Bristol Orpheus** plus puissant ; **Denis Tayler** vole le 18 octobre 1960 à RAE Bedford avec une flèche de 69°, la plus forte au monde à l''époque. En 1967, l''appareil rejoint l''**Empire Test Pilots'' School**, qui l''utilise pour initier ses élèves aux avions à aile très élancée.\n\n## Place dans l''histoire\nLes essais du SB.5 ont confirmé que la flèche et l''empennage bas choisis par English Electric étaient les bons, et le P.1 est devenu l''**English Electric Lightning**. Unique exemplaire, l''avion est exposé à partir de 1974 au musée de la Royal Air Force de Cosford, avec ses deux empennages. En décembre 2025, il a été transféré au musée de l''**Ulster Aviation Society**, à Long Kesh près de Lisburn, en Irlande du Nord, la province où il avait été construit.',
    E'## Genesis\nIn the late 1940s the **Royal Aircraft Establishment** and **English Electric** disagreed over the best layout for the company''s planned supersonic fighter, the **P.1**, which was to have a wing swept at 60°: nobody had yet flown with that much sweep. To settle the matter the Air Ministry issued requirement ER.100 and on 2 August 1950 awarded **Short Brothers and Harland** of Belfast a contract for a research aircraft able to try several layouts at low speed. Conceived in 1949, the SB.5 was to allow a gradual approach to the layout, until it resembled aerodynamically a seven-eighths scale model of the P.1.\n\n## Design\nThe SB.5 was a single-seat, mid-wing aircraft powered by a 15.6 kN **Rolls-Royce Derwent 8**, with a fixed undercarriage since it only flew at low speed. Its sweep could be set on the ground at 50°, 60° or 69°, and its rear fuselage was detachable: one carried the tailplane on top of the fin, the other below the fuselage, with incidence adjustable in flight by electric actuator. Its plywood wings, with light-alloy leading and trailing edges, kept it to low speeds: 500 km/h at most in its first configuration.\n\n## Testing\nShorts'' chief test pilot **Tom Brooke-Smith** made the first flight on 2 December 1952 at Boscombe Down with 50° of sweep. Flights at 60° with the T-tail began in July 1953, then with the low tail in January 1954, so that results would be ready before the P.1 first flew: the T-tail proved unsatisfactory. For the final configuration the aircraft received a Martin-Baker ejection seat and a more powerful **Bristol Orpheus**; **Denis Tayler** flew it with 69° of sweep at RAE Bedford on 18 October 1960, the greatest wing sweep in the world at the time. In 1967 the aircraft joined the **Empire Test Pilots'' School**, which used it to give students experience of slender-wing aircraft.\n\n## Place in history\nThe SB.5 trials confirmed that the sweep and low tailplane chosen by English Electric were right, and the P.1 became the **English Electric Lightning**. The only example built, the aircraft went on display in 1974 at the Royal Air Force Museum at Cosford, with both of its tails. In December 2025 it was moved to the **Ulster Aviation Society** museum at Long Kesh near Lisburn, in Northern Ireland, the province where it was built.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1949-01-01',
    '1952-12-02',
    NULL,
    500,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'SHO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Short SB.5'), (SELECT id FROM tech WHERE name = 'Aile à forte flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Short SB.5'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.94,
  wingspan          = 10.9,
  height            = 5.05,
  wing_area         = 30.66,
  empty_weight      = 4173,
  mtow              = 5443,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Derwent 8',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 15.6,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Flèche de 50°** : configuration du premier vol, le 2 décembre 1952\n- **Flèche de 60°** : maquette du P.1 aux sept huitièmes, avec empennage en T (1953) puis bas (1954)\n- **Flèche de 69°** : premier vol le 18 octobre 1960, avec siège éjectable et réacteur Bristol Orpheus\n- **Deux fuselages arrière** interchangeables, empennage au sommet de la dérive ou sous le fuselage',
  variants_en       = E'- **50° sweep**: configuration of the first flight, on 2 December 1952\n- **60° sweep**: seven-eighths scale model of the P.1, with T-tail (1953) then low tail (1954)\n- **69° sweep**: first flight on 18 October 1960, with ejection seat and Bristol Orpheus engine\n- **Two interchangeable rear fuselages**, tailplane on top of the fin or below the fuselage',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Short_SB.5',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Short SB.5';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Short SB.5';
