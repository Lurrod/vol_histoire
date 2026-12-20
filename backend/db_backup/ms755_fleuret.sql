-- Morane-Saulnier MS.755 Fleuret
--
-- Photo : Morane-Saulnier MS.755 Fleuret 286-MP-par-05199.jpg
--   licence Public domain — Unknown authorUnknown author or not provided
--   https://commons.wikimedia.org/wiki/File:Morane-Saulnier_MS.755_Fleuret_286-MP-par-05199.jpg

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
    'Morane-Saulnier MS.755 Fleuret',
    'Morane-Saulnier MS.755 Fleuret',
    'Morane-Saulnier MS.755 Fleuret',
    'Morane-Saulnier MS.755 Fleuret',
    'Biplace d''école à deux réacteurs, battu par le Fouga Magister mais père du Paris',
    'A twin-jet two-seat trainer, beaten by the Fouga Magister but father of the Paris',
    '/assets/airplanes/morane-saulnier-ms755-fleuret.jpg',
    E'## Genèse\nLe **MS.755 Fleuret** est conçu et construit par **Morane-Saulnier** pour concourir à une commande de l''armée de l''Air française : un biplace d''entraînement à réaction. Ses plans sont dessinés par l''ingénieur Paul-René Gauthier, responsable technique de la firme. Un seul exemplaire sera construit.\n\n## Conception\nC''est un monoplan cantilever à aile médiane basse, empennage en T et poste de pilotage côte à côte, mû par deux turboréacteurs **Turbomeca Marboré II** de 3,9 kN. D''une envergure de 9,56 m pour 9,70 m de long, il pèse 1 905 kg à vide et 3 050 kg au maximum, atteint 720 km/h à 6 000 m et peut monter à 12 000 m. Son armement prévu est léger : deux mitrailleuses de 7,5 mm, deux bombes de 50 kg et quatre roquettes.\n\n## Essais\nLe prototype, immatriculé F-ZWRS, vole pour la première fois le 29 janvier 1953 (certaines sources donnent le 26). L''armée de l''Air ne le commande pas et achète le **Fouga CM.170 Magister**. En mars 1954, l''unique Fleuret est démonté, mis en caisse et envoyé à Begumpet, en Inde, pour des essais en climat tropical et d''aptitude à l''instruction avec l''armée de l''Air indienne. Les pilotes indiens, impressionnés, y font passer des élèves de 10 heures de vol puis de zéro heure, qui lâchent seuls sans difficulté ; un jour, deux pilotes confirmés tirent 8,5 g en ressource, bien plus que les pilotes d''usine, sans dommage. Les essais s''achèvent en juin 1954.\n\n## Place dans l''histoire\nSans commande, le Fleuret reste un prototype unique. Il est pourtant à l''origine du **MS.760 Paris**, développement agrandi à quatre places qui prolonge sa formule bimoteur à réaction. On retrouve aussi un MS.755 dans le film *Une Parisienne*, où Brigitte Bardot et Charles Boyer ont piloté l''appareil.',
    E'## Genesis\nThe **MS.755 Fleuret** was designed and built by **Morane-Saulnier** to compete for an order from the French Air Force: a two-seat jet trainer. Its plans were drawn by engineer Paul-René Gauthier, the firm''s technical manager. Only one example would be built.\n\n## Design\nIt was a low mid-wing cantilever monoplane with a T-tail and side-by-side seating, powered by two 3.9 kN **Turbomeca Marboré II** turbojets. With a span of 9.56 m and a length of 9.70 m, it weighed 1,905 kg empty and 3,050 kg at most, reached 720 km/h at 6,000 m and could climb to 12,000 m. Its planned armament was light: two 7.5 mm machine guns, two 50 kg bombs and four rockets.\n\n## Testing\nThe prototype, registered F-ZWRS, first flew on 29 January 1953 (some sources give the 26th). The Air Force did not order it and bought the **Fouga CM.170 Magister** instead. In March 1954 the sole Fleuret was disassembled, crated and shipped to Begumpet, India, for tropical trials and trainer-suitability tests with the Indian Air Force. The Indian pilots, impressed, put students with 10 hours and then zero hours on it, and they soloed without difficulty; one day two senior pilots pulled 8.5 g out of a dive, far more than the factory pilots had reached, without damage. The trials ended in June 1954.\n\n## Place in history\nWithout an order, the Fleuret remained a one-off prototype. It is nevertheless the origin of the **MS.760 Paris**, an enlarged four-seat development that carried on its twin-jet formula. An MS.755 also appears in the film *Une Parisienne*, in which Brigitte Bardot and Charles Boyer flew the aircraft.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    NULL,
    '1953-01-29',
    NULL,
    720,
    725,
    (SELECT id FROM manufacturer WHERE code = 'MS'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Morane-Saulnier MS.755 Fleuret'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Morane-Saulnier MS.755 Fleuret'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.7,
  wingspan          = 9.56,
  height            = 2.73,
  wing_area         = 18.0,
  empty_weight      = 1905,
  mtow              = 3050,
  service_ceiling   = 12000,
  climb_rate        = 17.0,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Marboré II',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 3.9,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **MS.755 Fleuret** : prototype unique F-ZWRS, biplace côte à côte à deux Marboré II\n- **Essais indiens** : mars à juin 1954, à Begumpet, avec l''armée de l''Air indienne\n- **MS.760 Paris** : développement agrandi à quatre places, issu du Fleuret',
  variants_en       = E'- **MS.755 Fleuret**: sole prototype F-ZWRS, side-by-side two-seater with two Marboré IIs\n- **Indian trials**: March to June 1954, at Begumpet, with the Indian Air Force\n- **MS.760 Paris**: enlarged four-seat development derived from the Fleuret',

  -- Strate 4 : qualitatif
  nickname          = 'Fleuret',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Morane-Saulnier_MS.755_Fleuret',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Morane-Saulnier_MS.755_Fleuret',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Morane-Saulnier MS.755 Fleuret';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Morane-Saulnier MS.755 Fleuret';
