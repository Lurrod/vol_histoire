-- Malmö MFI-10 Vipan
--
-- Photo : Malmo MFI-10B Vipan SE-CPI Han 02.05.70 edited-3.jpg
--   licence CC BY 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:Malmo_MFI-10B_Vipan_SE-CPI_Han_02.05.70_edited-3.jpg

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
    'Malmö MFI-10 Vipan',
    'Malmö MFI-10 Vipan',
    'Malmö MFI-10 Vipan',
    'Malmö MFI-10 Vipan',
    'Un monomoteur de liaison à structure en nid d''abeille, resté à trois exemplaires pour l''armée suédoise',
    'A honeycomb-structure utility monoplane that stayed at three aircraft for the Swedish Army',
    '/assets/airplanes/malmo-mfi10-vipan.jpg',
    E'## Genèse\nLe **MFI-10 Vipan** (« vanneau », en suédois) naît chez **Malmö Flygindustri** d''un besoin double : un avion utilitaire aussi bien civil que militaire. Le prototype civil vole en 1961 avec un moteur Lycoming O-320 de 160 ch.\n\n## Conception\nC''est un monoplan à aile haute haubanée, avec train fixe à roulette de queue et cabine pour un pilote et trois passagers. Sa particularité est le recours massif à la structure en nid d''abeille d''aluminium, pour l''aile, l''empennage et l''arrière du fuselage, l''avant étant en tubes d''acier soudés. Il atteint 236 km/h, franchit 1 000 km et décolle en 180 m.\n\n## Essais\nDeux prototypes militaires, les **MFI-10B**, sont construits pour l''armée de terre suédoise, avec un Lycoming O-360-A1A de 180 ch ; le premier vole le 27 juin 1962 et reçoit la désignation Fpl 54. Une variante plus puissante est envisagée mais n''est pas réalisée : le Vipan n''entre pas en production et reste à trois exemplaires.\n\n## Place dans l''histoire\nEn 1993, l''allemand **Rhein-Flugzeugbau** (RFB) propose de relancer l''avion en versions à roulette de queue ou à train tricycle, sans suite.',
    E'## Genesis\nThe **MFI-10 Vipan** ("Peewit" in English) was born at **Malmö Flygindustri** from a dual requirement: a utility aircraft for both civil and military use. The civil prototype flew in 1961 with a 160 hp Lycoming O-320 engine.\n\n## Design\nIt was a braced high-wing monoplane with a fixed tailwheel undercarriage and a cabin for a pilot and three passengers. Its distinctive feature was the extensive use of aluminium honeycomb structure for the wings, tail and rear fuselage, the forward fuselage being welded steel tube. It reached 236 km/h, had a range of 1,000 km and took off in 180 m.\n\n## Testing\nTwo military prototypes, the **MFI-10B**, were built for the Swedish Army with a 180 hp Lycoming O-360-A1A; the first flew on 27 June 1962 and was designated Fpl 54. A more powerful variant was planned but not carried out: the Vipan did not enter production and stayed at three aircraft.\n\n## Place in history\nIn 1993 Germany''s **Rhein-Flugzeugbau** (RFB) proposed reviving the aircraft in tailwheel or tricycle-gear versions, without result.',
    (SELECT id FROM countries WHERE code = 'SWE'),
    NULL,
    '1961-01-01',
    NULL,
    236,
    1000,
    (SELECT id FROM manufacturer WHERE code = 'MFI'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Malmö MFI-10 Vipan'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.9,
  wingspan          = 10.73,
  height            = 2.2,
  wing_area         = 15.7,
  empty_weight      = 650,
  mtow              = 1175,
  service_ceiling   = 4260,
  climb_rate        = 3.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming O-360-A1A (180 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1961,
  production_end    = 1962,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **MFI-10 Vipan** : prototype civil à moteur Lycoming O-320 de 160 ch, un exemplaire\n- **MFI-10B Vipan** : prototype militaire à Lycoming O-360-A1A de 180 ch, désigné Fpl 54, deux exemplaires\n- **MFI-10C Vipan** : version militaire à roulette de queue et moteur O-360-A de 200 ch, proposée par RFB\n- **MFI-10D Phönix** : version civile à train tricycle, proposée par RFB',
  variants_en       = E'- **MFI-10 Vipan**: civil prototype with a 160 hp Lycoming O-320, one built\n- **MFI-10B Vipan**: military prototype with a 180 hp Lycoming O-360-A1A, designated Fpl 54, two built\n- **MFI-10C Vipan**: military tailwheel version with a 200 hp O-360-A, proposed by RFB\n- **MFI-10D Phönix**: civil nosewheel version, proposed by RFB',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Malm%C3%B6_MFI-10_Vipan',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Malmö MFI-10 Vipan';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Malmö MFI-10 Vipan';
