-- Hindustan Aeronautics HJT-16 Kiran
--
-- Photo : Surya Kiran aircraft over Vizag.jpg
--   licence CC BY-SA 4.0 — Drashokk
--   https://commons.wikimedia.org/wiki/File:Surya_Kiran_aircraft_over_Vizag.jpg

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
    'HAL HJT-16 Kiran',
    'HAL HJT-16 Kiran',
    'Hindustan Aeronautics HJT-16 Kiran',
    'Hindustan Aeronautics HJT-16 Kiran',
    'Le jet d''école de HAL, formateur des pilotes indiens depuis 1968 et monture des patrouilles Surya Kiran et Sagar Pawan',
    'HAL''s jet trainer, schooling Indian pilots since 1968 and mount of the Surya Kiran and Sagar Pawan teams',
    '/assets/airplanes/hal-hjt16-kiran.jpg',
    E'## Genèse\nL''**Indian Air Force** demande un nouvel avion d''entraînement intermédiaire à réaction pour ses pilotes. **Hindustan Aeronautics Limited** lui répond par un biplace classique, selon l''auteur **Chris Smith** étroitement inspiré du **BAC Jet Provost** britannique, et motorisé par un turboréacteur **Rolls-Royce Viper 11** de 11,1 kN. Le prototype vole le 4 septembre 1964. L''expérience profite ensuite à d''autres programmes : l''équipe de conception est redéployée sur le **HF-24 Marut**, le chasseur-bombardier national.\n\n## Conception\nLe **Kiran**, « rayon de lumière », vole à 695 km/h au niveau de la mer, monte à 9 150 m en vingt minutes et tient l''air 1 h 45 avec 1 137 litres de carburant interne. Les premiers avions, des Kiran Mk I de présérie, sont livrés à l''IAF en mars 1968 ; les suivants reçoivent un point d''emport sous chaque aile pour l''entraînement au tir et deviennent Kiran Mk IA, armés de bombes de 227 kg, de paniers de roquettes **SNEB** de 68 mm ou de nacelles de mitrailleuses. Dans les années 1970, HAL développe le **Kiran Mk II**, propulsé par un **Bristol Siddeley Orpheus** de 19 kN, avec quatre points d''emport et deux mitrailleuses de 7,62 mm dans le nez ; il vole le 30 juillet 1976 et est livré à partir de 1985. La production s''arrête en 1989.\n\n## Carrière opérationnelle\nDepuis 1968, l''IAF et la marine indienne y forment leurs pilotes après le passage sur avion de base, **HPT-32 Deepak** puis **Pilatus PC-7**. Quand les HPT-32 sont interdits de vol en 2009, le Kiran assure seul les deux premières phases de la formation des pilotes de chasse, au prix d''heures de vol réduites et d''avions prélevés sur la patrouille **Surya Kiran**, dissoute en février 2011. La patrouille de la marine, **Sagar Pawan**, vole elle aussi sur Kiran : le 3 mars 2010, un Mk II s''écrase sur un bâtiment de Hyderabad pendant le salon Indian Aviation, tuant ses deux pilotes et blessant quatre civils. En décembre 2018, l''Inde offre six Kiran à la Birmanie.\n\n## Place dans l''histoire\nPlus de cinquante ans après les premières livraisons, le Kiran est toujours là. Son successeur national, le **HJT-36 Sitara**, en développement depuis la fin des années 1990, n''était toujours pas en service en 2019 ; ce sont les **Hawk** construits sous licence par HAL depuis 2007 qui le remplacent peu à peu, y compris à la Surya Kiran. Un Kiran Mk II a été converti en avion optionnellement piloté, l''OMCA, pour le programme **CATS** de HAL, et l''IAF prévoit de retirer le type d''ici 2027.',
    E'## Genesis\nThe **Indian Air Force** called for a new intermediate jet trainer for its pilots. **Hindustan Aeronautics Limited** answered with a conventional two-seater, closely modelled according to author **Chris Smith** on the British **BAC Jet Provost**, and powered by an 11.1 kN **Rolls-Royce Viper 11** turbojet. The prototype flew on 4 September 1964. The experience then benefited other programmes: the design team was redeployed to the **HF-24 Marut**, the national fighter-bomber.\n\n## Design\nThe **Kiran**, “ray of light”, flies at 695 km/h at sea level, climbs to 9,150 m in twenty minutes and stays aloft for 1 hour 45 minutes on 1,137 litres of internal fuel. The first aircraft, pre-production Kiran Mk Is, were delivered to the IAF in March 1968; later ones received a hardpoint under each wing for weapons training and became Kiran Mk IAs, armed with 227 kg bombs, **SNEB** 68 mm rocket pods or machine-gun pods. In the 1970s HAL developed the **Kiran Mk II**, powered by a 19 kN **Bristol Siddeley Orpheus**, with four hardpoints and twin 7.62 mm machine guns in the nose; it flew on 30 July 1976 and was delivered from 1985. Production ended in 1989.\n\n## Operational career\nSince 1968 the IAF and the Indian Navy have trained their pilots on it after the basic stage, first on the **HPT-32 Deepak** then on the **Pilatus PC-7**. When the HPT-32s were grounded in 2009, the Kiran alone handled the first two stages of fighter pilot training, at the cost of fewer flying hours and of aircraft taken from the **Surya Kiran** display team, disbanded in February 2011. The navy''s team, **Sagar Pawan**, also flew Kirans: on 3 March 2010 a Mk II crashed into a building in Hyderabad during the Indian Aviation show, killing both crew and injuring four civilians. In December 2018 India donated six Kirans to Myanmar.\n\n## Place in history\nMore than fifty years after the first deliveries, the Kiran is still there. Its national successor, the **HJT-36 Sitara**, in development since the late 1990s, had still not entered service in 2019; it is the **Hawks** built under licence by HAL since 2007 that are gradually replacing it, including with the Surya Kiran team. One Kiran Mk II was converted into an optionally crewed aircraft, the OMCA, for HAL''s **CATS** programme, and the IAF plans to retire the type by 2027.',
    (SELECT id FROM countries WHERE code = 'IND'),
    NULL,
    '1964-09-04',
    '1968-03-01',
    695,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'HAL'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'), (SELECT id FROM tech WHERE name = 'Réacteur Rolls-Royce Viper')),
((SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'), (SELECT id FROM tech WHERE name = 'Réacteur Rolls-Royce Orpheus'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'), (SELECT id FROM armement WHERE name = 'SNEB 68 mm')),
((SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'), (SELECT id FROM armement WHERE name = 'Bombe lisse 250 kg'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.6,
  wingspan          = 10.7,
  height            = 3.64,
  wing_area         = 19.0,
  empty_weight      = 2560,
  mtow              = 4235,
  service_ceiling   = 9150,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Viper 11',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 11.12,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1964,
  production_end    = 1989,
  units_built       = 251,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Kiran Mk I** : version initiale à réacteur Viper 11, livrée à partir de mars 1968 ; 118 exemplaires\n- **Kiran Mk IA** : un point d''emport sous chaque aile pour l''entraînement au tir ; 72 exemplaires\n- **Kiran Mk II** : réacteur Orpheus, quatre points d''emport et deux mitrailleuses de 7,62 mm, premier vol le 30 juillet 1976 ; 61 exemplaires\n- **OMCA** : Kiran Mk II converti en avion optionnellement piloté pour le programme CATS de HAL',
  variants_en       = E'- **Kiran Mk I**: initial version with the Viper 11 engine, delivered from March 1968; 118 built\n- **Kiran Mk IA**: one hardpoint under each wing for weapons training; 72 built\n- **Kiran Mk II**: Orpheus engine, four hardpoints and twin 7.62 mm machine guns, first flight on 30 July 1976; 61 built\n- **OMCA**: Kiran Mk II converted into an optionally crewed aircraft for HAL''s CATS programme',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/HAL_HJT-16_Kiran',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/HAL_HJT-16_Kiran',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Drashokk',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'HAL HJT-16 Kiran';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'HAL HJT-16 Kiran';
