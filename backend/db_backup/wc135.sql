-- Boeing WC-135 Constant Phoenix
--
-- Photo : WC-135 Constant Phoenix tour and departure (7805826).jpg
--   licence Public domain — U.S. Air Force 100ARWPA by Tech. Sgt. Anthony Hetlage
--   https://commons.wikimedia.org/wiki/File:WC-135_Constant_Phoenix_tour_and_departure_(7805826).jpg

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
    'Boeing WC-135',
    'Boeing WC-135',
    'Boeing WC-135 Constant Phoenix',
    'Boeing WC-135 Constant Phoenix',
    'Le « renifleur » de l''US Air Force, qui traque dans l''atmosphère les débris des essais nucléaires',
    'The US Air Force''s ''sniffer'', hunting the atmosphere for the debris of nuclear tests',
    '/assets/airplanes/boeing-wc135.jpg',
    E'## Genèse\nEn décembre 1965, l''US Air Force met en service le **WC-135** pour remplacer ses **WB-50** dans la reconnaissance météorologique et le prélèvement d''échantillons atmosphériques. Dix avions de transport **C-135B** sont convertis et confiés au 55th Weather Reconnaissance Squadron, à McClellan, en Californie. Les deux missions cohabitent jusqu''en 1974 : en février, l''Air Force décide qu''à partir du 1er juillet les WC-135 ne serviront plus qu''aux prélèvements, ce qui met fin à la reconnaissance météo.\n\n## Conception\nLa cellule reste celle du C-135 ; tout tient dans l''équipement de collecte, qui permet à l''équipage de repérer en temps réel les nuages de débris radioactifs. Des dispositifs externes à circulation d''air retiennent les particules sur du papier filtre, tandis qu''un compresseur stocke des échantillons d''air dans des sphères à haute pression. La cabine de 33 places détecte sa propre contamination et filtre tout l''air entrant par deux systèmes surnommés « les poumons ». En mission, l''équipage se réduit aux pilotes, au navigateur et aux opérateurs des équipements spéciaux, pour limiter l''exposition aux radiations.\n\n## Carrière opérationnelle\nPendant la **guerre froide**, ces avions recueillent poussières et gaz pour le renseignement national, au service du traité d''interdiction partielle des essais nucléaires de 1963. En 1979, les WC-135B effectuent 25 sorties pour savoir si le double éclair détecté par un satellite **Vela** dans l''Atlantique Sud était un essai nucléaire, sans conclure ; en 1986, plusieurs sont déployés en Europe et en Alaska après la catastrophe de **Tchernobyl**. En octobre 2006, deux jours après l''essai annoncé par la Corée du Nord, un WC-135 parti de Kadena prélève des débris radioactifs compatibles avec une explosion nucléaire près de Punggye. En mars 2011, un WC-135W suit depuis l''Alaska la radioactivité rejetée par la centrale de **Fukushima**.\n\n## Place dans l''histoire\nAu début des années 1990, la flotte est réduite : un appareil devient banc d''essai pour le **RC-135**, un autre ouvre la lignée des **OC-135B Open Skies**, et seuls un WC-135W puis, à partir de 1998, un ancien EC-135C devenu WC-135C gardent la mission. Ce dernier est retiré en novembre 2020, après 56 ans de carrière, 29 680 heures de vol et 72 251 atterrissages. Trois **KC-135R** convertis par L3 Technologies prennent la relève sous le nom de WC-135R : le premier est livré le 11 juillet 2022, les deux autres en mai et en décembre 2023. Depuis Offutt, le « renifleur » poursuit ainsi une mission ouverte il y a plus de soixante ans.',
    E'## Genesis\nIn December 1965 the US Air Force brought the **WC-135** into service to replace its **WB-50s** in weather reconnaissance and atmospheric sampling. Ten **C-135B** transports were converted and assigned to the 55th Weather Reconnaissance Squadron at McClellan, California. The two missions ran side by side until 1974: in February the Air Force ordered that from 1 July the WC-135s would be used for sampling only, ending the weather reconnaissance role.\n\n## Design\nThe airframe remained that of the C-135; everything lay in the collection suite, which lets the crew detect radioactive debris clouds in real time. External flow-through devices trap particulates on filter paper, while a compressor stores whole-air samples in high-pressure spheres. The 33-seat cabin monitors its own contamination and filters all incoming air through two systems known as the ''lungs''. On operational sorties the crew is cut to the pilots, the navigator and the special-equipment operators, to limit radiation exposure.\n\n## Operational career\nThroughout the **Cold War** these aircraft gathered dust and gases for national intelligence, in support of the 1963 Limited Nuclear Test Ban Treaty. In 1979 WC-135Bs flew 25 sorties to find out whether a double flash detected by a **Vela** satellite over the South Atlantic was a nuclear test, without reaching a conclusion; in 1986 several were deployed to Europe and Alaska after the **Chernobyl** disaster. In October 2006, two days after North Korea''s announced test, a WC-135 operating from Kadena collected radioactive debris consistent with a nuclear explosion near Punggye. In March 2011 a WC-135W tracked from Alaska the radioactivity released by the **Fukushima** power plant.\n\n## Place in history\nIn the early 1990s the fleet was cut back: one aircraft became a testbed for the **RC-135**, another began the line of **OC-135B Open Skies** aircraft, and only a WC-135W and, from 1998, a former EC-135C turned WC-135C kept the mission. The latter was retired in November 2020 after a 56-year career, 29,680 flight hours and 72,251 landings. Three **KC-135Rs** converted by L3 Technologies took over as WC-135Rs: the first was delivered on 11 July 2022, the other two in May and December 2023. From Offutt, the ''sniffer'' thus carries on a mission begun more than sixty years ago.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    '1965-12-01',
    649,
    6400,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing WC-135'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'Boeing WC-135'), (SELECT id FROM tech WHERE name = 'Système de prélèvement atmosphérique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing WC-135'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing WC-135'), (SELECT id FROM wars WHERE name = 'Guerre froide'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 42.65,
  wingspan          = 39.88,
  height            = 12.8,
  wing_area         = 226,
  empty_weight      = NULL,
  mtow              = 136305,
  service_ceiling   = 12190,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'CFM International F108-CF-100 (WC-135R)',
  engine_count      = 4,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 96.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 14,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **WC-135B** : dix C-135B convertis, en service à partir de décembre 1965\n- **WC-135W** : le WC-135B 61-2667 modernisé dans les années 1990, sans poste de mécanicien navigant ; moteurs Pratt & Whitney TF33-P-5\n- **WC-135C** : ancien poste de commandement EC-135C 62-3582, converti en 1998, retiré en novembre 2020 ; moteurs TF33-P-9\n- **WC-135R** : trois KC-135R convertis par L3 Technologies, livrés de juillet 2022 à décembre 2023 ; moteurs CFM F108\n- **OC-135B Open Skies** : WC-135 convertis en avions d''observation, le premier en 1993',
  variants_en       = E'- **WC-135B**: ten converted C-135Bs, in service from December 1965\n- **WC-135W**: WC-135B 61-2667 upgraded in the 1990s, without a flight engineer position; Pratt & Whitney TF33-P-5 engines\n- **WC-135C**: former EC-135C command post 62-3582, converted in 1998, retired in November 2020; TF33-P-9 engines\n- **WC-135R**: three KC-135Rs converted by L3 Technologies, delivered from July 2022 to December 2023; CFM F108 engines\n- **OC-135B Open Skies**: WC-135s converted into observation aircraft, the first in 1993',

  -- Strate 4 : qualitatif
  nickname          = 'Constant Phoenix',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Boeing_WC-135_Constant_Phoenix',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_WC-135_Constant_Phoenix',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tech. Sgt. Anthony Hetlage, U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Boeing WC-135';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Boeing WC-135';
