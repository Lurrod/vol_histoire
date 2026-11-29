-- Dornier Do 29
--
-- Photo : Dornier Do 29 (16861275161).jpg
--   licence CC BY-SA 2.0 — G B_NZ
--   https://commons.wikimedia.org/wiki/File:Dornier_Do_29_(16861275161).jpg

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
    'Dornier Do 29',
    'Dornier Do 29',
    'Dornier Do 29',
    'Dornier Do 29',
    'Un Do 27 transformé pour essayer des hélices propulsives inclinables vers le sol',
    'A Do 27 rebuilt to test pusher propellers that could be tilted towards the ground',
    '/assets/airplanes/dornier-do29.jpg',
    E'## Genèse\nPendant la Seconde Guerre mondiale, **Heinrich Focke**, de Focke-Achgelis, imagine un avion à décollage court doté d''une hélice propulsive sur chaque aile, capable d''orienter sa poussée vers le bas pour accroître la portance. En raison de la tournure de la guerre, ce **Fa 269** reste sur le papier. Dans les années 1950, le regain d''intérêt pour les avions à décollage court ou vertical remet l''idée à l''ordre du jour. **Dornier** reçoit un contrat pour démontrer ce système d''hélices basculantes, qu''il développe avec la **Deutsche Versuchsanstalt für Luftfahrt** (DFL), le laboratoire allemand de recherche aéronautique.\n\n## Conception\nLe Do 29 part de l''avion de transport léger **Dornier Do 27**. Deux six-cylindres à plat **Lycoming GO-480** de 270 ch, montés sous les ailes, entraînent des hélices tripales propulsives qui peuvent s''incliner vers le bas jusqu''à 90 degrés ; les moteurs sont couplés pour maintenir une poussée symétrique en cas de panne de l''un d''eux. L''avant du fuselage reçoit un poste vitré inspiré de celui des hélicoptères et le pilote dispose d''un siège éjectable **Martin-Baker**. Comme le Do 27, l''appareil devait pouvoir emporter de quatre à six passagers.\n\n## Essais\nDeux prototypes sont construits, un troisième prévu ne voyant jamais le jour ; le premier vole le 12 décembre 1958. Pendant les essais, les hélices ne sont jamais inclinées au-delà de 60 degrés, mais l''avion se montre très réussi : vitesse de décrochage de 24 km/h et de très courtes distances de décollage et d''atterrissage. Les sources divergent sur la course au décollage, de 25 m attendus à 80 m selon d''autres, pour 45 m à l''atterrissage. En juillet 1962, l''un des deux Do 29 est endommagé et réformé ; le second poursuit les essais pendant encore un an avant d''être retiré.\n\n## Place dans l''histoire\nLe concept d''hélices basculantes a fait ses preuves, mais ni le système ni l''avion ne sont développés plus avant une fois le programme terminé. Le Do 29 appartient à la vague d''expériences des années 1950 sur le décollage court et vertical, aux côtés d''appareils américains comme le **Vertol VZ-2** ou le **Ryan VZ-3**. Le prototype survivant est exposé au musée Dornier de Friedrichshafen.',
    E'## Genesis\nDuring the Second World War **Heinrich Focke**, of Focke-Achgelis, devised a short take-off aircraft with a pusher propeller on each wing, able to direct its thrust downwards to increase lift. Because of the course of the war, this **Fa 269** remained on paper. In the 1950s renewed interest in short and vertical take-off aircraft brought the idea back. **Dornier** received a contract to demonstrate this tilting-propeller system, which it developed with the **Deutsche Versuchsanstalt für Luftfahrt** (DFL), the German aeronautical research laboratory.\n\n## Design\nThe Do 29 was based on the **Dornier Do 27** light transport. Two 270 hp **Lycoming GO-480** flat-six engines, mounted below the wings, drove three-bladed pusher propellers that could be tilted downwards by up to 90 degrees; the engines were coupled so that symmetrical thrust was maintained if one failed. The forward fuselage was given a helicopter-like glazed cockpit and the pilot had a **Martin-Baker** ejection seat. Like the Do 27, the aircraft was expected to carry four to six passengers.\n\n## Testing\nTwo prototypes were built, a planned third never materialising; the first flew on 12 December 1958. During testing the propellers were never tilted beyond 60 degrees, but the aircraft proved highly successful: a stalling speed of 24 km/h and very short take-off and landing runs. Sources differ on the take-off run, from an expected 25 m to 80 m according to others, with 45 m for landing. In July 1962 one of the two Do 29s was damaged and written off; the other continued testing for another year before being retired.\n\n## Place in history\nThe tilting-propeller concept was proved, but neither the system nor the aircraft was developed further once the programme ended. The Do 29 belongs to the 1950s wave of short and vertical take-off experiments, alongside American aircraft such as the **Vertol VZ-2** and the **Ryan VZ-3**. The surviving prototype is displayed at the Dornier Museum in Friedrichshafen.',
    (SELECT id FROM countries WHERE code = 'DEU'),
    NULL,
    '1958-12-12',
    NULL,
    290,
    400,
    (SELECT id FROM manufacturer WHERE code = 'DOR'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Dornier Do 29'), (SELECT id FROM tech WHERE name = 'Hélices basculantes'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Dornier Do 29'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 9.5,
  wingspan          = 13.2,
  height            = 2.69,
  wing_area         = 21.8,
  empty_weight      = 2180,
  mtow              = 2490,
  service_ceiling   = 6500,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Lycoming GO-480-B1A6 (270 ch)',
  engine_count      = 2,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **Focke-Achgelis Fa 269** : projet de Heinrich Focke pendant la guerre, à l''origine du concept, jamais construit\n- **Dornier Do 27** : avion de transport léger dont le Do 29 reprend la base\n- **Deux prototypes Do 29** : premier vol le 12 décembre 1958, hélices inclinées jusqu''à 60 degrés en essai\n- **Troisième prototype** : prévu, jamais construit\n- **Exemplaire survivant** : exposé au musée Dornier de Friedrichshafen',
  variants_en       = E'- **Focke-Achgelis Fa 269**: Heinrich Focke''s wartime project behind the concept, never built\n- **Dornier Do 27**: light transport on which the Do 29 was based\n- **Two Do 29 prototypes**: first flight on 12 December 1958, propellers tilted up to 60 degrees in testing\n- **Third prototype**: planned, never built\n- **Surviving aircraft**: displayed at the Dornier Museum in Friedrichshafen',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Dornier_Do_29',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Dornier_Do_29',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'G B_NZ',
  image_licence     = 'CC BY-SA 2.0'
WHERE name = 'Dornier Do 29';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Dornier Do 29';
