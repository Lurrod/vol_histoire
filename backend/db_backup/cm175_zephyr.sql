-- Fouga CM.175 Zéphyr
--
-- Photo : Fouga CM-175 Zéphyr Ferté 2019.jpg
--   licence CC BY-SA 4.0 — Tibboh
--   https://commons.wikimedia.org/wiki/File:Fouga_CM-175_Z%C3%A9phyr_Fert%C3%A9_2019.jpg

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
    'Fouga CM.175 Zéphyr',
    'Fouga CM.175 Zéphyr',
    'Fouga CM.175 Zéphyr',
    'Fouga CM.175 Zéphyr',
    'Le Magister de la Marine, qui a appris l''appontage aux pilotes de l''Aéronavale pendant 35 ans',
    'The Navy''s Magister, which taught French naval aviators to land on carriers for 35 years',
    '/assets/airplanes/fouga-zephyr.jpg',
    E'## Genèse\nEn 1953, la **Marine nationale** cherche un avion d''entraînement pour former ses futurs pilotes de jets : elle vient de recevoir ses premiers avions à réaction, les **Aquilon**, et ne peut plus s''en remettre aux seuls **North American SNJ**, devenus obsolètes. Plutôt que d''acheter aux États-Unis, elle retient la proposition de **Fouga** : une version embarquée du **CM.170 Magister**, d''abord appelée CM.170M Esquif. Le prototype vole le 31 juillet 1956 aux mains du pilote d''essai **Léon Bourrieau**.\n\n## Conception\nLe Zéphyr ressemble beaucoup au Magister, mais il est renforcé pour la vie à bord : structure consolidée, train d''atterrissage aux amortisseurs à longue course, crosse d''appontage et crocs de catapultage. Faute de sièges éjectables, il reçoit des verrières coulissantes, verrouillées ouvertes au catapultage et à l''appontage, ainsi qu''un phare dans le nez. Ses réservoirs de bout d''aile, plus petits, ne sont pas largables. Deux réacteurs **Turbomeca Marboré** de 3,9 kN le propulsent ; il peut emporter un panier de six roquettes sous chaque aile pour l''entraînement au tir, et deux mitrailleuses dans le nez, rarement montées.\n\n## Carrière opérationnelle\nLes essais à la mer se font depuis des porte-avions britanniques, le **HMS Bulwark** en août 1957 puis le **HMS Eagle** en mars 1958. Rebaptisé Zéphyr, car les avions embarqués portaient des noms de vents, et désigné CM.175 par Potez, qui a repris Fouga, le premier avion de série vole le 30 mai 1959 et entre en service en octobre à l''escadrille **59S**, l''école d''appontage d''Hyères. Elle n''en utilise que 14 à la fois, les autres tournant en réserve pour égaliser les heures de vol, et forme en 1962 la **Patrouille de voltige d''Hyères**. Les Zéphyr forment ensuite les pilotes d''**Alizé**, d''**Étendard IV** et de **Super-Étendard**, depuis l''Arromanches, le Clemenceau et le Foch, et assurent aussi des liaisons rapides.\n\n## Place dans l''histoire\nJamais exporté, le Zéphyr a formé pendant 35 ans les pilotes de l''aviation embarquée française. Il est retiré du service le 25 novembre 1994 sans successeur national : la qualification sur porte-avions se fait depuis aux États-Unis, sur les **T-45 Goshawk** de l''US Navy. Racheté à la Marine en 1995 et immatriculé F-AZPF, le n° 28 a été présenté 350 fois en meeting aux couleurs de la patrouille de la 59S.',
    E'## Genesis\nIn 1953 the **French Navy** was looking for a trainer to prepare its future jet pilots: it had just received its first jet aircraft, the **Aquilon**, and could no longer rely on obsolete **North American SNJs** alone. Rather than buying in the United States, it chose the proposal from **Fouga**: a carrier version of the **CM.170 Magister**, first called the CM.170M Esquif. The prototype flew on 31 July 1956, flown by test pilot **Léon Bourrieau**.\n\n## Design\nThe Zéphyr looked much like the Magister, but it was strengthened for life at sea: a reinforced structure, long-stroke undercarriage, an arrester hook and catapult hooks. As it had no ejection seats, it received sliding canopies that could be locked open for catapult launches and deck landings, as well as a nose-mounted light. Its smaller wingtip tanks could not be jettisoned. Two 3.9 kN **Turbomeca Marboré** turbojets powered it; it could carry a six-round rocket pod under each wing for weapons training, and two nose guns that were seldom fitted.\n\n## Operational career\nSea trials were flown from British carriers, **HMS Bulwark** in August 1957 and **HMS Eagle** in March 1958. Renamed Zéphyr, as French carrier aircraft bore the names of winds, and designated CM.175 by Potez, which had taken over Fouga, the first production aircraft flew on 30 May 1959 and entered service in October with **59S**, the deck-landing school at Hyères. The squadron used only 14 at a time, the others rotating through storage to even out flying hours, and in 1962 it formed the **Patrouille de Voltige d''Hyères** aerobatic team. Zéphyrs went on to train pilots for the **Alizé**, **Étendard IV** and **Super Étendard**, from the carriers Arromanches, Clemenceau and Foch, and also flew fast liaison sorties.\n\n## Place in history\nNever exported, the Zéphyr trained French naval aviators for 35 years. It was retired on 25 November 1994 with no French successor: carrier qualification has since been carried out in the United States, on US Navy **T-45 Goshawks**. Bought back from the Navy in 1995 and registered F-AZPF, No. 28 has been shown 350 times at air displays in the colours of the 59S team.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1953-01-01',
    '1956-07-31',
    '1959-10-01',
    715,
    925,
    (SELECT id FROM manufacturer WHERE code = 'FOU'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fouga CM.175 Zéphyr'), (SELECT id FROM tech WHERE name = 'Système de décollage et d''atterrissage sur porte-avions')),
((SELECT id FROM airplanes WHERE name = 'Fouga CM.175 Zéphyr'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fouga CM.175 Zéphyr'), (SELECT id FROM missions WHERE name = 'Entraînement au combat'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.06,
  wingspan          = 12.15,
  height            = 2.8,
  wing_area         = 17.3,
  empty_weight      = 2150,
  mtow              = 3200,
  service_ceiling   = 11000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Marboré IIA',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 3.92,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1959,
  production_end    = 1961,
  units_built       = 32,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **CM.170 Magister** : avion-école terrestre dont dérive le Zéphyr\n- **CM.170M Esquif** : deux prototypes navalisés (F-ZWUD et F-ZWUZ), premier vol le 31 juillet 1956\n- **CM.175 Zéphyr** : version de série de l''Aéronautique navale, 30 exemplaires livrés de 1959 à 1961\n- **Zéphyr n° 28 (F-AZPF)** : racheté à la Marine en 1995, présenté en meeting aux couleurs de la 59S',
  variants_en       = E'- **CM.170 Magister**: land-based trainer from which the Zéphyr was derived\n- **CM.170M Esquif**: two navalised prototypes (F-ZWUD and F-ZWUZ), first flown on 31 July 1956\n- **CM.175 Zéphyr**: French naval aviation production version, 30 delivered from 1959 to 1961\n- **Zéphyr No. 28 (F-AZPF)**: bought back from the Navy in 1995, shown at air displays in 59S colours',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Fouga_CM-175_Zéphyr',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fouga_CM.175_Zéphyr',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Tibboh',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Fouga CM.175 Zéphyr';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fouga CM.175 Zéphyr';
