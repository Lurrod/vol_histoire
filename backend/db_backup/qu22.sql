-- Beechcraft QU-22B Pave Eagle II
--
-- Photo : USAF two QU-22.jpg
--   licence Public domain — U.S. Air Force
--   https://commons.wikimedia.org/wiki/File:USAF_two_QU-22.jpg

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
    'Beechcraft QU-22 Pave Eagle',
    'Beechcraft QU-22 Pave Eagle',
    'Beechcraft QU-22B Pave Eagle II',
    'Beechcraft QU-22B Pave Eagle II',
    'Un Bonanza transformé en relais radio pour la piste Hô Chi Minh, conçu sans pilote mais presque toujours piloté',
    'A Bonanza turned into a radio relay for the Ho Chi Minh Trail, built to fly unmanned but almost always piloted',
    '/assets/airplanes/beechcraft-qu22.jpg',
    E'## Genèse\nPendant la guerre du Vietnam, l''opération **Igloo White** repose sur des capteurs au sol qui détectent le passage des convois nord-vietnamiens, et sur des avions qui relaient leurs signaux. Le relais est alors assuré par le **EC-121R Batcat**, dérivé du **L-1049 Super Constellation**, coûteux et servi par quinze hommes d''équipage. L''US Air Force commande donc un avion tiré du **Beechcraft Bonanza**, capable de voler sans pilote : le **YQU-22A Pave Eagle I**, un Bonanza E33A modifié, à moteur Continental TSIO-520-D et réservoirs d''extrémité de voilure.\n\n## Conception\nLe YQU-22A se révèle insuffisant. Beechcraft construit alors en secret une version améliorée, le **QU-22B Pave Eagle II**, dérivé du Bonanza A36 mais doté du longeron de voilure et du train d''atterrissage du **Baron**. Son moteur Continental GTSIO-520-G de 375 ch, avec turbocompresseur AiResearch, entraîne par un réducteur une hélice aux pales de **Mitsubishi MU-2**, lente pour réduire le bruit. Il reçoit aussi un dégivrage, un réseau de capteurs, une télécommande et un gros générateur sur le moteur, ainsi que des boulons explosifs dans les ailes pour l''auto-destruction en cas de perte de contrôle. Avec ses réservoirs d''extrémité, il emporte 830 litres de carburant.\n\n## Carrière opérationnelle\nLe 553rd Reconnaissance Wing évalue le YQU-22A à Nakhon Phanom, en Thaïlande, de décembre 1968 à août 1969 ; deux appareils sont perdus au combat. Le QU-22B est évalué de juillet à septembre 1970, devient opérationnel en octobre avec le même wing, inactivé en décembre, puis passe au 554th Reconnaissance Squadron. Sa mission type consiste à orbiter près de la piste Hô Chi Minh et à relayer les signaux des capteurs vers le centre de surveillance de Nakhon Phanom. Presque toujours piloté, faute de réalisme des missions sans pilote, il est détesté de ses équipages pour la bosse de son capot, qui provoque des vertiges et masque la vue ; ils volent souvent à 2 900 kg, bien au-dessus des 2 600 kg du manuel. Dans les missions « Compass Flag », il écoute au centre du Laos la direction des services arrière de l''armée nord-vietnamienne, avec une « grosse boîte noire » menottée au poignet du pilote.\n\n## Place dans l''histoire\nSur 27 QU-22B construits, six sont perdus au Vietnam et deux pilotes tués, sans qu''aucune perte soit due au tir au sol. Le programme est annulé en 1972 et l''**EC-130** reprend la mission Compass Flag. Un YAU-22A d''appui rapproché, tiré du même Bonanza, est abandonné la même année. Le QU-22B 69-7699 est exposé au National Museum of the United States Air Force, et au moins deux exemplaires volaient encore en 2025.',
    E'## Genesis\nDuring the Vietnam War, Operation **Igloo White** relied on ground sensors that detected North Vietnamese convoys, and on aircraft that relayed their signals. The relay was then provided by the **EC-121R Batcat**, derived from the **L-1049 Super Constellation**, expensive and needing a crew of fifteen. The US Air Force therefore ordered an aircraft based on the **Beechcraft Bonanza**, capable of unmanned flight: the **YQU-22A Pave Eagle I**, a modified E33A Bonanza with a Continental TSIO-520-D engine and wingtip tanks.\n\n## Design\nThe YQU-22A proved inadequate. Beechcraft then secretly built an improved version, the **QU-22B Pave Eagle II**, based on the A36 Bonanza but using the wing spar and landing gear of the **Baron**. Its 375 hp Continental GTSIO-520-G engine, with an AiResearch turbocharger, drove through a reduction gearbox a propeller with **Mitsubishi MU-2** blades, turning slowly to reduce noise. It also received de-icing boots, a sensor array, remote-control equipment and a large generator above the engine, plus explosive bolts in the wings to self-destruct if control was lost during unmanned flight. With tip tanks it carried 830 litres of fuel.\n\n## Operational career\nThe 553rd Reconnaissance Wing evaluated the YQU-22A at Nakhon Phanom, Thailand, from December 1968 to August 1969; two aircraft were lost in combat. The QU-22B was evaluated from July to September 1970, became operational in October with the same wing, which was inactivated in December, and then passed to the 554th Reconnaissance Squadron. Its typical mission was to orbit near the Ho Chi Minh Trail and relay sensor signals to the surveillance centre at Nakhon Phanom. Almost always flown with a pilot, as unmanned missions proved impractical, it was disliked by its crews for the cowling hump that induced vertigo and blocked their view; they often flew at 2,900 kg, well above the handbook''s 2,600 kg. On ''Compass Flag'' missions it listened, down the middle of Laos, to the North Vietnamese Army''s rear services directorate, with a ''big black box'' handcuffed to the pilot''s wrist.\n\n## Place in history\nOf 27 QU-22Bs built, six were lost in Vietnam and two pilots killed, none through ground fire. The programme was cancelled in 1972 and the **EC-130** took over the Compass Flag mission. A YAU-22A close-support aircraft, built from the same Bonanza, was dropped the same year. QU-22B 69-7699 is on display at the National Museum of the United States Air Force, and at least two examples were still flying in 2025.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    '1970-10-01',
    328,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BEE'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Beechcraft QU-22 Pave Eagle'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Beechcraft QU-22 Pave Eagle'), (SELECT id FROM wars WHERE name = 'Guerre du Vietnam'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.13,
  wingspan          = 12.02,
  height            = 2.58,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2630,
  service_ceiling   = 9100,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Continental GTSIO-520-G (375 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 27,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **YQU-22A Pave Eagle I** (modèle 1074) : six Bonanza E33A modifiés, apte au vol sans pilote\n- **QU-22B Pave Eagle II** (modèle 1079) : version de série, 27 exemplaires neufs, moteur Continental GTSIO-520-G de 375 ch\n- **YAU-22A** (modèle PD.249) : prototype d''appui rapproché, fuselage de Bonanza A36 et ailes de Baron, un exemplaire',
  variants_en       = E'- **YQU-22A Pave Eagle I** (Model 1074): six modified E33A Bonanzas, capable of unmanned flight\n- **QU-22B Pave Eagle II** (Model 1079): production version, 27 new-build aircraft, 375 hp Continental GTSIO-520-G engine\n- **YAU-22A** (Model PD.249): close-support prototype, A36 Bonanza fuselage and Baron wings, one built',

  -- Strate 4 : qualitatif
  nickname          = 'Pave Eagle',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Beechcraft_QU-22_Pave_Eagle',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'Beechcraft QU-22 Pave Eagle';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Beechcraft QU-22 Pave Eagle';
