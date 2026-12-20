-- Lockheed MC-130 Combat Talon
--
-- Photo : 353d Special Operations Group MC-130H 88-0195 060609-F-1111A-001.jpg
--   licence Public domain — United States Air Force
--   https://commons.wikimedia.org/wiki/File:353d_Special_Operations_Group_MC-130H_88-0195_060609-F-1111A-001.jpg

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
    'MC-130 Combat Talon',
    'MC-130 Combat Talon',
    'Lockheed MC-130 Combat Talon',
    'Lockheed MC-130 Combat Talon',
    'Famille d''Hercules d''opérations spéciales qui infiltre commandos et ravitaille hélicoptères de nuit depuis le Vietnam',
    'Special-operations Hercules family that infiltrates commandos and refuels helicopters at night, from Vietnam onwards',
    '/assets/airplanes/lockheed-mc130.jpg',
    E'## Genèse\nFin 1964, le bureau **Big Safari** de l''US Air Force cherche un appareil qui pénètre de nuit et à basse altitude derrière les lignes ennemies pour les forces spéciales du **MACV-SOG** au Vietnam, car les six **C-123B** du projet Duck Hook se sont révélés insuffisants. Lockheed Air Services, à Ontario (Californie), transforme des **C-130E** : deux appareils d''essai, puis quatorze avions de série achetés en 1965. Peints d''un noir peu réfléchissant pour le radar, surnommés « Blackbirds », ils reçoivent en 1967 le nom de **Combat Talon**, et le premier vol d''un MC-130 date de 1966.\n\n## Conception\nLe Combat Talon se distingue du Hercules de transport par son équipement : un radar de suivi de terrain dérivé de celui du RF-4C, qui permet de voler de nuit et par tous les temps en évitant les défenses ennemies connues, des contre-mesures électroniques et infrarouges, et le système de récupération **Fulton**. Un ballon à l''hélium porte un filin que la fourche du nez accroche pour hisser une personne ou une charge à bord, système retiré en 1998. Dans les années 1980, le **MC-130H Combat Talon II**, tiré du C-130H, ajoute le GPS et le vol à 76 m d''altitude par mauvais temps. Les **Combat Shadow** (MC-130P) ravitaillent les hélicoptères de l''AFSOC, et le **MC-130J Commando II**, premier Hercules conçu pour les opérations spéciales, vole le 22 avril 2011.\n\n## Carrière opérationnelle\nLe Combat Talon entre en action au Vietnam le 1er septembre 1966, depuis Nha Trang : il largue des tracts, infiltre et ravitaille des forces spéciales, seul, à basse altitude et de nuit, et deux appareils guident le raid de Son Tay le 21 novembre 1970. En octobre 1983, cinq Talon larguent les Rangers sur l''aéroport de Pointe-Salines, à la Grenade. En décembre 1989, trois MC-130E posent des Rangers à Rio Hato, au Panama. Pendant la guerre du Golfe, ils effectuent un tiers des largages et lâchent onze bombes BLU-82B de nuit sur les positions irakiennes. En octobre 2001, quatre Talon II déposent 199 Rangers sur un terrain près de Kandahar, en Afghanistan. Le 22 mars 2003, six Talon II infiltrent des détachements des forces spéciales dans le nord de l''Irak, au terme d''une mission de quinze heures.\n\n## Place dans l''histoire\nLe MC-130E est retiré en avril 2013, le MC-130P en mai 2015 et le dernier MC-130H le 2 avril 2023, remplacés par le MC-130J : soixante-quatre sont livrés entre 2011 et janvier 2025. Les MC-130W, convertis en 2010 en canonnières provisoires, deviennent en 2012 des AC-130W Stinger II. Les Combat Talon ont ainsi suivi, de la nuit vietnamienne aux montagnes afghanes, les opérations spéciales américaines.',
    E'## Genesis\nIn late 1964 the US Air Force''s **Big Safari** office looked for an aircraft that could penetrate behind enemy lines at night and at low level for the **MACV-SOG** special forces in Vietnam, since the six **C-123Bs** of Project Duck Hook had proved inadequate. Lockheed Air Services at Ontario, California, modified **C-130Es**: two testbeds, then fourteen production aircraft bought in 1965. Painted in a low-radar-reflectivity black and nicknamed "Blackbirds", they were named **Combat Talon** in 1967, and the first flight of an MC-130 dates from 1966.\n\n## Design\nThe Combat Talon differs from the transport Hercules in its equipment: a terrain-following radar adapted from the RF-4C''s, allowing flight at night and in all weather while avoiding known enemy defences, electronic and infrared countermeasures, and the **Fulton** recovery system. A helium balloon lifted a line that a yoke on the nose snagged to haul a person or cargo aboard; the system was removed in 1998. In the 1980s the **MC-130H Combat Talon II**, built from the C-130H, added GPS and flight at 76 m in bad weather. The **Combat Shadows** (MC-130P) refuel AFSOC helicopters, and the **MC-130J Commando II**, the first Hercules designed for special operations, flew on 22 April 2011.\n\n## Operational career\nThe Combat Talon went into action in Vietnam on 1 September 1966, from Nha Trang: it dropped leaflets and infiltrated and resupplied special forces, alone, at low level and at night, and two aircraft guided the Son Tay raid on 21 November 1970. In October 1983 five Talons dropped Rangers onto Point Salines airport in Grenada. In December 1989 three MC-130Es landed Rangers at Rio Hato in Panama. In the Gulf War they flew one third of all airdrops and dropped eleven BLU-82B bombs at night on Iraqi positions. In October 2001 four Talon IIs put 199 Rangers onto an airfield near Kandahar in Afghanistan. On 22 March 2003 six Talon IIs infiltrated special forces detachments into northern Iraq on a fifteen-hour mission.\n\n## Place in history\nThe MC-130E retired in April 2013, the MC-130P in May 2015 and the last MC-130H on 2 April 2023, replaced by the MC-130J: sixty-four were delivered between 2011 and January 2025. The MC-130Ws, converted in 2010 into interim gunships, became AC-130W Stinger IIs in 2012. From the Vietnamese night to the Afghan mountains, the Combat Talons have followed American special operations.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1964-12-01',
    '1966-01-01',
    '1966-09-01',
    NULL,
    4828,
    (SELECT id FROM manufacturer WHERE code = 'LOC'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Transport'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM tech WHERE name = 'Radar de suivi de terrain')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM tech WHERE name = 'Récupération en vol')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM tech WHERE name = 'Système de ravitaillement en vol'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM missions WHERE name = 'Largage de troupes')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM missions WHERE name = 'Ravitaillement en vol')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM wars WHERE name = 'Guerre du Vietnam')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM wars WHERE name = 'Invasion de la Grenade')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM wars WHERE name = 'Invasion du Panama')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM wars WHERE name = 'Guerre du Golfe')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan')),
