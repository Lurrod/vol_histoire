-- Canadair CC-109 Cosmopolitan
--
-- Photo : HP-1473 Canadair CL-66B (7488498840).jpg
--   licence CC BY-SA 3.0 — Aeroprints.com
--   https://commons.wikimedia.org/wiki/File:HP-1473_Canadair_CL-66B_(7488498840).jpg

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
    'Canadair CC-109 Cosmopolitan',
    'Canadair CC-109 Cosmopolitan',
    'Canadair CC-109 Cosmopolitan',
    'Canadair CC-109 Cosmopolitan',
    'Le bimoteur à turbopropulseurs qui transporta les personnalités de l''aviation canadienne jusqu''en 1994',
    'The turboprop twin that carried Canada''s air force VIPs until 1994',
    '/assets/airplanes/canadair-cc109-cosmopolitan.jpg',
    E'## Genèse\nEn 1958, l''Aviation royale canadienne (ARC) veut remplacer ses vieux **C-47 Dakota** par un appareil à turbines. Son choix se porte sur le **Vickers Viscount**, mais le gouvernement canadien s''y oppose. **Canadair** vient de reprendre le **Convair CV-440**, dont la production s''arrête à San Diego : elle a acquis les droits, les gabarits, l''outillage et trois appareils invendus. Elle propose une série de variantes de CV-540 propulsées par des turbopropulseurs **Napier Eland**, sous le numéro de projet **CL-66**.\n\n## Conception\nTrois versions sont étudiées : le CL-66A, avion de ligne de 48 à 64 passagers, le **CL-66B**, mixte fret et passagers pour une charge de 6 440 kg, et le CL-66C, qui consiste à remotoriser des CV-440 construits par Convair. Aucun CL-66A n''est construit. Les deux moteurs Eland de 3 500 ch équivalents entraînent des hélices à quatre pales de 4,11 m. L''avion mesure 24,84 m de long, avec le radar de nez, pour 32,11 m d''envergure, avec un équipage de trois ou quatre personnes. Le premier CL-66 à voler est un CL-66C, en février 1959 ; le CL-66B suit en janvier 1960.\n\n## Carrière opérationnelle\nCanadair ne décroche aucun contrat des grandes compagnies : l''avion est trop cher et ses concurrents sont plus performants. L''ARC en prend dix, surtout des CL-66B, désignés **CC-109 Cosmopolitan**, ou « Cosmo ». Le 412e Escadron les exploite de 1960 à 1994 à Ottawa (Uplands) comme avions de transport de personnalités, mais aussi en Europe pour le soutien du contingent canadien de l''OTAN, notamment à Lahr, et aux États-Unis pour les opérations canadiennes du NORAD. L''Eland se révèle peu fiable et moins puissant qu''annoncé : en 1966-1967, l''ARC fait installer des **Allison 501-D36**. Huit cellules sont remotorisées ; les deux dernières, restées à moteur Eland, sont réformées.\n\n## Place dans l''histoire\nLe CC-109 remplace les Dakota et les B-25 Mitchell dans le transport léger et devient l''avion de transport de personnalités de référence de l''ARC. Après une carrière qui court jusqu''aux années 1990, il cède la place au **CC-142 Dash 8** et au **CC-144 Challenger**. Faute de client civil, il reste un succès d''estime : le programme du CL-66 ne vivra que par la commande militaire.',
    E'## Genesis\nIn 1958 the Royal Canadian Air Force (RCAF) wanted to replace its ageing **C-47 Dakotas** with a turbine-powered aircraft. It chose the **Vickers Viscount**, but the Canadian government decided against it. **Canadair** had just taken over the **Convair CV-440**, whose production was ending in San Diego, acquiring the rights, jigs, tooling and three unsold aircraft. It offered a series of CV-540 variants powered by **Napier Eland** turboprops, under the project number **CL-66**.\n\n## Design\nThree versions were considered: the CL-66A, a 48 to 64-passenger airliner, the **CL-66B**, a cargo and passenger version with a payload of 6,440 kg, and the CL-66C, which re-engined Convair-built CV-440s. No CL-66A was built. The two Eland engines of 3,500 equivalent shaft horsepower each drive four-bladed propellers 4.11 m across. The aircraft is 24.84 m long, with its nose radar, on a 32.11 m wingspan, with a crew of three or four. The first CL-66 to fly was a CL-66C, in February 1959; the CL-66B followed in January 1960.\n\n## Operational career\nCanadair could not win a contract from any major airline: the aircraft was too expensive and rivals performed better. The RCAF took ten, mostly CL-66Bs, designated **CC-109 Cosmopolitan**, or "Cosmo". No. 412 Squadron flew them from 1960 to 1994 at Ottawa (Uplands) as VIP transports, but also in Europe supporting the Canadian NATO contingent, notably at Lahr, and in the United States supporting Canadian NORAD operations. The Eland proved unreliable and less powerful than promised: in 1966-1967 the RCAF had **Allison 501-D36** engines fitted. Eight airframes were re-engined; the last two, still Eland-powered, were scrapped.\n\n## Place in history\nThe CC-109 replaced the Dakota and the B-25 Mitchell in light transport and became the RCAF''s standard VIP aircraft. After a career running into the 1990s it gave way to the **CC-142 Dash 8** and the **CC-144 Challenger**. With no civil customer, it stayed a modest success: the CL-66 programme lived only through the military order.',
    (SELECT id FROM countries WHERE code = 'CAN'),
    '1958-01-01',
    '1960-01-01',
    '1960-01-01',
    550,
    2002,
    (SELECT id FROM manufacturer WHERE code = 'CDR'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Canadair CC-109 Cosmopolitan'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Canadair CC-109 Cosmopolitan'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 24.84,
  wingspan          = 32.11,
  height            = 8.59,
  wing_area         = 89.54,
  empty_weight      = 14666,
  mtow              = 24131,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Napier Eland NE1.6 Mk 504A (3 500 ch équivalents)',
  engine_count      = 2,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 10,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **CL-66A** : avion de ligne de 48 à 64 passagers, jamais construit\n- **CL-66B** : version mixte fret et passagers, base du CC-109 de l''ARC, premier vol en janvier 1960\n- **CL-66C** : conversion de CV-440 Convair, premier CL-66 à voler en février 1959\n- **CC-109 Allison** : huit appareils remotorisés en 1966-1967 avec des Allison 501-D36',
  variants_en       = E'- **CL-66A**: 48 to 64-passenger airliner, never built\n- **CL-66B**: cargo and passenger version, basis of the RCAF CC-109, first flew in January 1960\n- **CL-66C**: conversion of Convair CV-440s, the first CL-66 to fly in February 1959\n- **CC-109 Allison**: eight aircraft re-engined in 1966-1967 with Allison 501-D36 engines',

  -- Strate 4 : qualitatif
  nickname          = 'Cosmo',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Canadair_CC-109_Cosmopolitan',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Canadair_CC-109_Cosmopolitan',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Aeroprints.com',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Canadair CC-109 Cosmopolitan';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Canadair CC-109 Cosmopolitan';
