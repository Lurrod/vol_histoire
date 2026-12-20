-- Gulfstream American Peregrine 600
--
-- Photo : N600GA-Peregrine-1981.jpg
--   licence CC BY-SA 3.0 — MilborneOne
--   https://commons.wikimedia.org/wiki/File:N600GA-Peregrine-1981.jpg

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
    'Gulfstream Peregrine 600',
    'Gulfstream Peregrine 600',
    'Gulfstream American Peregrine 600',
    'Gulfstream American Peregrine 600',
    'Un biplace d''entraînement à réaction dérivé d''un avion d''affaires, battu par le Fairchild T-46',
    'A jet trainer derived from a business aircraft, beaten by the Fairchild T-46',
    '/assets/airplanes/gulfstream-peregrine-600.jpg',
    E'## Genèse\nAu début des années 1980, **Gulfstream American** propose le Peregrine 600 comme candidat au programme Next Generation Trainer de l''**US Air Force**, qui cherche un nouvel avion d''entraînement à réaction. L''appareil est dérivé de l''avion d''affaires **Hustler** de la firme : il en reprend l''aile, l''empennage et l''arrière du fuselage.\n\n## Conception\nSeul l''avant du fuselage est nouveau : il accueille le pilote et l''instructeur côte à côte. Deux versions sont proposées. Le **Peregrine A**, à sièges côte à côte, reçoit un turbofan **Pratt & Whitney Canada JT15D-4** de 11 kN ; le **Peregrine B**, à sièges en tandem, deux **Williams WR44** de 7 kN. Les caractéristiques publiées, celles du Peregrine A, donnent 11,68 m de long pour 10,5 m d''envergure et 730 km/h à 6 100 m.\n\n## Essais\nLe premier vol date du 22 mai 1981. Le Peregrine est écarté au profit du **Fairchild T-46**, et les tentatives pour le vendre aux forces aériennes d''Australie, de Nouvelle-Zélande, du Japon et de Chine échouent aussi. Le prototype unique est détruit le 23 novembre 1983, peu après son décollage de Wiley Post Airport : le pilote, Bill Lawton, perd le contrôle de l''appareil et s''éjecte. Le projet est abandonné en 1985.\n\n## Place dans l''histoire\nLe Peregrine 600 n''a pas dépassé le stade du prototype. Son aile et l''arrière de son fuselage lui ont toutefois survécu : on les retrouve sur le **Gulfstream Peregrine**, avion d''affaires de Gulfstream Aerospace.',
    E'## Genesis\nIn the early 1980s **Gulfstream American** put forward the Peregrine 600 as a contender in the **US Air Force**''s Next Generation Trainer programme, which was looking for a new jet trainer. The aircraft was derived from the company''s **Hustler** business aircraft, keeping its wings, tail and rear fuselage.\n\n## Design\nOnly the forward fuselage was new: it seated pilot and instructor side by side. Two versions were offered. The **Peregrine A**, with side-by-side seats, had a single 11 kN **Pratt & Whitney Canada JT15D-4** turbofan; the **Peregrine B**, with tandem seating, two 7 kN **Williams WR44** turbofans. The published figures, those of the Peregrine A, give a length of 11.68 m, a span of 10.5 m and 730 km/h at 6,100 m.\n\n## Testing\nThe first flight took place on 22 May 1981. The Peregrine was passed over in favour of the **Fairchild T-46**, and attempts to sell it to the air forces of Australia, New Zealand, Japan and China also failed. The sole prototype was destroyed on 23 November 1983 shortly after taking off from Wiley Post Airport: the pilot, Bill Lawton, lost control and ejected. The project was cancelled in 1985.\n\n## Place in history\nThe Peregrine 600 never got beyond the prototype stage. Its wing and rear fuselage nonetheless outlived it: they reappear on the **Gulfstream Peregrine**, a business aircraft from Gulfstream Aerospace.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1981-05-22',
    NULL,
    730,
    2000,
    (SELECT id FROM manufacturer WHERE code = 'GUL'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Gulfstream Peregrine 600'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.68,
  wingspan          = 10.5,
  height            = 4.09,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 2812,
  service_ceiling   = 14630,
  climb_rate        = 26,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Canada JT15D-4',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 11.12,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Peregrine A** : sièges côte à côte, un turbofan Pratt & Whitney Canada JT15D-4 de 11 kN (version du prototype)\n- **Peregrine B** : sièges en tandem, deux turbofans Williams WR44 de 7 kN\n- Dérivé du **Hustler**, dont il reprend l''aile et l''empennage ; leur formule survit sur le Peregrine d''affaires',
  variants_en       = E'- **Peregrine A**: side-by-side seats, one 11 kN Pratt & Whitney Canada JT15D-4 turbofan (the prototype''s version)\n- **Peregrine B**: tandem seats, two 7 kN Williams WR44 turbofans\n- Derived from the **Hustler**, whose wing and tail it kept; their design lives on in the Peregrine business aircraft',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Gulfstream_Peregrine_600',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'MilborneOne',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Gulfstream Peregrine 600';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Gulfstream Peregrine 600';
