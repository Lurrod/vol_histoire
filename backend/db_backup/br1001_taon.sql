-- Breguet Br.1001 Taon
--
-- Photo : Breguet Br1001 (c-n 02, E) 1989-03-24 Andre Gerwing Collection ID 004554.jpg
--   licence CC BY-SA 4.0 — André Gerwing
--   https://commons.wikimedia.org/wiki/File:Breguet_Br1001_(c-n_02,_E)_1989-03-24_Andre_Gerwing_Collection_ID_004554.jpg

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
    'Breguet Taon',
    'Breguet Taon',
    'Breguet Br.1001 Taon',
    'Breguet Br.1001 Taon',
    'Le favori du concours de chasseur léger de l''OTAN, battu par le Fiat G.91 malgré deux records de vitesse',
    'Front-runner in NATO''s light strike fighter contest, beaten by the Fiat G.91 despite two speed records',
    '/assets/airplanes/breguet-taon.jpg',
    E'## Genèse\nEn 1953, l''OTAN publie la **NBMR-1** (*NATO Basic Military Requirement 1*), un appel à projets pour un chasseur d''attaque léger commun aux forces aériennes de l''Alliance. **Breguet** y répond avec le Br.1001, baptisé Taon : l''insecte, mais aussi l''anagramme d''OTAN et de NATO. Le 30 juin 1955, l''OTAN annonce les projets retenus, dans l''ordre : le Taon, le **Fiat G.91** et le **Dassault Mystère XXVI**. Breguet reçoit un contrat pour trois prototypes.\n\n## Conception\nLe Taon est un monoplan compact à aile médiane, aux voilures et empennages en flèche, monté sur un train tricycle escamotable. Il applique la **loi des aires**, alors toute récente, un choix qui allonge son développement. Il partage ses entrées d''air, son empennage et son poste de pilotage avec le **Breguet 1100**, mais son fuselage est plus court et plus étroit, et il n''a qu''un réacteur, un **Bristol Orpheus BOr.3** de 21,6 kN, le moteur de neuf des dix projets présentés au concours. Sa structure fait appel au nid d''abeilles collé.\n\n## Essais\nLe premier prototype vole le 26 juillet 1957, près d''un an après le G.91 ; le second, amélioré, a un fuselage un peu plus long. En septembre 1957, les trois finalistes sont évalués au **Centre d''essais en vol** de Brétigny-sur-Orge, où le G.91 se montre supérieur : il est déclaré vainqueur en janvier 1958. Trois mois plus tard, les ministres de la Défense de l''OTAN conviennent que le G.91 sera le premier chasseur d''attaque léger de l''Alliance et que le Taon suivra en 1961. Entre-temps, le Taon bat deux records internationaux de vitesse sur circuit fermé de 1 000 km : 1 046,65 km/h le 25 avril 1958, puis 1 075 km/h le 23 juillet.\n\n## Place dans l''histoire\nAucune commande ne vient, ni de l''armée de l''air ni d''un autre pays : le gouvernement français préfère développer le **Dassault Étendard VI**, dérivé du Mystère XXVI, et seuls deux Taon sont construits. Le travail n''est pas perdu pour autant : le **SEPECAT Jaguar** franco-britannique reprend son aile en flèche, et la construction en nid d''abeilles collé se retrouve sur l''avion de patrouille maritime **Breguet 1150 Atlantic**.',
    E'## Genesis\nIn 1953 NATO issued **NBMR-1** (NATO Basic Military Requirement 1), a call for a light strike fighter common to the Alliance''s air forces. **Breguet** answered with the Br.1001, named Taon: French for gadfly, but also an anagram of NATO and of its French form, OTAN. On 30 June 1955 NATO announced the winning projects, in order: the Taon, the **Fiat G.91** and the **Dassault Mystère XXVI**. Breguet received a contract for three prototypes.\n\n## Design\nThe Taon was a compact mid-wing monoplane with swept wings and tail surfaces and a retractable tricycle undercarriage. It applied the newly discovered **area rule**, a choice that prolonged its development. It shared its air intakes, tail and cockpit with the **Breguet 1100**, but had a shorter, narrower fuselage and a single engine, a 21.6 kN **Bristol Orpheus BOr.3**, the powerplant of nine of the ten designs submitted to the competition. Its structure used bonded honeycomb.\n\n## Testing\nThe first prototype flew on 26 July 1957, almost a year after the G.91; the second, improved, had a slightly longer fuselage. In September 1957 the three finalists were evaluated at the **Centre d''Essais en Vol** at Brétigny-sur-Orge, where the G.91 proved superior; it was declared the winner in January 1958. Three months later NATO defence ministers agreed that the G.91 would be the Alliance''s first light strike fighter and that the Taon would follow in 1961. Meanwhile the Taon set two international speed records over a 1,000 km closed circuit: 1,046.65 km/h on 25 April 1958, then 1,075 km/h on 23 July.\n\n## Place in history\nNo order came, either from the French Air Force or from any other country: the French government preferred to develop the **Dassault Étendard VI**, derived from the Mystère XXVI, and only two Taons were built. The work was not wasted: the Anglo-French **SEPECAT Jaguar** reused its swept wing, and the bonded honeycomb construction reappeared on the **Breguet 1150 Atlantic** maritime patrol aircraft.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1953-01-01',
    '1957-07-26',
    NULL,
    1194,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'BRG'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Breguet Taon'), (SELECT id FROM tech WHERE name = 'Aile en flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Breguet Taon'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.68,
  wingspan          = 6.8,
  height            = 3.7,
  wing_area         = 14.7,
  empty_weight      = NULL,
  mtow              = 5000,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Bristol Orpheus BOr.3',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 21.6,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Br.1001 n° 01** : premier prototype, Bristol Orpheus BOr.3, premier vol le 26 juillet 1957\n- **Br.1001 n° 02** : second prototype amélioré, au fuselage légèrement allongé\n- **Br.1002** : projet d''intercepteur armé de missiles, non construit\n- **Br.1004** : version de série prévue, Orpheus BOr.12 et aile du Breguet 1100, non construite',
  variants_en       = E'- **Br.1001 No. 01**: first prototype, Bristol Orpheus BOr.3, first flown on 26 July 1957\n- **Br.1001 No. 02**: improved second prototype with a slightly longer fuselage\n- **Br.1002**: proposed missile-armed interceptor, not built\n- **Br.1004**: planned production version with an Orpheus BOr.12 and the Breguet 1100 wing, not built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Breguet_Br.1001_Taon',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Breguet_1001_Taon',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'André Gerwing',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Breguet Taon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Breguet Taon';
