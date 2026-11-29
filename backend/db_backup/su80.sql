-- Sukhoi Su-80
--
-- Photo : Su-80GP.jpg
--   licence Public domain — RuLavan
--   https://commons.wikimedia.org/wiki/File:Su-80GP.jpg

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
    'Su-80',
    'Su-80',
    'Sukhoi Su-80',
    'Sukhoi Su-80',
    'Transport bipoutre à décollage court, tentative de Soukhoï de sortir du seul avion de combat',
    'Twin-boom STOL transport, Sukhoi''s attempt to build something other than combat aircraft',
    '/assets/airplanes/sukhoi-su80.jpg',
    E'## Genèse\nLe **Su-80**, d''abord baptisé S-80, est étudié à partir de 1989 par l''antenne du bureau d''études **Soukhoï** à Komsomolsk-sur-l''Amour. Fruit de la *konversija*, la reconversion de l''industrie d''armement, il doit offrir un transport léger capable de remplacer les **An-24**, **An-26**, An-28 et **Yak-40**, et de concurrencer l''An-38. Faute d''argent, le programme prend des années de retard. Le premier vol du prototype de la version mixte Su-80GP, prévu début 1998, est encore repoussé : le prototype 82911 ne décolle que le 4 septembre 2001, piloté par **Igor Wotinzew**.\n\n## Conception\nLe Su-80 est un bipoutre à aile haute, dont la formule rappelle celle de l''**OV-10 Bronco**. Ses deux turbopropulseurs **General Electric CT7-9B** de 1 750 ch sont logés à l''avant des poutres, et trois surfaces portantes se partagent la sustentation : l''aile, deux plans qui relient les poutres au fuselage et le stabilisateur qui joint les deux dérives. La cabine reçoit 30 passagers ou 3 300 kg de charge, chargés par une rampe arrière en « queue de castor ». L''appareil est conçu pour opérer depuis des pistes non préparées, par des températures de −50 °C à +45 °C ; avec l''inversion de pas des hélices, il s''arrête en 460 m.\n\n## Carrière opérationnelle\nSoukhoï décline la cellule en versions de transport de troupes, d''évacuation sanitaire, de surveillance des pêches et de patrouille armée (S-80PT) pour les garde-frontières russes, avec des points d''emport pour mitrailleuses, canons légers, roquettes et bombes. La fabrication en série commence début 2006 à l''usine KnAAPO. Cinq compagnies régionales russes signent des accords préliminaires, les garde-frontières du Kazakhstan commandent provisoirement dix avions, et plusieurs forces aériennes, de la Chine à la Jordanie, se montrent intéressées. Aucune de ces commandes n''aboutit. Les sources divergent sur la suite : pour les unes, aucun Su-80 n''a jamais assuré de service actif ; pour les autres, trois exemplaires ont servi chez les garde-côtes et les pompiers russes.\n\n## Place dans l''histoire\nLe Su-80 illustre la difficile reconversion des bureaux d''études militaires russes après la guerre froide : un appareil original, pensé pour les terrains sommaires et les climats extrêmes, mais lancé sans financement stable. Soukhoï a fini par concentrer ses moyens sur l''avion de ligne **Superjet 100**. En 2012, quand le Premier ministre **Medvedev** réclame un nouvel avion russe de transport régional, le directeur financier adjoint de Soukhoï, **Ievgueni Konkov**, se dit prêt à relancer le Su-80 ; rien n''indique que le projet ait repris.',
    E'## Genesis\nThe **Su-80**, first designated S-80, was studied from 1989 by the **Sukhoi** design bureau''s branch at Komsomolsk-on-Amur. A product of *konversija*, the conversion of the arms industry, it was to offer a light transport able to replace the **An-24**, **An-26**, An-28 and **Yak-40**, and to compete with the An-38. Lack of money delayed the programme by years. The first flight of the prototype of the combined Su-80GP, planned for early 1998, was postponed again: prototype 82911 did not take off until 4 September 2001, flown by **Igor Wotinzew**.\n\n## Design\nThe Su-80 is a high-wing twin-boom aircraft whose layout recalls the **OV-10 Bronco**. Its two **General Electric CT7-9B** turboprops of 1,305 kW are housed at the front of the booms, and three surfaces share the lift: the wing, two fins joining the booms to the fuselage, and the tailplane linking the two fins. The cabin takes 30 passengers or 3,300 kg of payload, loaded through a ''beaver-tail'' rear ramp. The aircraft was designed to operate from unprepared strips, in temperatures from −50 °C to +45 °C; with reverse propeller pitch, it stops in 460 m.\n\n## Operational career\nSukhoi offered the airframe as a troop transport, air ambulance, fishery patrol aircraft and armed patrol aircraft (S-80PT) for the Russian Border Guards, with hardpoints for machine guns, light cannon, rockets and bombs. Series production began in early 2006 at the KnAAPO factory. Five Russian regional airlines signed preliminary agreements, the Kazakhstan Border Guards tentatively ordered ten aircraft, and several air forces, from China to Jordan, expressed interest. None of these orders came to anything. Sources differ on what followed: some state that no Su-80 ever performed active service, others that three served with the Russian coast guard and fire services.\n\n## Place in history\nThe Su-80 illustrates the difficult conversion of Russian military design bureaux after the Cold War: an original aircraft, designed for rough strips and extreme climates, but launched without stable funding. Sukhoi eventually concentrated its resources on the **Superjet 100** airliner. In 2012, when Prime Minister **Medvedev** called for a new Russian regional transport aircraft, Sukhoi''s deputy finance director **Yevgeny Konkov** said he was ready to revive the Su-80; there is no sign that the project has resumed.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1989-01-01',
    '2001-09-04',
    NULL,
    470,
    2450,
    (SELECT id FROM manufacturer WHERE code = 'SUK'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-80'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Su-80'), (SELECT id FROM tech WHERE name = 'Hypersustentation ADAC'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-80'), (SELECT id FROM missions WHERE name = 'Transport logistique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 18.26,
  wingspan          = 23.17,
  height            = 5.52,
  wing_area         = 44,
  empty_weight      = NULL,
  mtow              = 13500,
  service_ceiling   = 7600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'General Electric CT7-9B (1 750 ch)',
  engine_count      = 2,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 2006,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **S-80PC / Su-80GP** : version mixte passagers et fret, 30 places ou 3 300 kg de charge\n- **S-80TC** : transport de troupes militaire\n- **S-80PT** : transport et patrouille pour les garde-frontières russes, armable (mitrailleuses, canons légers, roquettes, bombes) ou équipé de capteurs de surveillance\n- **S-80A, S-80F, S-80GE** : évacuation sanitaire, surveillance des pêches, prospection géologique\n- **Fuselage allongé** : à partir du cinquième exemplaire, 1,40 m de plus pour une rangée de sièges supplémentaire',
  variants_en       = E'- **S-80PC / Su-80GP**: combined passenger and freight version, 30 seats or 3,300 kg of payload\n- **S-80TC**: military troop transport\n- **S-80PT**: patrol transport for the Russian Border Guards, armed (machine guns, light cannon, rockets, bombs) or fitted with surveillance equipment\n- **S-80A, S-80F, S-80GE**: air ambulance, fishery patrol, geological support\n- **Stretched fuselage**: from the fifth aircraft, 1.4 m longer for an extra row of seats',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Soukhoï_Su-80',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sukhoi_Su-80',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuLavan',
  image_licence     = 'Public domain'
WHERE name = 'Su-80';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Su-80';
