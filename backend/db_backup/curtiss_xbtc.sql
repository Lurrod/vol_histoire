-- Curtiss XBTC-2
--
-- Photo : Curtiss XBTC-2 Model B in flight.jpg
--   licence Public domain — USN
--   https://commons.wikimedia.org/wiki/File:Curtiss_XBTC-2_Model_B_in_flight.jpg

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
    'Curtiss XBTC',
    'Curtiss XBTC',
    'Curtiss XBTC-2',
    'Curtiss XBTC-2',
    'Un bombardier-torpilleur monoplace à hélices contrarotatives, retardé jusqu''à l''inutilité',
    'A single-seat torpedo and dive bomber with contra-rotating propellers, delayed until it was no longer needed',
    '/assets/airplanes/curtiss-xbtc.jpg',
    E'## Genèse\nDans les années 1930 et au début des années 1940, l''aéronavale américaine répartit ses bombardiers embarqués en deux types, torpilleur et bombardier en piqué, chacun à deux ou trois hommes d''équipage. La guerre montre qu''un pilote peut viser seul bombes et torpilles et naviguer grâce aux radiobalises, et des moteurs plus puissants dispensent du mitrailleur arrière. En janvier 1942, la Navy publie donc une spécification pour un monoplace réunissant les deux emplois, propulsé par le **Wright R-3350** de 2 200 ch et armé de quatre canons de 20 mm. **Curtiss** répond avec son Model 96 et propose une variante au **Pratt & Whitney R-4360** de 3 000 ch, à hélices contrarotatives ; la Navy retient les deux et commande deux XBTC-1 (R-3350) et deux XBTC-2 (R-4360).\n\n## Conception\nSeuls les deux XBTC-2 sont finalement commandés, le 31 décembre 1942 : Curtiss est débordé, notamment par le **SB2C Helldiver**, et la Navy donne au programme une faible priorité. L''avion emporte 2 000 l de carburant, une soute interne pour une bombe de 726 kg ou une torpille Mark 13, des aérofreins sur l''aile et des volets à fentes ; en piqué, la bombe est écartée de l''hélice par un trapèze en H. Deux panneaux d''aile externes sont étudiés, le « Model A » et le « Model B », ce dernier avec des volets « duplex » sous l''aile.\n\n## Essais\nFaute de priorité, le premier vol n''a lieu que le 20 janvier 1945, avec un R-4360 de présérie et l''aile « Model A ». Après un accident à l''atterrissage du premier prototype, le 3 mars, les hélices Curtiss Electric sont remplacées par des Aeroproducts, et l''avion reçoit plus tard l''aile « Model B ». Les deux appareils sont livrés au centre d''essais de la Navy à Patuxent River le 30 juillet 1946. Le second prototype s''écrase le 17 mars 1947 lors d''essais de décrochage, après une panne moteur ; le survivant est confié en août à la Naval Air Material Unit pour destruction.\n\n## Place dans l''histoire\nL''XBTC incarne l''idée, née de la guerre, d''un bombardier embarqué monoplace unique à la place du torpilleur et du bombardier en piqué, mais son programme, retardé, ne vole qu''au début de 1945. L''armée de l''air américaine lui attribue la désignation A-40 pour une version « dénavalisée » qui n''est jamais construite, car elle renonce à acquérir d''autres avions d''attaque monomoteurs. Seuls deux exemplaires ont volé, tous deux perdus ou mis au rebut en 1947.',
    E'## Genesis\nIn the 1930s and early 1940s the US Navy divided its carrier-borne bombers into two types, torpedo bomber and dive bomber, each with a crew of two or three. The war showed that a pilot could aim bombs and torpedoes alone and navigate with radio beacons, and more powerful engines made the rear gunner unnecessary. In January 1942 the Navy therefore issued a specification for a single-seater combining both roles, powered by the 2,200 hp **Wright R-3350** and armed with four 20 mm cannon. **Curtiss** answered with its Model 96 and proposed a variant using the 3,000 hp **Pratt & Whitney R-4360** with contra-rotating propellers; the Navy accepted both and ordered two XBTC-1 (R-3350) and two XBTC-2 (R-4360).\n\n## Design\nOnly the two XBTC-2 were finally ordered, on 31 December 1942: Curtiss was overwhelmed with work, notably on the **SB2C Helldiver**, and the Navy gave the programme a low priority. The aircraft carried 2,000 litres of fuel, an internal bay for a 726 kg bomb or a Mark 13 torpedo, dive brakes on the wing and slotted flaps; in a dive the bomb was swung clear of the propeller on an H-shaped trapeze. Two outer wing panels were developed, the "Model A" and the "Model B", the latter with "duplex" flaps under the wing.\n\n## Testing\nBecause of the low priority, the first flight did not take place until 20 January 1945, with a pre-production R-4360 and the "Model A" wing. After a landing accident with the first prototype on 3 March, the Curtiss Electric propellers were replaced by Aeroproducts ones, and the aircraft later received the "Model B" wing. Both aircraft were delivered to the Navy''s test centre at Patuxent River on 30 July 1946. The second prototype crashed on 17 March 1947 during stall tests after an engine failure; the survivor was handed over to the Naval Air Material Unit for disposal in August.\n\n## Place in history\nThe XBTC embodies the idea, born of the war, of a single-seat carrier bomber replacing both the torpedo bomber and the dive bomber, but its delayed programme did not fly until early 1945. The US Army Air Forces assigned the designation A-40 to a "de-navalised" version that was never built, as it decided not to acquire any more single-engined attack aircraft. Only two aircraft flew, both lost or disposed of in 1947.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1942-01-01',
    '1945-01-20',
    NULL,
    602,
    2953,
    (SELECT id FROM manufacturer WHERE code = 'CW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Curtiss XBTC'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Curtiss XBTC'), (SELECT id FROM tech WHERE name = 'Hélices contrarotatives'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Curtiss XBTC'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.89,
  wingspan          = 15.24,
  height            = 3.94,
  wing_area         = 39.5,
  empty_weight      = 6083,
  mtow              = 9825,
  service_ceiling   = 8000,
  climb_rate        = 11.4,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-4360 Wasp Major (3 000 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XBTC-1** : version prévue avec le Wright R-3350 Duplex-Cyclone, annulée fin 1942 avant construction\n- **XBTC-2** : version au Pratt & Whitney R-4360 Wasp Major, seule construite, en deux exemplaires\n- **A-40** : version « dénavalisée » proposée à l''armée de l''air américaine, aucun exemplaire construit',
  variants_en       = E'- **XBTC-1**: planned version with the Wright R-3350 Duplex-Cyclone, cancelled in late 1942 before construction\n- **XBTC-2**: version with the Pratt & Whitney R-4360 Wasp Major, the only one built, in two examples\n- **A-40**: "de-navalised" version proposed to the US Army Air Forces, none built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Curtiss_XBTC',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Curtiss_XBTC',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Curtiss XBTC';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Curtiss XBTC';
