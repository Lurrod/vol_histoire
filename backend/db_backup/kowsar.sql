-- HESA Kowsar
--
-- Photo : Hesa Kowsar Flying.jpg
--   licence CC BY 4.0 — Mizan Online
--   https://commons.wikimedia.org/wiki/File:Hesa_Kowsar_Flying.jpg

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
    'HESA Kowsar',
    'HESA Kowsar',
    'HESA Kowsar',
    'HESA Kowsar',
    'Cellule de F-5 et avionique numérique : le chasseur-école que l''Iran dit fabriqué à 100 % dans le pays',
    'An F-5 airframe with digital avionics: the fighter-trainer Iran calls 100 per cent home-made',
    '/assets/airplanes/hesa-kowsar.jpg',
    E'## Genèse\nLe 3 novembre 2018, à Ispahan, lors de la Journée de l''industrie de défense, le président **Hassan Rohani** inspecte le **Kowsar** et inaugure sa chaîne d''assemblage chez **HESA**, où au moins sept exemplaires sont en fabrication. Dévoilé en août, l''avion aurait effectué son premier vol le 21 août 2018. La presse iranienne le présente comme un chasseur de quatrième génération « fabriqué à 100 % » dans le pays, tout en reconnaissant qu''il est fondé sur le **Northrop F-5** américain.\n\n## Conception\nComme l''**Azarakhsh** et le **Saeqeh**, le Kowsar reprend la cellule du F-5 ; à la différence du Saeqeh et de sa double dérive, il conserve une dérive unique. La nouveauté est à l''intérieur : réseaux de données numériques, poste de pilotage à écrans, viseur tête haute, calculateurs balistiques et cartographie mobile. Selon l''Iran, son radar, un **Grifo** italien dans une version chinoise ou produite localement, porte à 93 km et engage deux cibles à la fois. Sept points d''emport acceptent 3 200 kg de charge, dont quatre missiles **Fatir**, copie du Sidewinder, ou douze bombes de 250 kg, et un canon de 20 mm complète l''armement. Deux réacteurs **Owj**, issus de la rétro-ingénierie du J85, le propulsent ; il existe en monoplace et en biplace.\n\n## Carrière opérationnelle\nLe 26 novembre 2018, le général de brigade **Abdolkarim Banitarafi**, chef de l''organisation des industries aéronautiques iraniennes (IAIO), annonce que l''Iran est prêt à l''exporter. Le 25 juin 2020, le ministère de la Défense annonce la livraison de trois nouveaux Kowsar à l''armée de l''air lors d''une cérémonie à Ispahan ; les images publiées les montrent dans une livrée non combattante. Les observateurs occidentaux le jugent peu efficace comme arme, mais utile pour former une nouvelle génération de pilotes de chasse iraniens.\n\n## Place dans l''histoire\nEn Israël, le ministre de la Défense **Avigdor Liberman** y voit une « réaction naturelle à une crise économique » née des sanctions américaines, tandis que le porte-parole **Ofir Gendelman** ironise sur un très vieil avion de guerre américain. Pour **Douglas Barrie**, chercheur à l''IISS, l''Iran a pu améliorer l''appareil en gardant la cellule de base, mais il bute sur l''approvisionnement en moteurs et en avionique. Le Kowsar résume la voie iranienne : faire durer une cellule connue en renouvelant ce qu''elle contient.',
    E'## Genesis\nOn 3 November 2018, in Isfahan, during Defence Industry Day, President **Hassan Rouhani** inspected the **Kowsar** and inaugurated its assembly line at **HESA**, where at least seven examples were being built. Unveiled in August, the aircraft had reportedly made its first flight on 21 August 2018. The Iranian press presented it as a fourth-generation fighter “100 per cent” made in the country, while acknowledging that it was based on the American **Northrop F-5**.\n\n## Design\nLike the **Azarakhsh** and the **Saeqeh**, the Kowsar uses the F-5 airframe; unlike the twin-finned Saeqeh, it keeps a single fin. What is new lies inside: digital data networks, a glass cockpit, a head-up display, ballistic computers and mobile mapping. According to Iran, its radar, an Italian **Grifo** in a Chinese or locally produced version, has a range of 93 km and can engage two targets at once. Seven hardpoints take 3,200 kg of stores, including four **Fatir** missiles, a copy of the Sidewinder, or twelve 250 kg bombs, and a 20 mm cannon completes the armament. Two **Owj** engines, reverse-engineered from the J85, power it; it exists in single-seat and two-seat versions.\n\n## Operational career\nOn 26 November 2018, Brigadier General **Abdolkarim Banitarafi**, head of the Iran Aviation Industries Organization (IAIO), announced that Iran was ready to export it. On 25 June 2020 the Ministry of Defence announced the delivery of three new Kowsars to the air force at a ceremony in Isfahan; the published images showed them in non-combat colours. Western observers judged it ineffective as a weapon but useful for training a new generation of Iranian fighter pilots.\n\n## Place in history\nIn Israel, Defence Minister **Avigdor Liberman** saw it as a “natural reaction to an economic crisis” brought on by US sanctions, while spokesman **Ofir Gendelman** mocked a very old American warplane. For **Douglas Barrie**, a fellow at the IISS, Iran may have upgraded the aircraft while keeping the basic airframe, but it struggles to source engines and avionics. The Kowsar sums up the Iranian approach: keep a known airframe flying while renewing what it carries.',
    (SELECT id FROM countries WHERE code = 'IRN'),
    NULL,
    '2018-08-21',
    '2020-06-25',
    1700,
    1100,
    (SELECT id FROM manufacturer WHERE code = 'HESA'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Kowsar'), (SELECT id FROM tech WHERE name = 'Aile en flèche légère')),
((SELECT id FROM airplanes WHERE name = 'HESA Kowsar'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'HESA Kowsar'), (SELECT id FROM tech WHERE name = 'Radar multi-mode'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Kowsar'), (SELECT id FROM armement WHERE name = 'Bombe lisse 250 kg'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'HESA Kowsar'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'HESA Kowsar'), (SELECT id FROM missions WHERE name = 'Frappe tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 14.45,
  wingspan          = 8.13,
  height            = 4.08,
  wing_area         = 17.28,
  empty_weight      = 4349,
  mtow              = 9312,
  service_ceiling   = 15800,
  climb_rate        = 175,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Owj (dérivé du General Electric J85)',
  engine_count      = 2,
  engine_type       = 'Turboréacteur avec postcombustion',
  engine_type_en    = 'Afterburning turbojet',
  thrust_dry        = 15.5,
  thrust_wet        = 21.8,

  -- Strate 3 : production & service
  production_start  = 2018,
  production_end    = NULL,
  units_built       = 4,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Kowsar monoplace** : version de combat annoncée au lancement de la chaîne en novembre 2018\n- **Kowsar biplace** : version d''entraînement avancé à deux places en tandem\n- **Livraison du 25 juin 2020** : trois appareils remis à l''armée de l''air, en livrée non combattante\n- **Lignée** : succède à l''Azarakhsh (1997) et au Saeqeh (2007), tous fondés sur la cellule du F-5',
  variants_en       = E'- **Single-seat Kowsar**: combat version announced when the line was launched in November 2018\n- **Two-seat Kowsar**: advanced training version with two seats in tandem\n- **Delivery of 25 June 2020**: three aircraft handed over to the air force, in non-combat colours\n- **Lineage**: follows the Azarakhsh (1997) and the Saeqeh (2007), all based on the F-5 airframe',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/HESA_Kosar',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/HESA_Kowsar',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Mizan Online',
  image_licence     = 'CC BY 4.0'
WHERE name = 'HESA Kowsar';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'HESA Kowsar';
