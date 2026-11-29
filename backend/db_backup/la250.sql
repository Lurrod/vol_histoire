-- Lavotchkine La-250 Anakonda
--
-- Photo : Lavochkin La-250A ’04 red’ (38578342945).jpg
--   licence CC BY-SA 2.0 — Alan Wilson from Stilton, Peterborough, Cambs, UK
--   https://commons.wikimedia.org/wiki/File:Lavochkin_La-250A_%E2%80%9904_red%E2%80%99_(38578342945).jpg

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
    'La-250',
    'La-250',
    'Lavotchkine La-250 Anakonda',
    'Lavochkin La-250 Anakonda',
    'Intercepteur géant conçu autour de missiles d''une tonne, abandonné après une vingtaine de vols',
    'A giant interceptor built around one-tonne missiles, abandoned after some twenty flights',
    '/assets/airplanes/la250-anakonda.jpg',
    E'## Genèse\nAu milieu des années 1950, il devient évident que des chasseurs subsoniques armés de canons, comme le **Yak-25**, ne pourront pas intercepter la nouvelle génération de bombardiers stratégiques à réaction. **Lavotchkine** propose d''abord d''ajouter un missile air-air au système **Berkout** chargé de défendre Moscou : son G-300 pèse environ une tonne, si lourd qu''aucun chasseur ne peut l''emporter, et le **Tu-4** modifié qui en porte quatre fait dix vols avant d''être jugé irréaliste. En novembre 1952, le gouvernement commande le **complexe K-15** : un « intercepteur 250 » armé de missiles « 275 », capable d''abattre jusqu''à 500 km de sa base des cibles volant à 1 250 km/h et 20 000 m.\n\n## Conception\nGuidé depuis le sol par le réseau Vozdoukh-1, puis par son propre radar sur les 40 derniers kilomètres, l''avion devait tirer automatiquement deux missiles de 870 kg à moteur-fusée, semi-encastrés sous le fuselage. Les ennuis du radar K-15U et des réacteurs **Klimov VK-9** imposent une refonte radicale : radar K-15M, réacteurs **Lyulka AL-7F** bien moins puissants, fuselage aminci, aile delta à la place de l''aile en flèche, missiles « 275A » allégés portés sous les ailes. Ce **La-250A** est un biplace de 26,8 m de long et 27,5 t au décollage ; pendant les essais, on le surnomme « Anakonda », pour sa silhouette allongée autant que pour son pilotage délicat.\n\n## Essais\nLe premier vol a lieu le 16 juillet 1956, aux mains d''**Andreï Kotchetkov**. Les cinq prototypes accumulent les accidents, dus aux défaillances des servocommandes hydrauliques et du train, et à une mauvaise visibilité vers l''avant que corrige un nez légèrement abaissé. Le La-250A ne vole qu''une fois en 1956, six fois en 1957 et quatorze fois en 1958. Pendant ce temps, le bureau doit décliner le missile en versions à autodirecteur semi-actif (« 277 »), à charge nucléaire (« 279 ») et à propergol solide (« 280 »). Lassée, l''armée de l''Air arrête tout le programme K-15 en 1959.\n\n## Place dans l''histoire\nLe La-250 illustre une impasse de son époque : des missiles air-air de près d''une tonne exigeaient un intercepteur de la taille d''un bombardier. Les leçons du K-15 nourrissent pourtant les exigences qui aboutissent au **Tu-128**, intercepteur à long rayon d''action qui, lui, entre en service. Un des prototypes du La-250A est exposé au musée central des forces aériennes de Monino, près de Moscou.',
    E'## Genesis\nBy the mid-1950s it had become obvious that subsonic, cannon-armed fighters such as the **Yak-25** could not intercept the coming generation of strategic jet bombers. **Lavochkin** first proposed adding an air-to-air missile to the **Berkut** system defending Moscow: its G-300 weighed about a tonne, so heavy that no fighter could carry it, and the modified **Tu-4** that carried four of them made ten flights before being judged impractical. In November 1952 the government ordered the **K-15 complex**: an ''interceptor 250'' armed with ''Type 275'' missiles, able to destroy targets flying at 1,250 km/h and 20,000 m up to 500 km from its base.\n\n## Design\nGuided from the ground by the Vozdukh-1 network, then by its own radar for the last 40 kilometres, the aircraft was to fire automatically two 870 kg rocket-powered missiles semi-recessed under the fuselage. Problems with the K-15U radar and the **Klimov VK-9** engines forced a radical redesign: K-15M radar, much less powerful **Lyulka AL-7F** engines, a slimmer fuselage, a delta wing instead of the swept wing, and lighter ''275A'' missiles carried under the wings. This **La-250A** was a two-seater 26.8 m long weighing 27.5 t at take-off; during testing it was nicknamed ''Anakonda'', for its elongated shape as much as for its tricky handling.\n\n## Testing\nThe first flight took place on 16 July 1956, flown by **Andrei Kochetkov**. The five prototypes suffered a string of crashes caused by failures of the hydraulic boost system and the landing gear, and by poor forward visibility, cured by a slightly drooped nose. The La-250A flew only once in 1956, six times in 1957 and fourteen times in 1958. Meanwhile the bureau had to develop new versions of the missile, with semi-active radar homing (''277''), a nuclear warhead (''279'') or solid-fuel propulsion (''280''). Frustrated, the Air Force stopped the whole K-15 programme in 1959.\n\n## Place in history\nThe La-250 illustrates a dead end of its time: air-to-air missiles weighing nearly a tonne demanded an interceptor the size of a bomber. Yet the lessons of the K-15 shaped the requirements that led to the **Tu-128**, a long-range interceptor that did enter service. One of the La-250A prototypes is displayed at the Central Air Force Museum at Monino, near Moscow.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1952-11-01',
    '1956-07-16',
    NULL,
    1700,
    2000,
    (SELECT id FROM manufacturer WHERE code = 'LAV'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Intercepteur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'La-250'), (SELECT id FROM tech WHERE name = 'Aile delta')),
((SELECT id FROM airplanes WHERE name = 'La-250'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'La-250'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'La-250'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 26.8,
  wingspan          = 13.9,
  height            = 6.5,
  wing_area         = 79.9,
  empty_weight      = 18989,
  mtow              = 27500,
  service_ceiling   = 17000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Lyulka AL-7F-1',
  engine_count      = 2,
  engine_type       = 'Turboréacteur avec postcombustion',
  engine_type_en    = 'Afterburning turbojet',
  thrust_dry        = 73.55,
  thrust_wet        = 98.06,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 5,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **La-250** : projet initial à aile en flèche, réacteurs Klimov VK-9 et radar K-15U, abandonné au profit du La-250A\n- **La-250A** : version construite, aile delta, réacteurs AL-7F et radar K-15M, cinq prototypes\n- **Nez abaissé** : modification apportée en essais pour améliorer la visibilité vers l''avant\n- **Missiles « 275 » à « 280 »** : armement prévu, à guidage radar, à charge nucléaire ou à propergol solide',
  variants_en       = E'- **La-250**: initial swept-wing design with Klimov VK-9 engines and K-15U radar, dropped in favour of the La-250A\n- **La-250A**: the version built, delta wing, AL-7F engines and K-15M radar, five prototypes\n- **Drooped nose**: modification made during testing to improve forward visibility\n- **''275'' to ''280'' missiles**: planned armament, with radar guidance, nuclear warhead or solid-fuel propulsion',

  -- Strate 4 : qualitatif
  nickname          = 'Anakonda',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Lavotchkine_La-250_Anakonda',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Lavochkin_La-250',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Alan Wilson',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'La-250';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'La-250';
