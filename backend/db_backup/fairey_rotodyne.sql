-- Fairey Rotodyne
--
-- Photo : Fairey Rotodyne XE521.jpg
--   licence Public domain — Fairey Gyrodyne
--   https://commons.wikimedia.org/wiki/File:Fairey_Rotodyne_XE521.jpg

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
    'Fairey Rotodyne',
    'Fairey Rotodyne',
    'Fairey Rotodyne',
    'Fairey Rotodyne',
    'Girodyne de transport à tuyères en bout de pales, conçu pour relier les centres-villes',
    'Tip-jet compound gyroplane transport, designed to fly from city centre to city centre',
    '/assets/airplanes/fairey-rotodyne.jpg',
    E'## Genèse\nLe **Rotodyne** prolonge les recherches de **Fairey Aviation** sur le girodyne, formule de giravion défendue par le **Dr J.A.J. Bennett** : le **FB-1 Gyrodyne** avait battu le 28 juin 1948 le record du monde de vitesse des hélicoptères, à 200 km/h. En 1951-1952, la compagnie **British European Airways** (BEA) réclame un « autobus » à voilure tournante d''au moins 30 places pour relier les grandes villes. En avril 1953, Fairey retient le turbopropulseur **Napier Eland**, et le ministère de l''Approvisionnement commande un prototype unique, le XE521, à des fins de recherche. En 1956, faute d''intérêt militaire, le programme ne repose plus que sur des budgets civils.\n\n## Conception\nLe Rotodyne est un autogire combiné : un fuselage rectangulaire pour 40 à 50 passagers, une aile fixe et un grand rotor quadripale de 27,43 m. Au décollage et à l''atterrissage, des compresseurs entraînés par les deux Eland envoient de l''air par le bord d''attaque des ailes jusqu''à la tête du rotor ; mélangé au carburant, il brûle dans des **tuyères en bout de pales**. Ce rotor ne transmet aucun couple au fuselage et se passe donc de rotor anticouple. En croisière, les tuyères s''éteignent : le rotor tourne en autorotation, les hélices tirent l''appareil et les ailes portent jusqu''à la moitié du poids.\n\n## Essais\nLe 6 novembre 1957, **Ron Gellatly** et **John Morton** effectuent le premier vol ; le 10 avril 1958, le Rotodyne réussit sa première transition du vol vertical au vol horizontal, et retour. Le 5 janvier 1959, il établit le record du monde de vitesse des convertibles, à 307,2 km/h sur un circuit fermé d''une centaine de kilomètres. Il tient le stationnaire sur un seul moteur, se pose en autogire et soulève même un pont métallique de 30 m. BEA signe une lettre d''intention pour six appareils, New York Airways pour cinq, et la RAF envisage douze transports militaires. En mai 1960, il a transporté près de 1 000 personnes en 350 vols et réalisé 230 transitions, sans accident.\n\n## Place dans l''histoire\nDeux défauts le poursuivent : un rotor plus lourd que prévu et, surtout, le vacarme des tuyères. Fairey passe sous le contrôle de **Westland** en mai 1960, la RAF se détourne du projet et le gouvernement refuse d''aller plus loin : le financement officiel s''arrête le 26 février 1962, et BEA renonce à cause du bruit. Le prototype est démantelé ; seuls une section de fuselage, les pales et le mât du rotor subsistent au Helicopter Museum de Weston-super-Mare. L''hélicoptère expérimental **Eurocopter X3** de 2010 en partage la formule générale, en bien plus petit.',
    E'## Genesis\nThe **Rotodyne** grew out of **Fairey Aviation**''s work on the gyrodyne, a rotorcraft formula championed by **Dr J.A.J. Bennett**: the **FB-1 Gyrodyne** had set a world helicopter speed record of 200 km/h on 28 June 1948. In 1951-1952 **British European Airways** (BEA) called for a rotary-wing ''bus'' with at least 30 seats to link major cities. After trying several engines, Fairey chose the **Napier Eland** turboprop in April 1953, and the Ministry of Supply ordered a single prototype, XE521, for research purposes. In 1956, with no military interest declared, the programme came to depend on civil budgets alone.\n\n## Design\nThe Rotodyne was a compound gyroplane: an unobstructed rectangular fuselage for 40 to 50 passengers, a fixed wing and a large four-bladed 27.43 m rotor. For take-off and landing, compressors driven by the two Elands fed air through the wing leading edges up to the rotor head; mixed with fuel, it burned in **tip jets** at the blade ends. Since the rotor passed no torque to the fuselage, no anti-torque rotor was needed. In cruise the tip jets were shut down: the rotor autorotated, the propellers pulled the aircraft and the wings carried up to half its weight.\n\n## Testing\nOn 6 November 1957 **Ron Gellatly** and **John Morton** made the first flight; on 10 April 1958 the Rotodyne achieved its first transition from vertical to horizontal flight and back. On 5 January 1959 it set the world speed record for convertiplanes, 307.2 km/h over a closed circuit of about 100 km. It could hover on one engine, land as an autogyro and even lift a 30 m girder bridge. BEA signed a letter of intent for six aircraft, New York Airways for five, and the RAF considered twelve military transports. By May 1960 it had carried almost 1,000 people on 350 flights and made 230 transitions, without an accident.\n\n## Place in history\nTwo flaws dogged it: a rotor heavier than planned and, above all, the din of the tip jets. The restructuring of the British industry brought Fairey under **Westland** in May 1960, the RAF lost interest and the government refused to go further: official funding ended on 26 February 1962, and BEA declined because of the noise. Being government property, the prototype was dismantled; only a fuselage bay, the blades and the rotor mast survive, at The Helicopter Museum in Weston-super-Mare. The 2010 **Eurocopter X3** experimental helicopter shares its general layout, on a much smaller scale.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1949-01-26',
    '1957-11-06',
    NULL,
    307,
    720,
    (SELECT id FROM manufacturer WHERE code = 'FAI'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairey Rotodyne'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs')),
