-- Martin/General Dynamics RB-57F Canberra
--
-- Photo : General Dynamics RB-57F Canberra take off (SN 63-13291) 061031-F-1234P-021.jpg
--   licence Public domain — U.S. Air Force
--   https://commons.wikimedia.org/wiki/File:General_Dynamics_RB-57F_Canberra_take_off_(SN_63-13291)_061031-F-1234P-021.jpg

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
    'General Dynamics RB-57F Canberra',
    'General Dynamics RB-57F Canberra',
    'Martin/General Dynamics RB-57F Canberra',
    'Martin/General Dynamics RB-57F Canberra',
    'B-57 reconstruit avec 37 m d''envergure, espion des années 1960 devenu laboratoire volant de la NASA',
    'A B-57 rebuilt with a 37 m wingspan, a 1960s spy plane turned NASA flying laboratory',
    '/assets/airplanes/rb57f-canberra.jpg',
    E'## Genèse\nEn 1962, le Pakistan expulse de Peshawar un détachement de l''US Navy qui écoutait l''Union soviétique mais violait trop souvent les espaces aériens interdits. L''US Air Force y envoie en janvier 1963 deux B-57B modifiés en urgence, puis son bureau **Big Safari** lance le projet **Pee Wee III** : un avion de haute altitude plus performant que le **RB-57D**, dont certains sont cloués au sol par des ruptures de longeron. La division de Fort Worth de **General Dynamics**, qui entretient déjà les RB-57D, obtient le contrat. Le prototype vole le 23 juin 1963 à Edwards.\n\n## Conception\nDu B-57B, il ne reste que le fuselage et l''empennage horizontal. L''aile, calculée par ordinateur, dépasse 37 m d''envergure, avec des panneaux en nid d''abeilles d''aluminium et de fibre de verre et aucun volet ; la dérive double de surface. Deux turboréacteurs double flux **Pratt & Whitney TF33** offrent plus du double de la poussée du B-57B, complétés par deux turboréacteurs **J60** en nacelles, allumés au-dessus de 12 000 m pour gagner 600 à 900 m. Selon la mission, il emporte récepteurs d''écoute, préleveurs de poussières nucléaires ou caméras à longue focale. Vingt et un B-57 sont ainsi reconstruits de 1963 à 1967, pour environ 1,5 million de dollars chacun.\n\n## Carrière opérationnelle\nOfficiellement, le RB-57F sert à la reconnaissance météorologique : il prélève dans la haute atmosphère les débris des essais nucléaires, chinois surtout. Quatre exemplaires, basés à Yokota et à Rhein-Main, font pourtant du renseignement stratégique. Les deux prototypes, pilotés par l''armée de l''air pakistanaise, captent depuis Peshawar la télémétrie des champs de tir soviétiques ; pendant la guerre indo-pakistanaise de 1965, l''un d''eux est endommagé, et les sources divergent : touché par deux missiles **SA-2** après des reconnaissances quotidiennes au-dessus des bases indiennes selon un premier récit, atteint au sol lors d''un raid indien le 7 septembre selon un ancien commandant de Big Safari. Le 14 décembre 1965, le second prototype disparaît au-dessus de la mer Noire, peut-être abattu par un missile.\n\n## Place dans l''histoire\nRebaptisés **WB-57F** en 1968, minés par des fissures, les avions de l''Air Force sont retirés entre 1972 et 1974. La NASA en reprend quatre pour la recherche à haute altitude, du suivi des lancements de la navette aux relevés miniers en Afghanistan en 2007. En 2026, trois WB-57F restent les seuls B-57 encore en état de vol ; l''un est immobilisé après un atterrissage train rentré le 27 janvier, un autre participe le 10 avril au suivi de la rentrée d''Artemis II.',
    E'## Genesis\nIn 1962 Pakistan expelled from Peshawar a US Navy listening detachment that was monitoring the Soviet Union but violated restricted airspace too often. In January 1963 the US Air Force sent two hastily modified B-57Bs, then its **Big Safari** office launched the **Pee Wee III** project: a high-altitude aircraft outperforming the **RB-57D**, several of which had been grounded by wing spar failures. **General Dynamics**'' Fort Worth division, already maintaining the RB-57D, won the contract. The prototype flew on 23 June 1963 at Edwards.\n\n## Design\nOf the B-57B only the fuselage and horizontal tail remained. The computer-designed wing spanned more than 37 m, with aluminium and fibreglass honeycomb panels and no flaps; the fin doubled in area. Two **Pratt & Whitney TF33** turbofans gave more than twice the thrust of the B-57B, supplemented by two podded **J60** turbojets, air-started above 12,000 m to gain 600 to 900 m of altitude. Depending on the mission, the aircraft carried listening receivers, nuclear debris sampling systems or very long focal-length cameras. Twenty-one B-57s were rebuilt this way from 1963 to 1967, at about $1.5 million each.\n\n## Operational career\nOfficially, the RB-57F flew weather reconnaissance, sampling debris from nuclear tests, mostly Chinese, in the upper atmosphere. Four aircraft, based at Yokota and Rhein-Main, were nevertheless dedicated to strategic reconnaissance. The two prototypes, flown by the Pakistan Air Force, collected telemetry from Soviet missile ranges from Peshawar; during the Indo-Pakistani War of 1965 one of them was damaged, and accounts diverge: hit by two **SA-2** missiles after daily reconnaissance over Indian airfields according to an early version, struck on the ground during an Indian raid on 7 September according to a former Big Safari commander. On 14 December 1965 the second prototype vanished over the Black Sea, possibly shot down by a Soviet missile.\n\n## Place in history\nRedesignated **WB-57F** in 1968 and plagued by spar cracks, the Air Force aircraft were retired between 1972 and 1974. NASA took over four for high-altitude research, from tracking Space Shuttle launches to mineral surveys in Afghanistan in 2007. In 2026 three WB-57Fs remain the only B-57s still flying; one has been grounded since a gear-up landing on 27 January, while another helped track the re-entry of Artemis II on 10 April.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1962-01-01',
    '1963-06-23',
    '1964-01-01',
    760,
    4600,
    (SELECT id FROM manufacturer WHERE code = 'GD'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM tech WHERE name = 'Conception aérodynamique pour haute altitude')),
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM tech WHERE name = 'Système de caméra intégré'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM missions WHERE name = 'Guerre électronique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM wars WHERE name = 'Guerre froide')),
((SELECT id FROM airplanes WHERE name = 'General Dynamics RB-57F Canberra'), (SELECT id FROM wars WHERE name = 'Guerre indo-pakistanaise de 1965'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 20.8,
  wingspan          = 37.34,
  height            = 6.25,
  wing_area         = 185.8,
  empty_weight      = NULL,
  mtow              = 32659,
  service_ceiling   = 18000,
  climb_rate        = 30.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney TF33-P-11A (+ 2 turboréacteurs d''appoint Pratt & Whitney J60-P-9)',
  engine_count      = 4,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 69.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1963,
  production_end    = 1967,
  units_built       = 21,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **Pee Wee III** : deux prototypes d''écoute de télémétrie, envoyés au Pakistan en 1964\n- **Rivet Chip** (d''abord First Chip) : conversions de B-57B, livrées au rythme d''une par mois en 1964\n- **Rivet Slice** (d''abord Second Slice) : quatre RB-57D reconstruits, à caméras dissimulées, voués au renseignement\n- **Ex-RB-57A** : trois dernières conversions, livrées en mars 1967, avec sonde de prélèvement Mk III en soute\n- **WB-57F** : désignation de tous les survivants à partir de 1968 ; trois en service à la NASA en 2026',
  variants_en       = E'- **Pee Wee III**: two telemetry-listening prototypes, sent to Pakistan in 1964\n- **Rivet Chip** (originally First Chip): B-57B conversions, delivered at one a month in 1964\n- **Rivet Slice** (originally Second Slice): four rebuilt RB-57Ds with concealed cameras, dedicated to intelligence\n- **Ex-RB-57A**: the last three conversions, delivered in March 1967, with a Mk III impact probe in the bomb bay\n- **WB-57F**: designation of all survivors from 1968; three in NASA service in 2026',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Martin/General_Dynamics_RB-57F_Canberra',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Martin/General_Dynamics_RB-57F_Canberra',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'General Dynamics RB-57F Canberra';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'General Dynamics RB-57F Canberra';
