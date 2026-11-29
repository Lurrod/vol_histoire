-- Iliouchine Il-112V
--
-- Photo : United Aircraft Corporation Ilyushin Il-112V RF-41400 at Voronezh - Pridacha (UUOD).jpg
--   licence GFDL 1.2 — Marina Lystseva
--   https://commons.wikimedia.org/wiki/File:United_Aircraft_Corporation_Ilyushin_Il-112V_RF-41400_at_Voronezh_-_Pridacha_(UUOD).jpg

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
    'Iliouchine Il-112',
    'Ilyushin Il-112',
    'Iliouchine Il-112V',
    'Ilyushin Il-112V',
    'Successeur annoncé de l''An-26, il n''a volé qu''en un exemplaire, perdu en 2021',
    'The intended successor to the An-26 flew as a single example, lost in 2021',
    '/assets/airplanes/il112v.jpg',
    E'## Genèse\nLe projet Il-112 démarre en 1994 chez **Iliouchine**, en versions civile et militaire : avion de ligne de 40 places et cargo à rampe arrière destiné à remplacer l''**Antonov An-26**. Présenté en maquette au salon du Bourget 1995, l''**Il-112V** militaire concourt pour remplacer l''An-26, le **Yak-40** et le **Let L-410** face aux projets de Soukhoï (Su-80) et de Mikoyan (MiG-110). Lancé en développement complet le 8 avril 2003, il doit emporter 6 000 kg sur 3 000 km et entrer en service en 2008. Mais en mai 2010, crédits épuisés et sans prototype, le ministère de la Défense résilie le contrat et achète l''année suivante sept **Antonov An-140T**.\n\n## Conception\nRelancé en 2013 puis par un nouveau contrat du 14 novembre 2014 aux exigences très réduites, 5 000 kg sur 1 200 km, l''Il-112V est construit par l''usine aéronautique de **Voronej**. Ses deux turbopropulseurs **Klimov TV7-117ST** de 3 500 ch entraînent des hélices à six pales à pas réversible, sous une aile monobloc. De poids et de dimensions proches de l''An-26, il offre une cabine nettement plus large, pour 44 soldats équipés au lieu de 38. Sa consommation spécifique réduite de 38 % double la distance franchissable en convoyage, et un poste à six écrans ramène l''équipage de six à deux.\n\n## Essais\nDévoilé le 27 novembre 2018, le premier prototype vole le 30 mars 2019, puis est immobilisé pour un allègement de 800 kg ; des travaux sur la piste de l''usine retardent la reprise des vols jusqu''au 30 mars 2021. Le 17 août 2021, un incendie du moteur droit provoque l''écrasement de ce seul prototype volant près de l''aérodrome de Koubinka : les trois membres d''équipage sont tués, dont les pilotes d''essai **Nikolaï Kouïmov**, héros de la Fédération de Russie, et **Dmitri Komarov**. Le second prototype n''est jamais achevé, et les livraisons de série promises pour 2023 n''ont pas lieu.\n\n## Place dans l''histoire\nEn juillet 2023, le programme change de nature : Iliouchine doit dériver de l''Il-112 une version à turboréacteurs double flux, l''**Il-212**, qui garde fuselage, équipements et avionique mais reçoit des moteurs russes **PD-8**, un nouveau train et de nouveaux circuits carburant et hydraulique. Le PD-8 obtient sa certification de type le 5 juin 2026. Plus de trente ans après le lancement du projet, l''Il-112 n''a volé qu''en un exemplaire, et le successeur de l''An-26 reste à venir.',
    E'## Genesis\nThe Il-112 project began at **Ilyushin** in 1994, in civil and military versions: a 40-seat airliner and a cargo aircraft with a rear ramp to replace the **Antonov An-26**. Shown as a model at the 1995 Paris Air Show, the military **Il-112V** competed to replace the An-26, the **Yak-40** and the **Let L-410** against designs from Sukhoi (the Su-80) and Mikoyan (the MiG-110). Ordered into full development on 8 April 2003, it was to carry 6,000 kg over 3,000 km and enter service in 2008. But in May 2010, with the money spent and no prototype in sight, the Defence Ministry cancelled the contract and the following year bought seven **Antonov An-140T** instead.\n\n## Design\nRevived in 2013 and then by a new contract on 14 November 2014 with much lower requirements, 5,000 kg over 1,200 km, the Il-112V was built by the **Voronezh** aircraft plant. Its two 3,500 hp **Klimov TV7-117ST** turboprops drive six-bladed reversible-pitch propellers, under a one-piece wing. Close in weight and size to the An-26, it has a notably wider cabin, for 44 equipped soldiers instead of 38. Specific fuel consumption 38 per cent lower doubles its ferry range, and a six-screen cockpit cuts the crew from six to two.\n\n## Testing\nRolled out on 27 November 2018, the first prototype flew on 30 March 2019, then was grounded for an 800 kg weight reduction; runway repairs at the factory delayed further flights until 30 March 2021. On 17 August 2021 a fire in the right engine brought down this only flying prototype near Kubinka airfield: all three crew were killed, including test pilots **Nikolai Kuimov**, a Hero of the Russian Federation, and **Dmitry Komarov**. The second prototype was never completed, and the production deliveries promised for 2023 never happened.\n\n## Place in history\nIn July 2023 the programme changed course: Ilyushin was to derive a turbofan version from the Il-112, the **Il-212**, keeping the fuselage, equipment and avionics but receiving Russian **PD-8** engines, new landing gear and new fuel and hydraulic systems. The PD-8 received its type certificate on 5 June 2026. More than thirty years after the project began, the Il-112 has flown as a single example, and the An-26''s successor is still to come.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1994-01-01',
    '2019-03-30',
    NULL,
    NULL,
    2400,
    (SELECT id FROM manufacturer WHERE code = 'ILY'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-112'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-112'), (SELECT id FROM missions WHERE name = 'Transport logistique')),
((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-112'), (SELECT id FROM missions WHERE name = 'Largage de troupes')),
((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-112'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 24.15,
  wingspan          = 27.6,
  height            = 8.89,
  wing_area         = 65,
  empty_weight      = NULL,
  mtow              = 21000,
  service_ceiling   = 7600,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Klimov TV7-117ST (3 500 ch)',
  engine_count      = 2,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Il-112V** : transport militaire, un seul prototype volant (RF-41400), perdu le 17 août 2021 ; version abandonnée\n- **Second prototype** : réduit de 2 000 kg supplémentaires, jamais achevé\n- **Il-112T** : version civile cargo et passagers, abandonnée\n- **Il-212** : dérivé annoncé en 2023, à réacteurs PD-8, nouveau train et nouveaux circuits carburant et hydraulique',
  variants_en       = E'- **Il-112V**: military transport, a single flying prototype (RF-41400) lost on 17 August 2021; version cancelled\n- **Second prototype**: a further 2,000 kg lighter, never completed\n- **Il-112T**: civil cargo and passenger version, cancelled\n- **Il-212**: derivative announced in 2023, with PD-8 engines, new landing gear and new fuel and hydraulic systems',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Ilyushin_Il-112',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Marina Lystseva',
  image_licence     = 'GFDL 1.2'
WHERE name = 'Iliouchine Il-112';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Iliouchine Il-112';
