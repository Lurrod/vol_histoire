-- Breguet Br.960 Vultur
--
-- Photo : Breguet 960 Vultur Paris Air Show 1953 286-MP-par-05229.jpg
--   licence Public domain — Unknown authorUnknown author or not provided
--   https://commons.wikimedia.org/wiki/File:Breguet_960_Vultur_Paris_Air_Show_1953_286-MP-par-05229.jpg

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
    'Breguet 960 Vultur',
    'Breguet 960 Vultur',
    'Breguet Br.960 Vultur',
    'Breguet Br.960 Vultur',
    'Un turbopropulseur devant, un réacteur derrière : le bombardier embarqué qui mena à l''Alizé',
    'A turboprop in front and a jet behind: the carrier attack aircraft that led to the Alizé',
    '/assets/airplanes/breguet-br960-vultur.jpg',
    E'## Genèse\nLe 12 novembre 1947, l''Aéronautique navale lance le programme d''un avion d''attaque et de lutte anti-sous-marine embarqué, capable d''emporter bombes, grenades, torpilles, roquettes et missiles guidés, et de décoller avec des fusées d''appoint. Le cahier des charges demande à la fois quatre heures d''endurance au niveau de la mer et des vitesses comprises entre 300 et 700 km/h, avec un équipage blindé. **Breguet** juge ces exigences contradictoires et ne voit qu''une issue : un avion à propulsion mixte.\n\n## Conception\nLe **Br.960 Vultur** associe un petit turbopropulseur **Armstrong Siddeley Mamba** dans le nez, économe pour la longue patrouille, et un turboréacteur **Rolls-Royce Nene** dans le fuselage arrière, mis en route pour la vitesse. Monoplan à aile basse, il a une voilure repliable hydrauliquement, un train tricycle et un poste côte à côte pour le pilote et le copilote. Sous le fuselage, un point d''emport reçoit une charge de bombes ou un radar de recherche en conteneur, et quatre lance-roquettes s''ajoutent sous les ailes.\n\n## Essais\nLe premier prototype vole le 4 août 1951 (certaines sources donnent le 3 août) ; il est si sous-motorisé qu''il ne peut voler à pleine charge sans le Nene. Le second, qui s''élève le 15 septembre 1952 avec un Mamba III plus puissant et un Nene 104, répond à toutes les exigences et réussit catapultages et appontages à Farnborough début 1953, faute d''installation française équipée. Les deux appareils décrochent sans avertissement. Le premier prototype est ensuite modifié en **Br.963**, pour essayer le soufflage de l''air sur l''extrados de l''aile.\n\n## Place dans l''histoire\nEn 1953-1954, l''Aéronavale se désintéresse de l''attaque à turbopropulseur mais cherche un chasseur de sous-marins dédié. Breguet retire le Nene du second prototype, installe un Mamba VI et un radar rétractable, et le rebaptise **Br.965 Épaulard** : il vole le 26 mars 1956 et ouvre directement la voie au **Breguet Alizé**. D''autres sources ajoutent que le Vultur était aussi trop lourd pour les porte-avions français de l''époque. Le programme d''attaque meurt, mais sa cellule survit dans l''avion de patrouille embarqué.',
    E'## Genesis\nOn 12 November 1947 Naval Aviation issued a specification for a carrier-based attack and anti-submarine aircraft able to carry bombs, depth charges, torpedoes, rockets and guided missiles, and to take off with rocket assistance. It asked for four hours'' endurance at sea level and speeds between 300 and 700 km/h, with an armoured crew. **Breguet** judged these demands contradictory and saw only one way out: a mixed-power aircraft.\n\n## Design\nThe **Br 960 Vultur** paired a small **Armstrong Siddeley Mamba** turboprop in the nose, frugal for long patrols, with a **Rolls-Royce Nene** turbojet in the rear fuselage, lit for speed. A low-wing monoplane, it had hydraulically folding wings, tricycle landing gear and a side-by-side cockpit for pilot and copilot. A single hardpoint under the fuselage carried bombs or a search radar in a container, and four launchers under the wings added rockets.\n\n## Testing\nThe first prototype flew on 4 August 1951 (some sources give 3 August); it was so underpowered that it could not fly at full load without the Nene. The second, airborne on 15 September 1952 with a more powerful Mamba III and a Nene 104, met every requirement and made successful catapult launches and deck landings at Farnborough in early 1953, as no French facility was equipped. Both aircraft stalled without warning. The first prototype was later modified as the **Br 963** to test air blown over the upper wing surface.\n\n## Place in history\nIn 1953-1954 the Aéronavale lost interest in a turboprop attack aircraft but wanted a dedicated submarine hunter. Breguet removed the Nene from the second prototype, fitted a Mamba VI and a retractable radar, and renamed it the **Br 965 Épaulard**: it flew on 26 March 1956 and was the direct forerunner of the **Breguet Alizé**. Other sources add that the Vultur was also too heavy for the carriers France then had. The attack programme died, but its airframe lived on in the carrier patrol aircraft.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1947-11-12',
    '1951-08-04',
    NULL,
    900,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BRG'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Breguet 960 Vultur'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Breguet 960 Vultur'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Breguet 960 Vultur'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.35,
  wingspan          = 16.7,
  height            = NULL,
  wing_area         = 36.3,
  empty_weight      = NULL,
  mtow              = 9800,
  service_ceiling   = 12800,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Armstrong Siddeley Mamba III (970 kW) + Rolls-Royce Nene 104',
  engine_count      = 2,
  engine_type       = 'Turbopropulseur et turboréacteur',
  engine_type_en    = 'Turboprop and turbojet',
  thrust_dry        = 22.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Br.960 Vultur** : deux prototypes à propulsion mixte, turbopropulseur Mamba et turboréacteur Nene\n- **Br.963** : le premier prototype modifié pour essayer le soufflage de l''air sur l''extrados de l''aile\n- **Br.965 Épaulard** : le second prototype transformé en démonstrateur anti-sous-marin, précurseur de l''Alizé\n- **Br.961 et Br.962** : projets monoplaces dénavalisés pour l''armée de l''Air, restés sur le papier',
  variants_en       = E'- **Br 960 Vultur**: two mixed-power prototypes, Mamba turboprop and Nene turbojet\n- **Br 963**: the first prototype modified to test air blown over the upper wing surface\n- **Br 965 Épaulard**: the second prototype rebuilt as an anti-submarine demonstrator, forerunner of the Alizé\n- **Br 961 and Br 962**: single-seat de-navalised proposals for the Air Force, never built',

  -- Strate 4 : qualitatif
  nickname          = 'Vultur',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Breguet_Br.960_Vultur',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Breguet_960_Vultur',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Breguet 960 Vultur';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Breguet 960 Vultur';
