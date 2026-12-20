-- Tupolev Tu-12 (Tu-77)
--
-- Photo : Tu-12 01 00089051.jpg
--   licence Public domain — SDASM Archives
--   https://commons.wikimedia.org/wiki/File:Tu-12_01_00089051.jpg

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
    'Tupolev Tu-12',
    'Tupolev Tu-12',
    'Tupolev Tu-12 (Tu-77)',
    'Tupolev Tu-12 (Tu-77)',
    'Un Tu-2 remotorisé avec des réacteurs Nene britanniques pour apprendre le bombardier à réaction',
    'A Tu-2 re-engined with British Nene jets to learn the jet bomber trade',
    '/assets/airplanes/tupolev-tu12.jpg',
    E'## Genèse\nAu début de 1947, le projet de bombardier à réaction **Tu-73** prend du retard. Pour doter au plus vite l''aviation soviétique (VVS) d''un bombardier à réaction, et pour familiariser le bureau d''études et les forces aériennes avec les problèmes du genre, **Tupolev** propose de remotoriser son bombardier moyen **Tu-2** avec des turboréacteurs britanniques **Rolls-Royce Nene** importés. L''approbation officielle arrive le 31 mai 1947 : un Tu-2S doit être converti dans l''atelier du bureau, cinq autres à l''usine n° 23. La construction du prototype, désigné **Tu-77**, avait pourtant commencé dès le début de mai.\n\n## Conception\nLes changements sont réduits au minimum pour aller vite. Deux Nene remplacent les moteurs en étoile **Chvetsov ASh-82FN**, le dièdre de l''aile passe de 6° à 3°, le fuselage s''allonge de 400 mm et son arrière est rehaussé de 300 mm. Un train tricycle fait son apparition, les jambes principales se rétractant dans les nacelles moteurs ; les réservoirs sont redessinés pour le kérosène, l''aile et l''empennage sont renforcés. Les canons ShVAK de 20 mm des emplantures d''aile sont retirés, et un canon **NS-23** de 23 mm prend place dans un carénage externe, à droite du nez.\n\n## Essais\nLe prototype est achevé en juillet 1947 et vole pour la première fois le 27 juillet ; deux appareils sont présentés au défilé de Touchino le 3 août. Les essais d''acceptation par l''État se déroulent du 4 octobre 1947 au 27 février 1948, date à laquelle l''avion est rebaptisé **Tu-12**. L''institut d''essais de l''armée de l''air (NII VVS) note un gain considérable de vitesse, une meilleure montée et un plafond plus élevé, mais de moins bonnes performances sur terrain et une charge de carburant bien plus lourde pour la même autonomie. Il relève aussi l''absence de cabine pressurisée et de dégivrage, des tourelles à commande manuelle presque impossibles à manœuvrer à grande vitesse, et un canon dont les vibrations rendent inutilisable l''équipement du navigateur. Des combats simulés contre les chasseurs **MiG-9** et **Yak-23** permettent d''évaluer l''armement des deux camps.\n\n## Place dans l''histoire\nLe Tu-12 reste un avion de transition. Les cinq appareils construits par l''usine reçoivent le **Klimov RD-45**, copie soviétique sans licence du Nene, et servent avec le prototype à familiariser les équipages, avant d''être relégués aux essais : l''un sert pour des essais de drones, un autre, le **Tu-12LL**, porte divers pulsoréacteurs sur un pylône au-dessus du fuselage. La leçon la plus durable vient des essais en vol : l''infériorité des mitrailleuses de 12,7 mm est démontrée, et tous les bombardiers soviétiques suivants seront dotés de tourelles motorisées armées de canons de 20 mm ou plus.',
    E'## Genesis\nIn early 1947 the **Tu-73** jet bomber project was running late. To give the Soviet Air Force (VVS) a jet bomber as quickly as possible, and to familiarise both the design bureau and the air force with the problems of jet-engined bombers, **Tupolev** proposed re-engining his **Tu-2** medium bomber with imported British **Rolls-Royce Nene** turbojets. Official approval came on 31 May 1947: one Tu-2S was to be converted in the bureau''s own workshop and five more at Factory No. 23. Construction of the prototype, designated **Tu-77**, had in fact begun in early May.\n\n## Design\nChanges were kept to a minimum to save time. Two Nenes replaced the **Shvetsov ASh-82FN** radial engines, wing dihedral was cut from 6° to 3°, the fuselage was lengthened by 400 mm and its rear section raised by 300 mm. A tricycle undercarriage appeared, the main units retracting into the engine nacelles; the fuel tanks were redesigned for kerosene, and the wing and tail were reinforced. The 20 mm ShVAK cannon in the wing roots were removed and a 23 mm **NS-23** cannon was mounted in an external fairing on the starboard side of the nose.\n\n## Testing\nThe prototype was completed in July 1947 and first flew on 27 July; two aircraft were shown at the Tushino parade on 3 August. State acceptance trials ran from 4 October 1947 to 27 February 1948, when the aircraft was redesignated **Tu-12**. The Air Force Scientific Test Institute (NII VVS) noted a considerable gain in speed, a better rate of climb and a higher ceiling, but poorer field performance and a much greater fuel load for the same range. It also recorded the lack of a pressurised cabin and of de-icing, manually operated turrets that were almost impossible to traverse at high speed, and a cannon whose vibration made the navigator''s equipment unusable. Simulated combats against the **MiG-9** and **Yak-23** fighters were used to assess the armament on both sides.\n\n## Place in history\nThe Tu-12 remained a stopgap. The five aircraft built by the factory received the **Klimov RD-45**, the unlicensed Soviet copy of the Nene, and served with the prototype to familiarise aircrews before being relegated to test duties: one was used for drone trials, another, the **Tu-12LL**, carried various pulsejet engines on a pylon above the fuselage. The most lasting lesson came from the trials: the inferiority of 12.7 mm machine-guns was demonstrated, and every Soviet bomber that followed would carry power-operated turrets with 20 mm or larger guns.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    '1947-07-27',
    NULL,
    783,
    2200,
    (SELECT id FROM manufacturer WHERE code = 'TUP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Retiré',
    'Retired'
);

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Tupolev Tu-12'), (SELECT id FROM armement WHERE name = 'NS-23'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Tupolev Tu-12'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 16.45,
  wingspan          = 18.86,
  height            = NULL,
  wing_area         = 48.8,
  empty_weight      = 8993,
  mtow              = 15720,
  service_ceiling   = 11370,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 5,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Nene I (Klimov RD-45 sur les cinq appareils de série)',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 22.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1947,
  production_end    = NULL,
  units_built       = 6,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Tu-77** : désignation de développement du prototype, converti dans l''atelier du bureau d''études, premier vol le 27 juillet 1947\n- **Tu-12** : désignation prise le 27 février 1948 ; cinq appareils convertis à l''usine n° 23 avec le Klimov RD-45\n- **Tu-12LL** : banc d''essai portant divers pulsoréacteurs sur un pylône au-dessus du fuselage\n- **Drone d''essai** : un appareil employé pour des essais de drones',
  variants_en       = E'- **Tu-77**: development designation of the prototype, converted in the design bureau''s workshop, first flown on 27 July 1947\n- **Tu-12**: designation adopted on 27 February 1948; five aircraft converted at Factory No. 23 with the Klimov RD-45\n- **Tu-12LL**: test bed carrying various pulsejet engines on a pylon above the fuselage\n- **Drone test aircraft**: one aircraft used for drone trials',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Tupolev_Tu-12',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Tupolev_Tu-12',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'SDASM Archives',
  image_licence     = 'Public domain'
WHERE name = 'Tupolev Tu-12';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Tupolev Tu-12';
