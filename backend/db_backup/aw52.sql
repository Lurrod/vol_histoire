-- Armstrong Whitworth A.W.52
--
-- Photo : Armstrong Whitworth AW 52 in 1946.jpg
--   licence Public domain — Official photograph
--   https://commons.wikimedia.org/wiki/File:Armstrong_Whitworth_AW_52_in_1946.jpg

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
    'Armstrong Whitworth A.W.52',
    'Armstrong Whitworth A.W.52',
    'Armstrong Whitworth A.W.52',
    'Armstrong Whitworth A.W.52',
    'Aile volante à profil laminaire, banc d''essai d''un avion de ligne sans fuselage resté sur la planche',
    'Laminar-flow flying wing, testbed for a tailless jet airliner that never left the drawing board',
    '/assets/airplanes/armstrong-whitworth-aw52.jpg',
    E'## Genèse\nPendant la guerre, **John Lloyd**, d''**Armstrong Whitworth**, étudie pour le ministère de l''Approvisionnement les profils laminaires, qui réduisent la traînée tant que la surface de l''aile reste parfaitement lisse. Il calcule qu''une aile volante dotée d''un tel profil ne produirait qu''un tiers de la traînée d''un avion classique et esquisse dès 1943 un avion de ligne à réaction de ce type. Avant de construire ce géant, il faut valider la formule à échelle réduite : fin 1944, le ministère commande deux prototypes à réaction, présentés comme des avions postaux, tandis qu''un planeur en bois, l''**A.W.52G**, vole dès le 2 mars 1945.\n\n## Conception\nL''A.W.52 est une aile volante entièrement métallique, en flèche modérée, de 27,4 m d''envergure, avec de petites dérives et gouvernes de direction en bout d''aile. Des élevons occupent les trois quarts du bord de fuite de la partie extérieure, et une aspiration de la couche limite alimentée par les réacteurs retarde le décrochage des extrémités. Pour préserver l''écoulement laminaire, les ailes sont construites de l''extérieur vers l''intérieur à partir de panneaux préformés, lisses à 50 micromètres près. Les deux membres d''équipage sont assis en tandem dans une nacelle pressurisée, entre deux réacteurs logés dans la section centrale.\n\n## Essais\nLe premier prototype, mû par deux **Rolls-Royce Nene** de 22 kN, vole le 13 novembre 1947 ; le second, doté de **Rolls-Royce Derwent** moins puissants, le suit le 1er septembre 1948. Les essais déçoivent : l''écoulement laminaire ne se maintient pas, une simple mouche écrasée sur le bord d''attaque suffit à le perturber, et les vitesses restent inférieures aux prévisions. Le 30 mai 1949, en piqué à 510 km/h, le premier prototype entre dans une violente oscillation de tangage attribuée au flottement des élevons ; **John Oliver Lancaster** s''éjecte et devient le premier pilote britannique à utiliser un siège éjectable **Martin-Baker** en situation d''urgence réelle.\n\n## Place dans l''histoire\nL''avion abandonné cesse d''osciller et se pose seul dans la campagne près de Southam, relativement peu endommagé. Armstrong Whitworth renonce alors à l''aile volante et se tourne vers l''**Apollo**, un avion de ligne à turbopropulseurs de formule classique. Le second prototype poursuit des vols expérimentaux au **Royal Aircraft Establishment** de Farnborough avant d''être démoli en juin 1954. L''A.W.52 a surtout montré que l''écoulement laminaire espéré ne se maintient pas sur une aile volante réelle.',
    E'## Genesis\nDuring the war **John Lloyd** of **Armstrong Whitworth** studied laminar-flow aerofoils for the Ministry of Supply; they cut drag as long as the wing surface stays perfectly smooth. He calculated that a flying wing with such a section would produce only a third of the drag of a conventional aircraft, and by 1943 had outlined a jet airliner of this kind. Before building such a giant the layout had to be proven at smaller scale: in late 1944 the Ministry ordered two jet prototypes, nominally as mail carriers, while a wooden glider, the **A.W.52G**, flew on 2 March 1945.\n\n## Design\nThe A.W.52 was an all-metal, moderately swept flying wing with a 27.4 m span and small fins and rudders at the wingtips. Elevons took up three-quarters of the trailing edge of the outer wing, and boundary-layer suction driven by the engines delayed tip stall. To preserve laminar flow the wings were built from the outside in, starting from pre-formed skins, with a surface smooth to within 50 micrometres. The two crew sat in tandem in a pressurised nacelle, between two engines buried in the centre section.\n\n## Testing\nThe first prototype, powered by two 22 kN **Rolls-Royce Nene** engines, flew on 13 November 1947; the second, fitted with less powerful **Rolls-Royce Derwent** engines, followed on 1 September 1948. The trials were disappointing: laminar flow could not be maintained, a single squashed fly on the leading edge was enough to upset it, and speeds fell short of expectations. On 30 May 1949, diving at 510 km/h, the first prototype entered a violent pitch oscillation blamed on elevon flutter; **John Oliver Lancaster** ejected and became the first British pilot to use a **Martin-Baker** ejection seat in a genuine emergency.\n\n## Place in history\nThe abandoned aircraft stopped oscillating and glided down by itself into open country near Southam with relatively little damage. Armstrong Whitworth then gave up on the flying wing and turned to the **Apollo**, a conventional turboprop airliner. The second prototype went on flying experimental sorties with the **Royal Aircraft Establishment** at Farnborough before being scrapped in June 1954. Above all, the A.W.52 showed that the hoped-for laminar flow cannot be kept on a real flying wing.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1944-01-01',
    '1947-11-13',
    NULL,
    805,
    2414,
    (SELECT id FROM manufacturer WHERE code = 'AW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Armstrong Whitworth A.W.52'), (SELECT id FROM tech WHERE name = 'Aile volante'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Armstrong Whitworth A.W.52'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.4,
  wingspan          = 27.4,
  height            = 4.4,
  wing_area         = 122.1,
  empty_weight      = 8918,
  mtow              = 15490,
  service_ceiling   = 10973,
  climb_rate        = 24.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Nene',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 22.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **A.W.52G** : planeur biplace en bois de 16,4 m d''envergure, premier vol remorqué le 2 mars 1945\n- **Premier prototype (TS363)** : deux Rolls-Royce Nene, premier vol le 13 novembre 1947, abandonné en vol le 30 mai 1949\n- **Second prototype** : deux Rolls-Royce Derwent, premier vol le 1er septembre 1948, utilisé par le RAE jusqu''à sa démolition en 1954\n- **Avion de ligne à aile volante** : projet à quatre ou six réacteurs qui justifiait le programme, jamais construit',
  variants_en       = E'- **A.W.52G**: two-seat wooden glider with a 16.4 m span, first towed flight on 2 March 1945\n- **First prototype (TS363)**: two Rolls-Royce Nene, first flight on 13 November 1947, abandoned in flight on 30 May 1949\n- **Second prototype**: two Rolls-Royce Derwent, first flight on 1 September 1948, used by the RAE until scrapped in 1954\n- **Flying-wing airliner**: four- or six-jet project that justified the programme, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Armstrong_Whitworth_A.W._52',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Armstrong_Whitworth_A.W.52',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Armstrong Whitworth A.W.52';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Armstrong Whitworth A.W.52';
