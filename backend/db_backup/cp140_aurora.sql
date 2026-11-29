-- Lockheed CP-140 Aurora
--
-- Photo : Canadian Armed Forces fly by.jpg
--   licence CC BY 2.0 — uscglantarea
--   https://commons.wikimedia.org/wiki/File:Canadian_Armed_Forces_fly_by.jpg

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
    'Lockheed CP-140 Aurora',
    'Lockheed CP-140 Aurora',
    'Lockheed CP-140 Aurora',
    'Lockheed CP-140 Aurora',
    'Une cellule d''Orion, l''électronique du Viking : le chasseur de sous-marins du Grand Nord canadien',
    'An Orion airframe with Viking electronics: the submarine hunter of Canada''s far north',
    '/assets/airplanes/cp140-aurora.jpg',
    E'## Genèse\nAu début des années 1980, le Canada doit remplacer ses **CP-107 Argus** et tenir sa part des engagements anti-sous-marins de l''OTAN dans le nord-ouest de l''Atlantique. **Lockheed** lui propose un hybride : la cellule du **P-3 Orion**, elle-même tirée de l''avion de ligne Electra, et l''électronique du **S-3 Viking**, le chasseur de sous-marins embarqué de l''US Navy. Le premier CP-140 vole le 22 mars 1979 et entre en service en 1980. Son nom évoque la déesse romaine de l''aube et les aurores boréales du Grand Nord canadien.\n\n## Conception\nDe l''extérieur, l''Aurora ressemble au P-3C, à ses nacelles de détection électronique en bout d''aile près. À l''intérieur, il emporte deux jeux de systèmes de mission hérités du Viking : radar de recherche, détecteur d''anomalie magnétique, bouées acoustiques, caméra jour-nuit. Quatre turbopropulseurs **Allison T56** lui permettent de patrouiller plus de huit heures à 1 850 km de sa base, avec un équipage de 12 à 15 personnes. En 1991, à la fermeture de la chaîne du P-3 à Burbank, le Canada rachète trois cellules livrées sans équipement anti-sous-marin : ce sont les **CP-140A Arcturus**, consacrés à l''entraînement et à la surveillance côtière jusqu''en 2011.\n\n## Carrière opérationnelle\nPendant la guerre froide, les Aurora chassent les sous-marins pour l''OTAN et se déploient régulièrement de l''Alaska et Hawaï jusqu''à l''Islande et la Norvège. Ensuite, ils surveillent l''Arctique, la pêche étrangère, la contrebande et le trafic de drogue. Ils participent au blocus de la Yougoslavie lors de l''opération Sharp Guard et patrouillent en 2011 et 2012 les eaux libyennes pour faire respecter la zone d''exclusion aérienne. En janvier 2017, deux CP-140 de l''opération Impact surveillent le territoire tenu par l''État islamique. Depuis octobre 2018, ils contrôlent aussi l''application des sanctions de l''ONU contre la Corée du Nord, où des chasseurs chinois les interceptent de façon jugée dangereuse, notamment le 16 octobre 2023.\n\n## Place dans l''histoire\nLe programme de modernisation **AIMP**, lancé en 1998 pour tenir jusqu''en 2020, remplace par blocs le poste de pilotage, les communications, les capteurs et l''ordinateur de mission ; les avions modernisés deviennent des **CP-140M**, et le dernier bloc atteint sa pleine capacité à l''été 2024. Seul avion de renseignement stratégique du Canada, il vole ainsi bien au-delà de l''échéance prévue. Le 30 novembre 2023, Ottawa annonce l''achat de **P-8A Poseidon** ; quatre Aurora sont retirés entre 2023 et 2025, et les premières livraisons de leur successeur sont attendues à partir de 2027.',
    E'## Genesis\nIn the early 1980s Canada had to replace its **CP-107 Argus** fleet and meet its NATO anti-submarine commitments in the north-west Atlantic. **Lockheed** offered a hybrid: the airframe of the **P-3 Orion**, itself derived from the Electra airliner, with the electronics of the **S-3 Viking**, the US Navy''s carrier-based submarine hunter. The first CP-140 flew on 22 March 1979 and entered service in 1980. Its name recalls both the Roman goddess of dawn and the northern lights over Canada''s far north.\n\n## Design\nFrom the outside the Aurora looks much like the P-3C, apart from its wingtip electronic support measures pods. Inside, it carries two sets of mission systems inherited from the Viking: search radar, magnetic anomaly detector, sonobuoys and a day/night camera. Four **Allison T56** turboprops allow it to stay on patrol for more than eight hours 1,850 km from base, with a crew of 12 to 15. In 1991, when the P-3 line at Burbank closed, Canada bought three airframes delivered without anti-submarine equipment: the **CP-140A Arcturus**, used for training and coastal surveillance until 2011.\n\n## Operational career\nDuring the Cold War the Auroras hunted submarines for NATO, deploying regularly to Alaska, Hawaii, Iceland, the United Kingdom and Norway. Afterwards they turned to Arctic sovereignty, foreign fishing fleets, smuggling and drug trafficking. They took part in the blockade of Yugoslavia during Operation Sharp Guard and in 2011 and 2012 patrolled Libyan waters to help enforce the no-fly zone. In January 2017 two CP-140s of Operation Impact flew surveillance missions over territory held by the Islamic State. Since October 2018 they have also monitored United Nations sanctions against North Korea, where Chinese fighters have intercepted them in a manner judged unsafe, notably on 16 October 2023.\n\n## Place in history\nThe **AIMP** modernisation programme, launched in 1998 to keep the fleet viable until 2020, replaced the cockpit, communications, sensors and mission computer block by block; upgraded aircraft became **CP-140M**s, and the final block reached full capability in summer 2024. As Canada''s only strategic intelligence aircraft, the Aurora has thus flown well beyond its planned end date. On 30 November 2023 Ottawa announced the purchase of the **P-8A Poseidon**; four Auroras were retired between 2023 and 2025, and the first deliveries of their successor are expected from 2027.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1979-03-22',
    '1980-01-01',
    732,
    9300,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM tech WHERE name = 'Détecteur d''anomalie magnétique')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM armement WHERE name = 'Mk 46'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM missions WHERE name = 'Attaque antinavire'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM wars WHERE name = 'Guerre froide')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM wars WHERE name = 'Guerre de Yougoslavie')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM wars WHERE name = 'Intervention en Libye')),
((SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM wars WHERE name = 'Guerre contre l''État islamique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 35.61,
  wingspan          = 30.38,
  height            = 10.27,
  wing_area         = 120.8,
  empty_weight      = NULL,
  mtow              = NULL,
  service_ceiling   = 10700,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = 1852,
  crew              = 15,

  -- Strate 2 : motorisation
  engine_name       = 'Allison T56-A-14-LFE (4 910 ch)',
  engine_count      = 4,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 21,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **CP-140 Aurora** : version de patrouille maritime, cellule de P-3 et systèmes de mission du S-3 Viking (18 exemplaires)\n- **CP-140A Arcturus** : trois cellules sans équipement anti-sous-marin, pour l''entraînement et la surveillance côtière, retirées en 2011\n- **CP-140M** : Aurora modernisé par le programme AIMP (poste de pilotage numérique, capteurs, ordinateur de mission)\n- **Bloc IV** : radôme de télécommunications par satellite, contre-mesures infrarouges, liaison 16 ; pleine capacité à l''été 2024\n- **ASLEP** : nouvelles ailes et pièces de structure pour 14 avions, jusqu''à 15 000 heures de vol de plus par cellule',
  variants_en       = E'- **CP-140 Aurora**: maritime patrol version, P-3 airframe with S-3 Viking mission systems (18 aircraft)\n- **CP-140A Arcturus**: three airframes without anti-submarine equipment, for training and coastal surveillance, retired in 2011\n- **CP-140M**: Aurora upgraded under the AIMP programme (glass cockpit, sensors, mission computer)\n- **Block IV**: satellite communications radome, infrared countermeasures, Link 16; full capability in summer 2024\n- **ASLEP**: new wings and structural parts for 14 aircraft, up to 15,000 extra flight hours per airframe',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_CP-140_Aurora',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_CP-140_Aurora',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'uscglantarea, U.S. Coast Guard Atlantic Area',
  image_licence     = 'CC BY 2.0'
WHERE name = 'Lockheed CP-140 Aurora';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Lockheed CP-140 Aurora';