((SELECT id FROM airplanes WHERE name = 'Fairey Rotodyne'), (SELECT id FROM tech WHERE name = 'Rotor à réaction en bout de pales'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairey Rotodyne'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 17.88,
  wingspan          = 14.17,
  height            = 6.76,
  wing_area         = 44.1,
  empty_weight      = 9979,
  mtow              = 14969,
  service_ceiling   = 4000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Napier Eland (2 800 ch)',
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
  operators_count   = NULL,
  variants          = E'- **Rotodyne Y** : prototype unique XE521, deux Napier Eland, 40 à 48 passagers ; premier vol le 6 novembre 1957\n- **Rotodyne Z** : version agrandie de série, 57 à 75 passagers, prévue avec des Eland plus puissants puis des Rolls-Royce Tyne ; jamais construite\n- **Version militaire** : douze transports envisagés pour la RAF, commande jamais concrétisée\n- **Production américaine** : les Rotodyne destinés aux clients américains devaient être construits sous licence par Kaman, à Bloomfield (Connecticut)',
  variants_en       = E'- **Rotodyne Y**: single prototype XE521, two Napier Elands, 40 to 48 passengers; first flight on 6 November 1957\n- **Rotodyne Z**: enlarged production version, 57 to 75 passengers, planned with uprated Elands then Rolls-Royce Tynes; never built\n- **Military version**: twelve transports considered for the RAF, an order that never materialised\n- **American production**: Rotodynes for US customers were to be licence-built by Kaman in Bloomfield, Connecticut',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Fairey_Rotodyne',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fairey_Rotodyne',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Fairey Gyrodyne',
  image_licence     = 'Public domain'
WHERE name = 'Fairey Rotodyne';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fairey Rotodyne';
