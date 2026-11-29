-- Fairey Delta 1 (FD.1)
--
-- Photo : Fairey FD1 VX350 RWY 05.50 edited-2.jpg
--   licence CC BY 3.0 — RuthAS
--   https://commons.wikimedia.org/wiki/File:Fairey_FD1_VX350_RWY_05.50_edited-2.jpg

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
    'Fairey Delta 1',
    'Fairey Delta 1',
    'Fairey Delta 1 (FD.1)',
    'Fairey Delta 1 (FD.1)',
    'Premier delta de conception britannique, né d''un projet de chasseur lancé depuis une rampe',
    'First British-designed delta, born of a ramp-launched fighter project',
    '/assets/airplanes/fairey-delta-1.jpg',
    E'## Genèse\nPendant la guerre, **Fairey** imagine un chasseur intercepteur lancé verticalement depuis une rampe inclinée et mobile, capable d''opérer depuis de petits navires comme depuis des porte-avions, puis d''apponter de façon classique. Un contrat de développement de ce « Type R » est signé en juillet 1946, et 40 maquettes radiocommandées propulsées par fusées sont tirées de 1949 à 1953, au large du pays de Galles puis à Woomera, en Australie. Le ministère de l''Approvisionnement préfère cependant un avion de recherche à réaction plus classique, conforme à la spécification E.10/47 : il en commande trois exemplaires sous le nom de **Fairey Delta**, devenu ensuite Fairey Delta 1.\n\n## Conception\nLe FD1 est un delta sans empennage horizontal, à aile médiane et fuselage de section circulaire, si compact que la revue **Flight** le jugea « de dimensions exceptionnellement réduites ». Un unique **Rolls-Royce Derwent 8** de 16 kN est alimenté par une entrée d''air à l''extrême avant. Prévu à l''origine pour des fusées d''appoint et quatre tuyères orientables, il reçoit finalement un train tricycle classique. Une petite surface delta ajoutée au sommet de la dérive pour éviter un cabrage brutal à grande vitesse ramène sa vitesse maximale à 555 km/h, loin des 945 km/h espérés.\n\n## Essais\nAssemblé à Ringway, près de Manchester, où il effectue des essais de roulage à grande vitesse à partir du 12 mai 1950, le FD1 VX350 décolle pour la première fois le 12 mars 1951 de Boscombe Down, piloté par le Group Captain **R. Gordon Slade**, pour un vol de 17 minutes. Les essais révèlent de sérieux problèmes de stabilité latérale et longitudinale, qui lui valent d''être souvent qualifié de « dangereux », même si ses grandes gouvernes lui donnent un roulis rapide. Un accident à l''atterrissage en septembre 1951 l''immobilise deux ans, le temps de modifications. En 1953, l''Air Ministry met fin au programme et les deux autres cellules, VX357 et VX364, sont annulées.\n\n## Place dans l''histoire\nFairey continue de faire voler le FD1 pour ses propres essais jusqu''au 6 février 1956, quand un accident à l''atterrissage à Boscombe Down l''endommage au-delà de toute réparation ; il sert ensuite de cible sur le champ de tir de Shoeburyness avant d''être démoli. Le constructeur y a engagé 382 000 livres de ses propres fonds. Premier avion de conception britannique à aile delta, le FD1 a surtout préparé le **Fairey Delta 2**, plus fin et plus performant, dont l''étude détaillée avait commencé dès 1952.',
    E'## Genesis\nDuring the war **Fairey** conceived an interceptor launched vertically from a steep, mobile ramp, able to operate from small ships as well as aircraft carriers and then land conventionally. A development contract for this "Type R" was signed in July 1946, and 40 rocket-powered radio-controlled models were launched between 1949 and 1953, off Wales and then at Woomera in Australia. The Ministry of Supply, however, preferred a more conventional jet research aircraft to specification E.10/47: it ordered three under the name **Fairey Delta**, later changed to Fairey Delta 1.\n\n## Design\nThe FD1 was a tailless mid-wing delta with a circular-section fuselage, so compact that **Flight** magazine found it "of exceptionally small dimensions". A single 16 kN **Rolls-Royce Derwent 8** was fed by an intake at the very front. Originally meant to take booster rockets and four swivelling nozzles, it was finally given a conventional tricycle undercarriage. A small delta surface added on top of the fin to prevent serious pitching at speed cut its top speed to 555 km/h, far from the 945 km/h hoped for.\n\n## Testing\nAssembled at Ringway near Manchester, where it made high-speed taxi runs from 12 May 1950, FD1 VX350 first took off on 12 March 1951 from Boscombe Down, flown by Group Captain **R. Gordon Slade**, for a 17-minute flight. Testing revealed serious lateral and longitudinal stability problems, which led to it often being called "dangerous", although its large control surfaces gave it a rapid roll rate. A landing accident in September 1951 grounded it for two years while it was modified. In 1953 the Air Ministry ended the programme and the two other airframes, VX357 and VX364, were cancelled.\n\n## Place in history\nFairey kept flying the FD1 for its own trials until 6 February 1956, when a landing accident at Boscombe Down damaged it beyond repair; it then served as a target on the Shoeburyness range before being scrapped. The company had spent £382,000 of its own money on it. The first British-designed aircraft with a delta wing, the FD1 above all prepared the way for the sleeker and more capable **Fairey Delta 2**, whose detailed design had begun in 1952.',
    (SELECT id FROM countries WHERE code = 'GBR'),
    '1946-07-01',
    '1951-03-12',
    NULL,
    555,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'FAI'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairey Delta 1'), (SELECT id FROM tech WHERE name = 'Aile delta'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Fairey Delta 1'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.0,
  wingspan          = 5.96,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = NULL,
  mtow              = 3084,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Rolls-Royce Derwent 8',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 16.0,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Type R** : projet initial de chasseur lancé depuis une rampe, jamais construit sous cette forme\n- **Maquettes radiocommandées** : 40 engins propulsés par fusées, tirés de 1949 à 1953\n- **VX350** : seul FD1 achevé, premier vol le 12 mars 1951, endommagé sans réparation possible le 6 février 1956\n- **VX357 et VX364** : deuxième et troisième exemplaires commandés, annulés en 1953',
  variants_en       = E'- **Type R**: initial ramp-launched fighter project, never built in that form\n- **Radio-controlled models**: 40 rocket-powered vehicles, launched from 1949 to 1953\n- **VX350**: the only FD1 completed, first flight on 12 March 1951, damaged beyond repair on 6 February 1956\n- **VX357 and VX364**: second and third aircraft ordered, cancelled in 1953',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Fairey_Delta_1',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'RuthAS',
  image_licence     = 'CC BY 3.0'
WHERE name = 'Fairey Delta 1';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Fairey Delta 1';
