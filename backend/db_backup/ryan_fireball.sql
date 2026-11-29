-- Ryan FR-1 Fireball
--
-- Photo : Ryan FR-1 in flight near NAS Patuxent River in July 1945.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Ryan_FR-1_in_flight_near_NAS_Patuxent_River_in_July_1945.jpg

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
    'Ryan FR Fireball',
    'Ryan FR Fireball',
    'Ryan FR-1 Fireball',
    'Ryan FR-1 Fireball',
    'Moteur en étoile et réacteur d''appoint : le premier avion de l''US Navy doté d''un turboréacteur',
    'Radial engine plus booster jet: the first US Navy aircraft fitted with a jet engine',
    '/assets/airplanes/ryan-fireball.jpg',
    E'## Genèse\nEn 1943, à l''initiative du contre-amiral **John S. McCain Sr.**, l''US Navy demande un chasseur à propulsion mixte : les premiers réacteurs accélèrent trop lentement pour être jugés sûrs à bord d''un porte-avions. **Ryan Aeronautical** reçoit le 11 février 1943 un contrat pour trois prototypes XFR-1 et une cellule d''essais statiques. Une commande de 100 avions suit le 2 décembre 1943, avant même le premier vol, puis d''autres début 1945. L''appareil est destiné aux porte-avions d''escorte.\n\n## Conception\nLe XFR-1 est un monoplace à aile basse et train tricycle : un moteur en étoile **Wright R-1820-72W Cyclone** de 1 350 ch dans le nez, un turboréacteur **General Electric I-16**, futur J31, de 7,1 kN dans le fuselage arrière, nourri par des conduits dans les emplantures d''aile. Les deux moteurs consomment la même essence. C''est le premier avion embarqué de la Navy à profil d''aile laminaire ; il est armé de quatre mitrailleuses de 12,7 mm, de huit roquettes de 127 mm et de deux bombes de 454 kg. Les essais révèlent un manque de stabilité longitudinale, corrigé par un empennage agrandi, et une voilure trop faible face aux effets de compressibilité : les trois prototypes sont perdus entre octobre 1944 et avril 1945.\n\n## Carrière opérationnelle\nLe premier XFR-1 vole le 25 juin 1944 sans son réacteur, installé peu après. L''escadron VF-66 reçoit ses premiers Fireball en mars 1945 et ses pilotes se qualifient sur porte-avions en juin, mais le Japon capitule avant leur départ : l''avion ne combattra jamais. Le 6 novembre 1945, un Fireball du VF-41 dont le moteur à pistons a lâché en finale apponte sur l''USS **Wake Island** grâce à son réacteur ; on y voit parfois le premier appontage d''un avion à réaction, même si le moteur en étoile a pu fournir un reste de puissance. Trains avant qui cèdent, aile qui se rompt en vol : trois accidents mortels en 1946, une limite de 5 g, puis en 1947 des signes de défaillance structurelle sur les avions de l''escadron. Tous les Fireball sont retirés le 1er août 1947.\n\n## Place dans l''histoire\nSur plus d''un millier commandés, 66 Fireball de série seulement sont achevés, le reste étant annulé à la capitulation japonaise. Premier avion de l''US Navy doté d''un réacteur, le Fireball donne naissance au **XFR-4** à réacteur Westinghouse J34, puis au **Ryan XF2R Dark Shark** à turbopropulseur. Il illustre le court règne des chasseurs mixtes, vite dépassés par les avions à réaction purs. Un seul exemplaire subsiste, le FR-1 n° 39657, conservé au Planes of Fame Air Museum de Chino, en Californie, qui l''a présenté restauré en 2009.',
    E'## Genesis\nIn 1943, at the instigation of Rear Admiral **John S. McCain Sr.**, the US Navy called for a mixed-power fighter: early jets accelerated too slowly to be considered safe aboard a carrier. **Ryan Aeronautical** received a contract on 11 February 1943 for three XFR-1 prototypes and a static test airframe. An order for 100 aircraft followed on 2 December 1943, before the first flight, then further orders in early 1945. The aircraft was intended for escort carriers.\n\n## Design\nThe XFR-1 was a single-seat, low-wing monoplane with tricycle gear: a 1,350 hp **Wright R-1820-72W Cyclone** radial in the nose and a 7.1 kN **General Electric I-16** turbojet, later the J31, in the rear fuselage, fed by ducts in the wing roots. Both engines burned the same fuel. It was the first Navy carrier aircraft with a laminar-flow aerofoil, armed with four 12.7 mm machine guns, eight 127 mm rockets and two 454 kg bombs. Testing revealed a lack of longitudinal stability, cured by an enlarged tail, and a wing too weak to withstand compressibility effects: all three prototypes were lost between October 1944 and April 1945.\n\n## Operational career\nThe first XFR-1 flew on 25 June 1944 without its jet, which was installed shortly afterwards. Squadron VF-66 received its first Fireballs in March 1945 and its pilots carrier-qualified in June, but Japan surrendered before they deployed: the aircraft never saw combat. On 6 November 1945 a VF-41 Fireball whose piston engine failed on final approach landed aboard USS **Wake Island** on jet power; this is sometimes called the first jet carrier landing, although the radial may still have provided some residual power. Collapsing nose gear, a wing breaking off in flight: three fatal accidents in 1946, a 5 g limit, then in 1947 signs of structural failure on the squadron''s aircraft. All Fireballs were withdrawn by 1 August 1947.\n\n## Place in history\nOf more than a thousand ordered, only 66 production Fireballs were completed, the remaining orders being cancelled on Japan''s surrender. The US Navy''s first aircraft with a jet engine, the Fireball led to the **XFR-4** with a Westinghouse J34 jet, then to the turboprop **Ryan XF2R Dark Shark**. It illustrates the brief reign of mixed-power fighters, quickly outclassed by pure jets. A single example survives, FR-1 BuNo 39657, kept at the Planes of Fame Air Museum in Chino, California, which unveiled it restored in 2009.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1943-02-11',
    '1944-06-25',
    '1945-03-01',
    650,
    2610,
    (SELECT id FROM manufacturer WHERE code = 'RYA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'), (SELECT id FROM armement WHERE name = 'M3 Browning 12,7 mm'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'), (SELECT id FROM missions WHERE name = 'Interception'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.86,
  wingspan          = 12.19,
  height            = 4.24,
  wing_area         = 25.5,
  empty_weight      = 3488,
  mtow              = 5285,
  service_ceiling   = 13100,
  climb_rate        = 9,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Wright R-1820-72W Cyclone (1 350 ch) + General Electric J31-GE-3 (7,1 kN)',
  engine_count      = 2,
  engine_type       = 'Moteur en étoile et turboréacteur',
  engine_type_en    = 'Radial engine and turbojet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1944,
  production_end    = 1945,
  units_built       = 66,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XFR-1** : trois prototypes, tous perdus entre octobre 1944 et avril 1945\n- **FR-1 Fireball** : chasseur de série, 66 construits\n- **FR-2** : un avion remotorisé avec un Wright R-1820-74W de 1 425 ch\n- **FR-3** : projet à réacteur General Electric I-20, jamais construit\n- **XFR-4** : un exemplaire à réacteur Westinghouse J34 et prises d''air sur le fuselage',
  variants_en       = E'- **XFR-1**: three prototypes, all lost between October 1944 and April 1945\n- **FR-1 Fireball**: production fighter, 66 built\n- **FR-2**: one aircraft re-engined with a 1,425 hp Wright R-1820-74W\n- **FR-3**: proposed variant with a General Electric I-20 jet, never built\n- **XFR-4**: one example with a Westinghouse J34 jet and fuselage intakes',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Ryan_FR_Fireball',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Ryan_FR_Fireball',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Ryan FR Fireball';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Ryan FR Fireball';
