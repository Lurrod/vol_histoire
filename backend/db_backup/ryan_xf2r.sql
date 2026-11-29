-- Ryan XF2R-1 Dark Shark
--
-- Photo : Ryan Aeronautical, XF-2R, Dark Shark.jpg
--   licence Public domain — SDASM
--   https://commons.wikimedia.org/wiki/File:Ryan_Aeronautical,_XF-2R,_Dark_Shark.jpg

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
    'Ryan XF2R Dark Shark',
    'Ryan XF2R Dark Shark',
    'Ryan XF2R-1 Dark Shark',
    'Ryan XF2R-1 Dark Shark',
    'Le Fireball passé au turbopropulseur, plus rapide mais venu trop tard pour la propulsion mixte',
    'The Fireball converted to turboprop power, faster but too late for mixed-power fighters',
    '/assets/airplanes/ryan-xf2r-dark-shark.jpg',
    E'## Genèse\nLe Dark Shark prolonge l''idée du **Ryan FR Fireball**, premier avion de l''US Navy doté d''un réacteur, qui associait un moteur en étoile à un turboréacteur d''appoint. Cette formule mixte devait pallier la lenteur d''accélération des premiers réacteurs, jugée dangereuse à bord d''un porte-avions. Ryan remplace cette fois le moteur à pistons par un turbopropulseur **General Electric T31**, entraînant une hélice quadripale Hamilton Standard. Le **XFR-4**, un Fireball modifié, sert de banc d''essai pour l''installation du réacteur, et le prototype unique, désigné XF2R-1, vole en novembre 1946.\n\n## Conception\nLe XF2R-1 conserve la formule du Fireball : un monoplace à aile basse et train tricycle, avec un turboréacteur **General Electric J31** de 7,1 kN dans le fuselage arrière, alimenté par des entrées d''air au bord d''attaque des ailes. Le turbopropulseur de 1 760 ch améliore nettement les performances, avec 800 km/h au niveau de la mer et une vitesse ascensionnelle de 24,6 m/s. L''aile garde le profil laminaire du Fireball, mais l''avion est un peu plus grand, avec 12,8 m d''envergure. L''armement prévu reste de quatre mitrailleuses de 12,7 mm.\n\n## Essais\nRyan propose ensuite un **XF2R-2**, qui remplacerait le J31 par un **Westinghouse J34**, avec une dérive à sommet carré et des prises d''air NACA sur les flancs du fuselage avant. Les sources divergent sur son sort : pour les unes, il est annulé sans être construit ; pour les autres, le prototype est modifié à ce standard à la demande de l''US Air Force, qui essaie alors un avion de formule voisine, le **Convair XP-81**. Le Dark Shark se montre performant, mais l''US Navy a renoncé au chasseur à propulsion combinée.\n\n## Place dans l''histoire\nLa Navy lui préfère les chasseurs entièrement à réaction, jugés supérieurs, et le Dark Shark ne dépasse jamais le stade du prototype. Il clôt ainsi la courte lignée des chasseurs mixtes de Ryan, ouverte par le Fireball en pleine Seconde Guerre mondiale. Son association d''un turbopropulseur et d''un réacteur rejoint celle du XP-81 parmi les voies explorées puis abandonnées dans l''immédiat après-guerre, quand le réacteur seul s''impose.',
    E'## Genesis\nThe Dark Shark extended the idea behind the **Ryan FR Fireball**, the US Navy''s first aircraft with a jet engine, which paired a radial engine with a booster turbojet. This mixed formula was meant to offset the slow acceleration of early jets, considered dangerous aboard a carrier. This time Ryan replaced the piston engine with a **General Electric T31** turboprop driving a four-bladed Hamilton Standard propeller. The **XFR-4**, a modified Fireball, served as a testbed for the jet installation, and the single prototype, designated XF2R-1, flew in November 1946.\n\n## Design\nThe XF2R-1 kept the Fireball''s layout: a single-seat, low-wing monoplane with tricycle gear and a 7.1 kN **General Electric J31** turbojet in the rear fuselage, fed by intakes in the wing leading edges. The 1,760 shp turboprop markedly improved performance, giving 800 km/h at sea level and a climb rate of 24.6 m/s. The wing kept the Fireball''s laminar-flow aerofoil, but the aircraft was slightly larger, with a 12.8 m span. Planned armament remained four 12.7 mm machine guns.\n\n## Testing\nRyan then proposed an **XF2R-2**, replacing the J31 with a **Westinghouse J34**, with a squared-off fin and NACA intakes on the sides of the forward fuselage. Sources differ on its fate: according to some, it was cancelled without being built; according to others, the prototype was modified to this standard at the request of the US Air Force, which was then testing a similar design, the **Convair XP-81**. The Dark Shark proved capable, but the US Navy had given up on the combination fighter.\n\n## Place in history\nThe Navy preferred all-jet fighters, considered superior, and the Dark Shark never progressed beyond the prototype stage. It thus closed Ryan''s short line of mixed-power fighters, opened by the Fireball in the middle of the Second World War. Its pairing of a turboprop and a jet joins the XP-81''s among the paths explored and then abandoned in the immediate post-war years, as the pure jet took over.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1946-11-01',
    NULL,
    800,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'RYA'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Ryan XF2R Dark Shark'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Ryan XF2R Dark Shark'), (SELECT id FROM armement WHERE name = 'M3 Browning 12,7 mm'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Ryan XF2R Dark Shark'), (SELECT id FROM missions WHERE name = 'Essais en vol')),
((SELECT id FROM airplanes WHERE name = 'Ryan XF2R Dark Shark'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.97,
  wingspan          = 12.8,
  height            = 4.27,
  wing_area         = 28.3,
  empty_weight      = NULL,
  mtow              = 4990,
  service_ceiling   = 11900,
  climb_rate        = 24.6,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'General Electric T31 (1 760 ch) + General Electric J31 (7,1 kN)',
  engine_count      = 2,
  engine_type       = 'Turbopropulseur et turboréacteur',
  engine_type_en    = 'Turboprop and turbojet',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **XF2R-1** : prototype unique, turbopropulseur T31 et turboréacteur J31, premier vol en novembre 1946\n- **XF2R-2** : version à réacteur Westinghouse J34, dérive à sommet carré et prises d''air NACA latérales\n- **XFR-4** : Fireball à réacteur J34 ayant servi de banc d''essai à l''installation du réacteur',
  variants_en       = E'- **XF2R-1**: single prototype, T31 turboprop and J31 turbojet, first flight in November 1946\n- **XF2R-2**: version with a Westinghouse J34 jet, squared-off fin and side-mounted NACA intakes\n- **XFR-4**: J34-powered Fireball used as a testbed for the jet installation',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Ryan_XF2R_Dark_Shark',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Ryan_XF2R_Dark_Shark',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'San Diego Air & Space Museum',
  image_licence     = 'Public domain'
WHERE name = 'Ryan XF2R Dark Shark';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Ryan XF2R Dark Shark';