((SELECT id FROM airplanes WHERE name = 'MC-130 Combat Talon'), (SELECT id FROM wars WHERE name = 'Guerre d''Irak'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 29.79,
  wingspan          = 40.41,
  height            = 11.84,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 74389,
  service_ceiling   = 8534,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 5,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce AE 2100D3 (4 591 ch, MC-130J)',
  engine_count      = 4,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1966,
  production_end    = 2025,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **MC-130E Combat Talon I** : version d''origine, 18 C-130E transformés, retirée en avril 2013\n- **MC-130H Combat Talon II** : tirée du C-130H, 24 exemplaires, dernier retiré le 2 avril 2023\n- **MC-130P Combat Shadow** : ravitailleur d''hélicoptères des forces spéciales, retiré par l''AFSOC en mai 2015\n- **MC-130W Combat Spear / Dragon Spear** : douze appareils à partir de 2006, convertis en canonnières, devenus AC-130W Stinger II en 2012\n- **MC-130J Commando II** : version neuve dérivée du KC-130J, 64 livrés entre 2011 et janvier 2025',
  variants_en       = E'- **MC-130E Combat Talon I**: original version, 18 C-130Es converted, retired in April 2013\n- **MC-130H Combat Talon II**: derived from the C-130H, 24 built, last retired on 2 April 2023\n- **MC-130P Combat Shadow**: special-forces helicopter tanker, retired by AFSOC in May 2015\n- **MC-130W Combat Spear / Dragon Spear**: twelve aircraft from 2006, converted into gunships, redesignated AC-130W Stinger II in 2012\n- **MC-130J Commando II**: new-build version derived from the KC-130J, 64 delivered between 2011 and January 2025',

  -- Strate 4 : qualitatif
  nickname          = 'Combat Talon',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lockheed_MC-130',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lockheed_MC-130',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'MC-130 Combat Talon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'MC-130 Combat Talon';
