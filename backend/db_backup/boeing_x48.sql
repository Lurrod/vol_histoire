-- Boeing X-48B
--
-- Photo : X-48B Landing.jpg
--   licence Public domain — Tony Landis for NASA
--   https://commons.wikimedia.org/wiki/File:X-48B_Landing.jpg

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
    'Boeing X-48',
    'Boeing X-48',
    'Boeing X-48B',
    'Boeing X-48B',
    'Maquette volante d''aile à fuselage intégré, pensée d''abord pour les ravitailleurs et transports militaires',
    'Flying scale model of a blended wing body, aimed first at military tankers and transports',
    '/assets/airplanes/boeing-x48.jpg',
    E'## Genèse\nL''aile à fuselage intégré (*blended wing body*), où fuselage et voilure se fondent en une seule surface portante, promet de meilleurs rendements structurel, aérodynamique et opérationnel que la formule classique. **McDonnell Douglas** l''étudie à la fin des années 1990 sous le nom de code **Project Redwood**, mais l''idée trouve peu d''écho chez **Boeing** après la fusion de 1997. La formule est écartée pour les avions de ligne, mais conservée pour des appareils militaires comme les ravitailleurs. Les **Phantom Works** de Boeing la reprennent avec le centre **Langley** de la NASA : une maquette radiocommandée à hélice de 5,2 m d''envergure vole en 1997, puis un X-48A de 10,7 m est annulé avant fabrication.\n\n## Conception\nConstruit en deux exemplaires par **Cranfield Aerospace**, filiale de l''université britannique de Cranfield, le **X-48B** reproduit à 8,5 % un projet de 73 m d''envergure. Il mesure 6,4 m d''envergure, pèse 178 kg à vide, est fait de matériaux composites et vole grâce à trois petits turboréacteurs **JetCat P200** de 0,23 kN chacun, piloté depuis une console au sol. Il doit atteindre 220 km/h et 3 000 m d''altitude. Selon l''ingénieur en chef **Norman Princen**, les essais portent avant tout sur le comportement à basse vitesse, en particulier au décollage et à l''atterrissage, pour vérifier que les modèles le prédisent correctement.\n\n## Essais\nAprès des essais en soufflerie du premier exemplaire en 2006, le second X-48B vole le 20 juillet 2007 à Edwards et monte à 2 286 m en 31 minutes. Le 4 septembre 2008, il est volontairement amené au décrochage pour la première fois, à 23 degrés d''incidence. La première phase s''achève le 19 mars 2010 ; une seconde commence en septembre 2010 avec un nouveau calculateur de vol. Transformé à partir de 2010 en **X-48C**, aux dérives rapprochées des moteurs, au fuselage allongé vers l''arrière et à deux turboréacteurs AMT, pour réduire le bruit, l''appareil vole le 7 août 2012 et clôt ses essais par un 30e vol le 9 avril 2013.\n\n## Place dans l''histoire\nPour **Fay Collier**, responsable à la NASA, le X-48B a prouvé qu''un avion sans empennage pouvait être mené sans danger jusqu''aux limites de son domaine de vol à basse vitesse. Boeing et la NASA annoncent ensuite un démonstrateur plus grand, capable de vol transsonique, mais aucune nouvelle n''en est donnée depuis 2013. Le X-48 a fourni des données de vol réelles sur une formule aux avantages nets, mais difficile à adopter pour les compagnies aériennes : c''est un transport militaire qui semble le plus à même de l''utiliser le premier.',
    E'## Genesis\nThe blended wing body, in which fuselage and wing merge into a single lifting surface, promises better structural, aerodynamic and operating efficiency than the conventional layout. **McDonnell Douglas** studied it in the late 1990s under the code name **Project Redwood**, but the idea found little favour at **Boeing** after the 1997 merger. The design was dropped for airliners but kept for military aircraft such as tankers. Boeing''s **Phantom Works** took it up with NASA''s **Langley** Research Center: a remote-controlled, propeller-driven model with a 5.2 m span flew in 1997, then a 10.7 m X-48A was cancelled before it was built.\n\n## Design\nBuilt in two examples by **Cranfield Aerospace**, part of the UK''s Cranfield University, the **X-48B** is an 8.5% scale version of a 73 m span design. It has a 6.4 m span, weighs 178 kg empty, is made of composite materials and flies on three small **JetCat P200** turbojets of 0.23 kN each, controlled from a ground console. It was expected to reach 220 km/h and 3,000 m. According to chief engineer **Norman Princen**, testing focused above all on low-speed behaviour, especially during take-off and landing, to check that the models predicted it accurately.\n\n## Testing\nAfter wind tunnel tests of the first aircraft in 2006, the second X-48B flew on 20 July 2007 at Edwards, climbing to 2,286 m in a 31-minute flight. On 4 September 2008 it was deliberately stalled for the first time, at a 23-degree angle of attack. The first phase ended on 19 March 2010; a second began in September 2010 with a new flight computer. Converted from 2010 into the **X-48C**, with its fins moved inboard beside the engines, its fuselage extended aft and two AMT turbojets, to reduce noise, the aircraft flew on 7 August 2012 and ended its tests with a 30th flight on 9 April 2013.\n\n## Place in history\nFor NASA programme manager **Fay Collier**, the X-48B proved that a tailless aircraft could be flown safely to the edge of its low-speed envelope. Boeing and NASA then announced a larger demonstrator capable of transonic flight, but no update has been given since 2013. The X-48 provided real flight data on a layout with clear advantages but hard for airlines to adopt: a military transport looks the most likely to use it first.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '2007-07-20',
    NULL,
    219,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 5),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing X-48'), (SELECT id FROM tech WHERE name = 'Aile volante')),
((SELECT id FROM airplanes WHERE name = 'Boeing X-48'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Boeing X-48'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = NULL,
  wingspan          = 6.4,
  height            = NULL,
  wing_area         = 9.34,
  empty_weight      = 178,
  mtow              = 227,
  service_ceiling   = 3048,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'JetCat P200',
  engine_count      = 3,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 0.23,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **X-48A** : version de 10,7 m d''envergure prévue pour 2004, annulée avant fabrication\n- **X-48B n° 1** : essayé en soufflerie en 2006, puis gardé en réserve au centre Dryden de la NASA\n- **X-48B n° 2** : trois turboréacteurs JetCat P200, premier vol le 20 juillet 2007\n- **X-48C** : X-48B n° 2 modifié pour réduire le bruit, deux turboréacteurs AMT, dérives déplacées, fuselage allongé ; dernier vol le 9 avril 2013',
  variants_en       = E'- **X-48A**: 10.7 m span version planned for 2004, cancelled before it was built\n- **X-48B No. 1**: wind tunnel tested in 2006, then kept as a backup at NASA''s Dryden centre\n- **X-48B No. 2**: three JetCat P200 turbojets, first flight on 20 July 2007\n- **X-48C**: X-48B No. 2 modified to reduce noise, two AMT turbojets, relocated fins, extended fuselage; last flight on 9 April 2013',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Boeing_X-48',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_X-48',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tony Landis, NASA',
  image_licence     = 'Public domain'
WHERE name = 'Boeing X-48';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Boeing X-48';
