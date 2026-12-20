-- Mississippi State University XV-11A Marvel
--
-- Photo : XV-11A Marvel.jpg
--   licence Public domain — Unknown U.S. Army photographer
--   https://commons.wikimedia.org/wiki/File:XV-11A_Marvel.jpg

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
    'XV-11 Marvel',
    'Mississippi State University XV-11 Marvel',
    'Mississippi State University XV-11A Marvel',
    'Mississippi State University XV-11A Marvel',
    'Un avion tout en fibre de verre qui aspirait l''air par un million de trous pour décoller court',
    'An all-fibreglass aircraft that sucked air through a million holes to take off short',
    '/assets/airplanes/xv11-marvel.jpg',
    E'## Genèse\nDepuis le début des années 1950, le département d''aérophysique de la **Mississippi State University** étudie pour l''Office of Naval Research et l''armée de terre américaine le contrôle de la couche limite, d''abord sur un planeur **Schweizer TG-3**, un **Piper L-21** et un **Cessna O-1**. Sur la foi de ces résultats, l''US Army lui confie le développement d''un nouvel avion de recherche à décollage court : le **XV-11 Marvel**, pour *Mississippi Aerophysics Research Vehicle, Extended Latitude*.\n\n## Conception\nC''est un monoplan à aile haute, mû par un turbopropulseur **Allison T63** qui entraîne une hélice carénée propulsive. Sa structure est entièrement en fibre de verre, ce qui en fait le premier avion tout composite. Une soufflante entraînée par le moteur aspire l''air à travers plus d''un million de minuscules perforations de l''aile et du fuselage, pour contrôler la couche limite ; à la place de volets classiques, l''aile se déforme à l''arrière pour changer de cambrure. L''empennage est fixé au carénage de l''hélice. Le train « Pantobase » loge des roues en tandem dans deux flotteurs en bois suspendus, pour évoluer sur terrain rude, voire sur l''eau.\n\n## Essais\nLes principes de l''aile et de l''hélice carénée sont d''abord essayés sur un banc d''essai à moteur à pistons, le **XAZ-1 Marvelette**. L''appareil complet, construit par la **Parsons Corporation** de Traverse City (Michigan), vole pour la première fois le 1er décembre 1965. Il achève en 1969 un programme de 100 heures de vol pour l''US Army, au cours duquel il décolle en 38 m ; le contrôle de la couche limite se révèle moins efficace qu''espéré, mais livre une masse de données. L''avion est ensuite mis en réserve.\n\n## Place dans l''histoire\nSorti de réserve, l''appareil devient le **Marvel II** : moteur de 313 kW (420 ch) et aile de 11,24 m, premier vol le 17 août 1982, comme démonstrateur d''avion utilitaire à décollage court pour l''Arabie saoudite. Les essais à Taïf montrent un train inadapté au sable mou et une puissance encore insuffisante ; il retourne dans le Mississippi. Exposé en 2000 à l''EAA AirVenture, il est donné en 2004 au Southern Museum of Flight de Birmingham (Alabama). L''exemplaire unique n''a pas eu de suite en série.',
    E'## Genesis\nSince the early 1950s the Department of Aerophysics at **Mississippi State University** had studied boundary layer control for the Office of Naval Research and the US Army, first on a modified **Schweizer TG-3** glider, a **Piper L-21** and a **Cessna O-1**. On the strength of these results the US Army entrusted it with developing a new STOL research aircraft: the **XV-11 Marvel**, for *Mississippi Aerophysics Research Vehicle, Extended Latitude*.\n\n## Design\nIt was a shoulder-winged monoplane driven by an **Allison T63** turboprop turning a pusher ducted propeller. Its structure was entirely fibreglass, making it the first all-composite aircraft. An engine-driven blower drew air through more than a million tiny perforations in the wings and fuselage to control the boundary layer; instead of conventional flaps, the wing deformed at the rear to change its camber. The tail surfaces were attached to the propeller duct. The "Pantobase" undercarriage housed tandem wheels in two sprung wooden pontoons, to operate from rough ground or even water.\n\n## Testing\nThe principles of the wing and ducted propeller were first tried on a piston-engined test bed, the **XAZ-1 Marvelette**. The full-sized aircraft, built by the **Parsons Corporation** of Traverse City, Michigan, first flew on 1 December 1965. It completed a 100-hour flying programme for the US Army in 1969, taking off within 38 m; the boundary layer control proved less effective than hoped, but yielded a large amount of data. The aircraft was then put into storage.\n\n## Place in history\nBrought out of storage, the aircraft became the **Marvel II**: a 313 kW (420 hp) engine and an 11.24 m wing, first flown on 17 August 1982 as a proof-of-concept for a short take-off utility aircraft for Saudi Arabia. Trials at Ta''if showed an undercarriage unsuited to soft sand and power that was still insufficient; it returned to Mississippi. Displayed at EAA AirVenture in 2000, it was donated in 2004 to the Southern Museum of Flight in Birmingham, Alabama. The single aircraft had no production successor.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1965-12-01',
    NULL,
    362,
    426,
    (SELECT id FROM manufacturer WHERE code = 'MSU'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'XV-11 Marvel'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'XV-11 Marvel'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.11,
  wingspan          = 7.99,
  height            = 2.65,
  wing_area         = 9.8,
  empty_weight      = 888,
  mtow              = 1188,
  service_ceiling   = 4600,
  climb_rate        = 9.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Allison T63-A-5A (316 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1965,
  production_end    = 1965,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XV-11A Marvel** : version d''origine, turbopropulseur T63 de 316 ch, aile de 7,99 m\n- **Marvel II** : version de 1982, moteur de 420 ch et aile de 11,24 m, essayée en Arabie saoudite\n- **XAZ-1 Marvelette** : banc d''essai à moteur à pistons qui l''a précédé',
  variants_en       = E'- **XV-11A Marvel**: original version, 316 hp T63 turboprop, 7.99 m wing\n- **Marvel II**: 1982 version, 420 hp engine and 11.24 m wing, tested in Saudi Arabia\n- **XAZ-1 Marvelette**: the piston-engined test bed that preceded it',

  -- Strate 4 : qualitatif
  nickname          = 'Marvel',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Mississippi_State_University_XV-11_Marvel',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'XV-11 Marvel';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'XV-11 Marvel';
