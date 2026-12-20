-- Fletcher FD-25 Defender
--
-- Photo : Fletcher N91316 fullerton 060271-1-.jpg
--   licence CC BY-SA 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:Fletcher_N91316_fullerton_060271-1-.jpg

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
    'Fletcher FD-25 Defender',
    'Fletcher FD-25 Defender',
    'Fletcher FD-25 Defender',
    'Fletcher FD-25 Defender',
    'Un monoplan d''attaque légère à 225 ch, conçu pour la Corée et ignoré de l''armée américaine',
    'A 225 hp light attack monoplane designed for Korea and ignored by the American military',
    '/assets/airplanes/fletcher-fd25.jpg',
    E'## Genèse\nQuand la guerre de Corée éclate, l''US Air Force ne dispose pas d''appareils adaptés à ce conflit : elle fait appel à de vieux **P-51 Mustang** pour les missions tactiques, ou fait marquer les cibles à la fumée par des **T-6 Texan** et des **L-5 Sentinel**, pour que les rapides **P-80** et **F-84**, venus de bases éloignées du front, puissent intervenir. De ce constat, les frères Maurice et Wendell Fletcher décident le 1er novembre 1950, après concertation avec **John W. Thorp**, de produire un avion léger, armé de mitrailleuses et de roquettes, capable d''opérer depuis des terrains sommaires proches du front.\n\n## Conception\nThorp dessine un monoplan à aile basse et train fixe classique, entièrement métallique, sous une large verrière. Le fuselage et les empennages se comparent à ceux du **Thorp T-11 Sky Scooter**, mais la voilure est nouvelle, avec une partie centrale épaisse dont tout le bord de fuite est occupé par des volets. Le premier prototype, mû par un **Continental E-225** de 225 ch, vole le 14 avril 1951 avec Thorp aux commandes, sans armement. L''avion peut recevoir deux mitrailleuses de 7,62 mm dans les ailes et, sous la voilure, jusqu''à 40 roquettes de 70 mm ou deux bombes de 113 kg.\n\n## Essais\nLe second prototype, un biplace en tandem, est détruit dans un accident où périssent le pilote Roy Cuskci et l''ingénieur d''essais Leland Lord. En 1953, un nouveau monoplace, le **FD-25B**, est construit tout en aluminium et armé de lance-bombes et lance-roquettes de la conception de Thorp, plus deux mitrailleuses fournies par l''US Navy. Les essais de tir à Inyokern confirment une plate-forme stable et maniable. Thorp annonce un prix de 25 000 dollars pour un lot de 200 appareils, sans suite.\n\n## Place dans l''histoire\nLes accords de Key West interdisent à l''US Army d''employer des avions de combat, et l''US Air Force ne s''intéresse pas à un avion qu''elle n''a pas demandé. Malgré de nombreuses démonstrations et un vol d''essai du sénateur Barry Goldwater, Fletcher met fin au programme le 11 mai 1956, après 340 heures de vol. La firme japonaise Toyo acquiert la licence et construit environ une douzaine d''avions, dont sept sont vendus au Cambodge, quatre au Vietnam et un à la police royale thaïlandaise. L''aile du Defender a inspiré celle du Fletcher FU-24, avion agricole construit à près de 300 exemplaires en Nouvelle-Zélande.',
    E'## Genesis\nWhen the Korean War broke out, the US Air Force had no aircraft suited to the conflict: it called on old **P-51 Mustangs** for tactical missions, or had targets marked with smoke by **T-6 Texans** and **L-5 Sentinels** so that the fast **P-80s** and **F-84s**, coming from bases far from the front, could step in. From this observation, brothers Maurice and Wendell Fletcher decided on 1 November 1950, after consulting **John W. Thorp**, to produce a light aircraft armed with machine guns and rockets, able to operate from makeshift strips near the front.\n\n## Design\nThorp drew a low-wing monoplane with fixed conventional landing gear, all-metal, under a wide canopy. The fuselage and tail units were comparable to those of the **Thorp T-11 Sky Scooter**, but the wing was new, with a thick centre section whose entire trailing edge was taken up by flaps. The first prototype, powered by a 225 hp **Continental E-225**, flew on 14 April 1951 with Thorp at the controls, unarmed. The aircraft could carry two 7.62 mm machine guns in the wings and, under the wings, up to 40 rockets of 70 mm or two 113 kg bombs.\n\n## Testing\nThe second prototype, a tandem two-seater, was destroyed in an accident that killed pilot Roy Cuskci and test engineer Leland Lord. In 1953 a new single-seater, the **FD-25B**, was built entirely of aluminium and fitted with bomb and rocket launchers of Thorp''s own design, plus two machine guns supplied by the US Navy. Firing trials at Inyokern confirmed a stable and manoeuvrable platform. Thorp quoted a price of 25,000 dollars for a batch of 200 aircraft, without result.\n\n## Place in history\nThe Key West agreements forbade the US Army from using combat aircraft, and the US Air Force took no interest in an aircraft it had not requested. Despite numerous demonstrations and a test flight by Senator Barry Goldwater, Fletcher ended the programme on 11 May 1956, after 340 flight hours. The Japanese firm Toyo acquired the licence and built about a dozen aircraft, of which seven were sold to Cambodia, four to Vietnam and one to the Royal Thai Police. The Defender''s wing inspired that of the Fletcher FU-24 agricultural aircraft, built in nearly 300 examples in New Zealand.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1950-11-01',
    '1951-04-14',
    '1954-01-01',
    301,
    1010,
    (SELECT id FROM manufacturer WHERE code = 'FLET'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fletcher FD-25 Defender'), (SELECT id FROM missions WHERE name = 'Appui aérien rapproché'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.38,
  wingspan          = 9.14,
  height            = 1.91,
  wing_area         = 14,
  empty_weight      = 557,
  mtow              = 1134,
  service_ceiling   = 5000,
  climb_rate        = 8.76,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Continental E-225-8 (225 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 13,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **FD-25** : premier prototype monoplace, N90802\n- **FD-25A** : prototype biplace en tandem, détruit dans un accident mortel\n- **FD-25B** : monoplace tout aluminium de 1953, armé de mitrailleuses\n- **Toyo FD-25** : version de série japonaise, monoplaces d''attaque et biplaces d''entraînement',
  variants_en       = E'- **FD-25**: first single-seat prototype, N90802\n- **FD-25A**: tandem two-seat prototype, destroyed in a fatal accident\n- **FD-25B**: all-aluminium single-seater of 1953, armed with machine guns\n- **Toyo FD-25**: Japanese production version, single-seat attack aircraft and two-seat trainers',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Fletcher_FD-25_Defender',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fletcher_FD-25',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Fletcher FD-25 Defender';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fletcher FD-25 Defender';
